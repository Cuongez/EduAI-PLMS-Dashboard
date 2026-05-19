# 🎓 EduAI - Personal Learning Management System

Hệ thống Quản lý Học tập Cá nhân thông minh, tích hợp Trí tuệ nhân tạo tạo sinh (Generative AI) hỗ trợ sinh viên thống kê năng lực và quản lý lịch trình.

## 🚀 Tính năng nổi bật
- Giao diện Glassmorphism UI hiện đại, mượt mà (Single Page Application).
- Dashboard thống kê năng lực học thuật và tiến độ ra trường Real-time.
- Quản lý Lịch trình có hỗ trợ đính kèm hình ảnh trực tiếp (Base64 Encoding).
- **EduAI Copilot**: Trợ giảng ảo tích hợp LLM Llama 3 (chạy local qua Ollama) đảm bảo 100% quyền riêng tư.
- Hệ thống Heuristic tự động chẩn đoán và đưa ra cảnh báo học vụ.

## 🛠️ Công nghệ sử dụng
- **Frontend:** HTML5, CSS3 (Tailwind CSS), JavaScript, Chart.js.
- **Backend:** Node.js, Express.js.
- **Database:** MySQL.
- **AI Engine:** Ollama (Llama 3 8B model).

## ⚙️ Hướng dẫn cài đặt & Chạy dự án (Dành cho Giảng viên đánh giá)

Để hệ thống hoạt động đầy đủ tính năng, yêu cầu máy tính cài đặt sẵn Node.js, MySQL (XAMPP/WAMP) và Ollama.

**Bước 1: Thiết lập Database**
1. Mở MySQL/phpMyAdmin, tạo một database mới tên là `quanlyhoctap_ai`.
2. Import file `quanlyhoctap_ai.sql` có sẵn trong thư mục này vào database vừa tạo.

**Bước 2: Cài đặt thư viện Node.js**
Mở terminal tại thư mục gốc của dự án và chạy lệnh:
```bash
npm install express mysql2 cors axios
