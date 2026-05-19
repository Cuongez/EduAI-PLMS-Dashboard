const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');
const axios = require('axios');

const app = express();
app.use(express.json({ limit: '50mb' })); 
app.use(cors());

const dbConfig = { 
    host: '127.0.0.1', 
    port: 3306,
    user: 'root', 
    password: '', 
    database: 'quanlyhoctap_ai' 
};

const db = mysql.createPool(dbConfig);

db.getConnection()
    .then(() => console.log('✅ Báo cáo Sir: Database đã sẵn sàng!'))
    .catch(err => console.error('🚨 Lỗi MySQL:', err.message));

app.post('/api/login', async (req, res) => {
    try {
        const [results] = await db.query("SELECT * FROM users WHERE email = ? AND password_hash = ?", [req.body.email, req.body.password]);
        if (results.length > 0) res.json({ success: true, user: results[0] });
        else res.json({ success: false });
    } catch (err) { res.status(500).json({ success: false }); }
});

app.get('/api/subjects', async (req, res) => {
    try {
        const [results] = await db.query("SELECT * FROM subjects WHERE user_id = ?", [req.query.userId]);
        res.json(results || []);
    } catch (e) { res.json([]); }
});

app.post('/api/subjects', async (req, res) => {
    try {
        await db.query("INSERT INTO subjects (user_id, subject_name, credits, teacher_name) VALUES (?, ?, ?, ?)", 
        [req.body.userId, req.body.name, req.body.credits, req.body.teacher || '']);
        res.json({ success: true });
    } catch (e) { res.status(500).json({ success: false }); }
});

app.get('/api/schedules', async (req, res) => {
    try {
        const [results] = await db.query("SELECT * FROM schedules WHERE user_id = ? ORDER BY start_time ASC", [req.query.userId]);
        res.json(results || []);
    } catch (e) { res.json([]); }
});

app.post('/api/schedules', async (req, res) => {
    try {
        const formatTime = (s) => s ? s + ' 00:00:00' : null;
        await db.query(
            "INSERT INTO schedules (user_id, subject_id, title, start_time, end_time, status) VALUES (?, ?, ?, ?, ?, 'pending')", 
            [req.body.userId, req.body.subjectId, req.body.title, formatTime(req.body.startTime), formatTime(req.body.endTime)]
        );
        res.json({ success: true });
    } catch (err) { res.status(500).json({ success: false }); }
});

// API MỚI: Xử lý công tắc Bật/Tắt trạng thái bài tập
app.put('/api/schedules/:id/status', async (req, res) => {
    try {
        await db.query("UPDATE schedules SET status = ? WHERE schedule_id = ?", [req.body.status, req.params.id]);
        res.json({ success: true });
    } catch (e) { 
        res.status(500).json({ success: false }); 
    }
});

// API Xử lý hoàn thành (cũ)
app.put('/api/schedules/:id/complete', async (req, res) => {
    try {
        await db.query("UPDATE schedules SET status = 'completed' WHERE schedule_id = ?", [req.params.id]);
        res.json({ success: true });
    } catch (e) { 
        res.status(500).json({ success: false }); 
    }
});

app.get('/api/grades', async (req, res) => {
    try {
        const [results] = await db.query("SELECT s.subject_name, g.* FROM grades g JOIN subjects s ON g.subject_id = s.subject_id WHERE s.user_id = ?", [req.query.userId]);
        res.json(results || []);
    } catch (e) { res.json([]); }
});

app.post('/api/grades', async (req, res) => {
    try {
        const { subjectId, attendance, midterm, final } = req.body;
        await db.query("INSERT INTO grades (subject_id, attendance_score, midterm_score, final_score) VALUES (?, ?, ?, ?)", 
        [subjectId, attendance, midterm, final]);
        res.json({ success: true });
    } catch (err) { res.status(500).json({ success: false }); }
});

app.post('/api/chat', async (req, res) => {
    try {
        const response = await axios.post('http://localhost:11434/api/generate', {
            model: 'llama3',
            prompt: `Bạn là EduAI. Quy tắc: 1. Trả lời bằng TIẾNG VIỆT. 2. Xưng hô là Sir. Câu hỏi: ${req.body.message}\nTrả lời:`,
            stream: false
        });
        res.json({ success: true, reply: response.data.response.trim() });
    } catch (e) { res.json({ success: false, reply: "Não bộ AI chưa bật thưa Sir!" }); }
});

app.delete('/api/:table/:id', async (req, res) => {
    try {
        const table = req.params.table;
        const idField = table === 'subjects' ? 'subject_id' : (table === 'schedules' ? 'schedule_id' : 'grade_id');
        await db.query(`DELETE FROM ${table} WHERE ${idField} = ?`, [req.params.id]);
        res.json({ success: true });
    } catch (e) { res.json({ success: false }); }
});

app.listen(5000, () => console.log("🚀 Server Ready at Port 5000"));