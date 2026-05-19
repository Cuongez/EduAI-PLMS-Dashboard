-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th5 19, 2026 lúc 02:27 AM
-- Phiên bản máy phục vụ: 10.4.28-MariaDB
-- Phiên bản PHP: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `quanlyhoctap_ai`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chat_history`
--

CREATE TABLE `chat_history` (
  `chat_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `sender` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chat_history`
--

INSERT INTO `chat_history` (`chat_id`, `user_id`, `message`, `sender`, `created_at`) VALUES
(1, 1, 'alo', 'user', '2026-05-04 16:10:21'),
(2, 1, 'Alo, Sir.', 'bot', '2026-05-04 16:10:23'),
(3, 1, 'cho tôi lịch trình học 1 tuần môn anh văn hai tôi thêm vào đi', 'user', '2026-05-04 16:10:53'),
(4, 1, 'Chào Sir, đây là lịch trình học Anh văn 1 tuần cho Sir:\n\n*   **Thứ 2:** Ngữ pháp & Từ vựng mới (30-60 phút)\n*   **Thứ 3:** Đọc hiểu (bài báo, truyện ngắn) (30-60 phút)\n*   **Thứ 4:** Nghe & Nói (podcast, luyện phát âm) (30-60 phút)\n*   **Thứ 5:** Viết (đoạn văn, email ngắn) (30-60 phút)\n*   **Thứ 6:** Ôn tập tổng hợp ngữ pháp & từ vựng (30-60 phút)\n*   **Thứ 7:** Luyện tập thực tế (xem phim có phụ đề, nghe nhạc, đọc sách) (60-90 phút)\n*   **Chủ Nhật:** Nghỉ ngơi & ôn lại kiến thức nhẹ nhàng.', 'bot', '2026-05-04 16:10:58'),
(5, 1, 'Công thức đạo hàm?', 'user', '2026-05-04 16:16:29'),
(6, 1, 'Kính gửi Sir,\n\nĐây là các công thức đạo hàm cơ bản:\n\n1.  **Quy tắc lũy thừa:** $\\frac{d}{dx}(x^n) = nx^{n-1}$\n2.  **Quy tắc hằng số:** $\\frac{d}{dx}(c) = 0$\n3.  **Quy tắc tổng/hiệu:** $\\frac{d}{dx}(f(x) \\pm g(x)) = f\'(x) \\pm g\'(x)$\n4.  **Quy tắc tích:** $\\frac{d}{dx}(f(x)g(x)) = f\'(x)g(x) + f(x)g\'(x)$\n5.  **Quy tắc thương:** $\\frac{d}{dx}\\left(\\frac{f(x)}{g(x)}\\right) = \\frac{f\'(x)g(x) - f(x)g\'(x)}{[g(x)]^2}$\n6.  **Quy tắc chuỗi:** $\\frac{d}{dx}(f(g(x))) = f\'(g(x))g\'(x)$', 'bot', '2026-05-04 16:16:37'),
(7, 1, 'GPA được tính như thế nào?', 'user', '2026-05-04 16:16:41'),
(8, 1, 'Chào Sir,\n\nGPA được tính bằng cách lấy tổng điểm số có trọng số tín chỉ của các môn học rồi chia cho tổng số tín chỉ.', 'bot', '2026-05-04 16:16:44'),
(9, 1, 'Lộ trình học Tiếng Anh', 'user', '2026-05-04 16:17:16'),
(10, 1, 'Sir, lộ trình học tiếng Anh:\n\n1.  **Nền tảng:** Ngữ pháp cơ bản, Từ vựng thiết yếu.\n2.  **Kỹ năng:** Luyện nghe, nói, đọc, viết hàng ngày.\n3.  **Thực hành:** Ứng dụng thường xuyên, tìm môi trường giao tiếp.\n4.  **Mục tiêu:** Đặt mục tiêu cụ thể (ví dụ: chứng chỉ, giao tiếp tự tin).', 'bot', '2026-05-04 16:17:19'),
(11, 1, 'việt nam có diện tích bao nhiêu', 'user', '2026-05-11 13:22:41'),
(12, 1, 'Chào Sir,\n\nViệt Nam có tổng diện tích khoảng 331.212 kilômét vuông (km²).', 'bot', '2026-05-11 13:22:43');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `grades`
--

CREATE TABLE `grades` (
  `grade_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `attendance_score` float DEFAULT 0,
  `midterm_score` float DEFAULT 0,
  `final_score` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `grades`
--

INSERT INTO `grades` (`grade_id`, `subject_id`, `attendance_score`, `midterm_score`, `final_score`) VALUES
(1, 1, 9, 8.5, 8),
(2, 2, 10, 9, 9.5),
(3, 3, 8.5, 7.5, 8),
(4, 4, 10, 9.5, 9),
(5, 5, 9, 8, 8.5),
(6, 6, 8, 7.5, 8),
(7, 7, 9, 8.5, 9),
(8, 8, 7.5, 6, 7.5),
(9, 9, 10, 9, 9.5),
(10, 10, 8.5, 8, 8.5),
(11, 11, 9, 8.5, 9),
(12, 12, 7, 7.5, 8),
(13, 13, 9.5, 9, 9.5),
(14, 14, 8, 7, 8.5),
(15, 15, 9, 8.5, 9),
(16, 16, 8.5, 9, 9.5),
(17, 17, 10, 9.5, 9.5),
(18, 18, 9, 8.5, 8),
(19, 19, 8, 7, 7.5),
(20, 20, 10, 9, 9.5),
(21, 21, 8.5, 8, 8.5),
(22, 22, 7.5, 6.5, 7),
(23, 23, 9.5, 9, 9.5),
(24, 24, 10, 9.5, 9),
(25, 25, 10, 9.5, 9),
(26, 26, 8.5, 8, 8.5),
(27, 27, 9, 8.5, 8),
(28, 28, 7.5, 7, 7.5),
(29, 29, 9.5, 9, 9.5),
(30, 30, 10, 10, 9.5),
(31, 31, 8, 7.5, 8),
(32, 32, 8, 8.5, 8),
(33, 33, 9, 9, 9.5),
(34, 34, 10, 9.5, 9),
(35, 35, 7.5, 8, 7.5),
(36, 36, 8.5, 8.5, 8.5),
(37, 37, 9, 8, 8.5),
(38, 38, 9.5, 9, 9.5),
(39, 39, 9.5, 9, 9.5),
(40, 40, 8, 8.5, 9),
(41, 41, 7.5, 7, 7.5),
(42, 42, 9, 8.5, 8),
(43, 43, 10, 9.5, 9.5),
(44, 44, 8.5, 8, 8.5),
(45, 45, 9.5, 9, 9.5);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `schedules`
--

CREATE TABLE `schedules` (
  `schedule_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` longtext DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `status` varchar(50) DEFAULT 'pending',
  `image_data` longtext DEFAULT NULL,
  `subject_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `schedules`
--

INSERT INTO `schedules` (`schedule_id`, `user_id`, `title`, `start_time`, `end_time`, `status`, `image_data`, `subject_id`) VALUES
(1, 1, 'Làm bài tập Cây nhị phân tìm kiếm', '2026-05-16 00:00:00', '2026-05-17 00:00:00', 'pending', NULL, 1),
(2, 1, 'Thiết kế giao diện App Android bằng XML', '2026-05-18 00:00:00', '2026-05-18 00:00:00', 'pending', NULL, 2),
(3, 1, 'Hoàn thiện code chức năng Đăng nhập', '2026-05-18 00:00:00', '2026-05-18 00:00:00', 'pending', NULL, 2),
(4, 1, 'Họp nhóm chia task làm báo cáo đồ án', '2026-05-18 00:00:00', '2026-05-18 00:00:00', 'pending', NULL, 5),
(5, 1, 'Cài đặt thư viện Scikit-learn và test thuật toán Máy học', '2026-05-19 00:00:00', '2026-05-19 00:00:00', 'completed', NULL, 3),
(6, 1, 'Dịch bài báo khoa học về Machine Learning', '2026-05-20 00:00:00', '2026-05-21 00:00:00', 'pending', NULL, 4),
(7, 1, 'Vẽ sơ đồ Use Case và DFD mức 0', '2026-05-21 00:00:00', '2026-05-22 00:00:00', 'pending', NULL, 5),
(8, 1, 'Gia hạn thẻ thư viện trường (Lịch chung không gắn môn)', '2026-05-23 00:00:00', '2026-05-23 00:00:00', 'pending', NULL, NULL),
(9, 1, 'Ôn tập thi giữa kỳ CTDL&GT', '2026-05-25 00:00:00', '2026-05-25 00:00:00', 'pending', NULL, 1),
(10, 1, 'Nộp báo cáo tiến độ môn Trí tuệ nhân tạo', '2026-05-28 00:00:00', '2026-05-28 00:00:00', 'pending', NULL, 3),
(11, 2, 'Làm bài tập tập hợp Toán rời rạc', '2026-05-18 00:00:00', '2026-05-18 00:00:00', 'pending', NULL, 6),
(12, 2, 'Thực hành lệnh Linux', '2026-05-19 00:00:00', '2026-05-19 00:00:00', 'pending', NULL, 7),
(13, 2, 'Đóng học phí kỳ 2', '2026-05-20 00:00:00', '2026-05-20 00:00:00', 'pending', NULL, NULL),
(14, 2, 'Cấu hình Router', '2026-05-17 00:00:00', '2026-05-17 00:00:00', 'completed', NULL, 8),
(15, 3, 'Thiết kế Logo bằng Illustrator', '2026-05-18 00:00:00', '2026-05-18 00:00:00', 'pending', NULL, 9),
(16, 3, 'Code giao diện HTML CSS', '2026-05-19 00:00:00', '2026-05-19 00:00:00', 'pending', NULL, 10),
(17, 3, 'Tham gia CLB Mỹ thuật', '2026-05-21 00:00:00', '2026-05-21 00:00:00', 'pending', NULL, NULL),
(18, 3, 'Viết câu truy vấn SQL', '2026-05-16 00:00:00', '2026-05-16 00:00:00', 'completed', NULL, 11),
(19, 4, 'Train mô hình Decision Tree', '2026-05-18 00:00:00', '2026-05-18 00:00:00', 'pending', NULL, 12),
(20, 4, 'Viết script cào dữ liệu', '2026-05-20 00:00:00', '2026-05-20 00:00:00', 'pending', NULL, 13),
(21, 4, 'Họp nhóm NCKH', '2026-05-22 00:00:00', '2026-05-22 00:00:00', 'pending', NULL, NULL),
(22, 4, 'Vẽ biểu đồ UML', '2026-05-17 00:00:00', '2026-05-17 00:00:00', 'completed', NULL, 14),
(23, 5, 'Phân tích đối thủ cạnh tranh', '2026-05-18 00:00:00', '2026-05-18 00:00:00', 'pending', NULL, 15),
(24, 5, 'Chạy chiến dịch Facebook Ads', '2026-05-19 00:00:00', '2026-05-19 00:00:00', 'pending', NULL, 16),
(25, 5, 'Hội thảo Marketing', '2026-05-23 00:00:00', '2026-05-23 00:00:00', 'pending', NULL, NULL),
(26, 5, 'Lập kế hoạch MS Project', '2026-05-15 00:00:00', '2026-05-15 00:00:00', 'completed', NULL, 17),
(27, 2, 'Nộp báo cáo Kiến trúc máy tính', '2026-05-21 00:00:00', '2026-05-21 00:00:00', 'pending', NULL, 18),
(28, 2, 'Code thuật toán sắp xếp C++', '2026-05-22 00:00:00', '2026-05-22 00:00:00', 'pending', NULL, 19),
(29, 2, 'Làm quiz Cấu trúc dữ liệu', '2026-05-23 00:00:00', '2026-05-23 00:00:00', 'pending', NULL, 20),
(30, 2, 'Train model AI cơ bản', '2026-05-24 00:00:00', '2026-05-24 00:00:00', 'pending', NULL, 21),
(31, 2, 'Vẽ 3D bằng OpenGL', '2026-05-25 00:00:00', '2026-05-25 00:00:00', 'pending', NULL, 22),
(32, 2, 'Thi chứng chỉ Tiếng Anh', '2026-05-28 00:00:00', '2026-05-28 00:00:00', 'pending', NULL, NULL),
(33, 3, 'Học thuộc 50 từ vựng Kanji', '2026-05-20 00:00:00', '2026-05-20 00:00:00', 'pending', NULL, 25),
(34, 3, 'Làm đồ án Java Swing', '2026-05-23 00:00:00', '2026-05-23 00:00:00', 'pending', NULL, 26),
(35, 3, 'Giải bài tập Đồ thị', '2026-05-24 00:00:00', '2026-05-24 00:00:00', 'pending', NULL, 27),
(36, 3, 'Nộp file Excel phân tích', '2026-05-25 00:00:00', '2026-05-25 00:00:00', 'pending', NULL, 28),
(37, 3, 'Code giao diện đăng nhập App', '2026-05-26 00:00:00', '2026-05-26 00:00:00', 'pending', NULL, 29),
(38, 3, 'Đi mua sách tham khảo', '2026-05-30 00:00:00', '2026-05-30 00:00:00', 'pending', NULL, NULL),
(39, 4, 'Deploy Web lên Heroku', '2026-05-21 00:00:00', '2026-05-21 00:00:00', 'pending', NULL, 32),
(40, 4, 'Tạo tài khoản AWS', '2026-05-22 00:00:00', '2026-05-22 00:00:00', 'pending', NULL, 33),
(41, 4, 'Viết Business Plan', '2026-05-23 00:00:00', '2026-05-23 00:00:00', 'pending', NULL, 34),
(42, 4, 'Tìm lỗ hổng SQL Injection', '2026-05-26 00:00:00', '2026-05-26 00:00:00', 'pending', NULL, 35),
(43, 4, 'Viết Unit Test bằng Jest', '2026-05-27 00:00:00', '2026-05-27 00:00:00', 'pending', NULL, 36),
(44, 4, 'Cài đặt lại Windows', '2026-06-02 00:00:00', '2026-06-02 00:00:00', 'pending', NULL, NULL),
(45, 5, 'Vẽ Wireframe trên Figma', '2026-05-20 00:00:00', '2026-05-20 00:00:00', 'pending', NULL, 39),
(46, 5, 'Nộp báo cáo Đồ án tuần 1', '2026-05-22 00:00:00', '2026-05-22 00:00:00', 'pending', NULL, 40),
(47, 5, 'Ôn thi Kinh tế vĩ mô', '2026-05-24 00:00:00', '2026-05-24 00:00:00', 'pending', NULL, 41),
(48, 5, 'Backup Database MySQL', '2026-05-25 00:00:00', '2026-05-25 00:00:00', 'pending', NULL, 42),
(49, 5, 'Luyện Speaking Topic 3', '2026-05-27 00:00:00', '2026-05-27 00:00:00', 'pending', NULL, 43),
(50, 5, 'Khám sức khỏe tổng quát', '2026-06-01 00:00:00', '2026-06-01 00:00:00', 'pending', NULL, NULL),
(51, 1, 'Nhớ làm bài tập này&nbsp;<br><img src=\"data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/4QBuRXhpZgAATU0AKgAAAAgABQEaAAUAAAABAAAASgEbAAUAAAABAAAAUgEoAAMAAAABAAEAAAExAAIAAAALAAAAWgITAAMAAAABAAEAAAAAAAAAAAABAAAAAQAAAAEAAAABdGluaWZ5LmNvbQAA/9sAQwAKBwcJBwYKCQgJCwsKDA8ZEA8ODg8eFhcSGSQgJiUjICMiKC05MCgqNisiIzJEMjY7PUBAQCYwRktFPko5P0A9/9sAQwELCwsPDQ8dEBAdPSkjKT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09/8IAEQgBkAGQAwERAAIRAQMRAf/EABsAAQACAwEBAAAAAAAAAAAAAAAGBwMEBQIB/8QAGwEBAAIDAQEAAAAAAAAAAAAAAAEEAgMFBgf/2gAMAwEAAhADEAAAAJp877YAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAQSACACQAAAAAAAAAAAAAAAAAAA85xgzxz45etYkEedjBnjn15esJAAAAAAAAAAAAAAAAAAA5F7TUvrOfz9+v3GXYp7OnWzHMs4ce5r8Tj0NGy2vJ9Dr0dwAAAAAAAAAAAAAAAAAHjOKU9ryuZb1pIhMoBJEJlDqVNt1eK6fvDIAAAAAAAAAAAAAAAAARPsVqq9XzgAAAABavlOjLOPZAAAAAAAAAAAAAAAAAFUet5sV61cAAAAASrk2bX8l0QAAAAAAAAAAAAAAAAPmWNFe75OpuwJAAAABG3pzvXwnW+45AAAAAAAAAAAAAAAADX34Un7LmaVnBMAAAABE7tbO7PG9PY05oAAAAAAAAAAAAAAAAD5ljo2ceTY1821ho78Nbbjj2R5MmLY1Zb2jPpVs+vU29GvkwyAAAAAAAAAAAAAAAAAARCZQSAACAIJSAAAAAAAAAAAAACGPbjF+noj/S08/fr8y2Nc79fPo19nRq59HRs39E5dcmSASMcWyNDfjzt+HOtYc6xr0LGGvsj1DoaNkg5u6Uczfk1ZJAAAAAAAAADlXdVSes53OtaiQAAGL7GW1rne05bOrIa23HR346ucfJxZQSAAER0a222/J9Hq0toAAAAAAAAAq/1XPh3aqIkAAAAAAAAAAAACY8a1aHlegAAAAAAAAAI12K1S+q53mQAAAAAAAAAAAA9YrZ8t0JNx7QAAAAAAAASi3Wr1l6WhqbsEyQAAAAAAAAkEAkgANvRnZvmr8p5FgAAAAAAADkXdVMez5XnNKOXYkHO248oiXXr8e7rQH3Ge5R29ult29U/E4dka23EbOrLNrn6am3HiXdPDvavmQJdilslvIs5MZj/AEdMX6df1iufxnV69LaAAAAAAAhWHq+fDezVmvEt2V5q9Cu1U+kZ6uiNdDQlsasrb8nf7tCx9xljCZAACDJ8mOF0a9Seroa+3ESXm75Ny9/wmvGt1r6SjCu1UmXHtWf5ToJAAAAAAIM1Je25PLua7h8b0uVaxrP0/PCSAsLz12f+duwDv08G7GxPO3fWEgADzsiu/RUs+jKf8C5APRUq99DSSQAszzPQ6tPKnvZ83qU9l2+J6zAkAAAAAAyih/dcnW343L4zpZdefPt66x9Pz9PbiCLW8n0pXyLNS+v5kY6mjt0N1neZvdijuAS497RWPpaXEv6ZPy99teP6cU7FaqfWc0kbmrKzvMdDoVNmLZjTXtOXs18748N1muUgAAAAAGUUj7fl8y3qtDy1+Y8O3BPQU659JRAFi+euzzzt2ufS0eBf06NjDXJ5w7c/8/cFf+gpQTuVthG9Xy79DfY3m70D9DSrr0NIBCxvO3p3565Du5Vq/wBRz+nV23d4fqIkAAAAAACuvSUYH36Uh51i4PH9OEdupyL2qGdiqBu6M7l8d09+nsTDIl8xfcZS+TH3IgxInQuaqa9jzdLfgBM+PZ69HdN+Jbp/2HMj3RrzzgXbF83eAAAAAAAGpYwpL23K1tmNpeX6Ev4tmrPWc+I9esEmMbWrOccW3JuVY7NHaNSxr2NWQ19sbdfNLjXNUZ61eD9qrq7taZQEu5Fm0/J9CIdqtVvqOfs68rt8T1duvmAAAAAAAEIj26tWeooZMVoeavwLu1ORb1BJD1jM24tud8C3vV80xR3t+VMeRZEP69e8PEdRE6NnCCd6nCe1V85QkgOvU2z3hW6v9LQx5Rafl+hLuJaSAAAAAAAASrX01GEdun9l8ACN+vstjynR7VDaxJkjiX9XQrZjn2MO3R3MjCEzxehpqf1fO0LGAA+nyIm/EuWV5m+gAAAAAAAAB8yiqvV8+KdaskgM+rK5/HdPp0tqCQACXFv6Yd163MtYW94/pMSXMu6qY9jzMG3EJISvk2bV8p0PuMgAAAAAAAAAeM8au9TQiXXqkiecG5YvmrwACWnvwiHXrQ/sVuTb1JjJhlY/nbs24VxiSrr0tGB96mCJbyLdo+Wve8MgAAAAAAAAAAI71K9Qev5oFq+U6Ms41lICOdSvB+3VjnR0eM4ACY6lLddXjOn4lm1TE+xXqr1fOAt/yHTkXL3gAAAAAAAAAACqvV82J9mugJ7wbdieavgCN9Svw7unV244toe8UP69b3jNy+O6fDu6q59DTs3zd3iXtMC71QJS3j2bU8n0QAAAAAAAAAAh42xXfoKWzCvO/TZMmvK1fLXpRybPjJzbOvq0tqQAS4fQ04co29c017Dm4tmKHo8yE54dv7hNiefu+9UpAAAAAAAAABAJgmqfW82KdaumPuOUg5+2W8qzFOlWtPzHS26+QAQZRp2MKd9fzeZb1EpAe9S8/E9fbq5pAAAAAAAAAAAADBuxqD13N4l7SkAl0qmy0vL3+7ztyJDKOF0NVW+o5/NtawkgB6xWBwLk98/d9YkSkAAAAAAAAAAACMG2Kv8AUc+K9WukAPuLu093cobRw72rhXtXyYQS+w+SAAkHO32l5e/v1dgAAAAAAAAAAAACYhvarVz6KlrbcEwCQAAkM2rK1PL9DmWNVc+jpfEJkDa0Z2v5boSDmbwAAAAAAAAAAAAglq79cB9BUhfXrYt2KAAAQ7dLdaHl7/WpbRGOtXqz1HOwbMUyEJ9wbdh+bvgAAAAAAAAAAAAADSs4Qft1IZ2a2ttwZAxdGtsn3BuTDjWfWMgDk3tVTeq53Nt6x2KO25PH9PLqyAAAAAAAAAAAAAAAGLbjFOrWiHXriZ8a1KuVv9YSiUgANbfhVPq+fx7Ou5fIdLpU9xAAAAAAAAAAAAAAAAASCAAAAA+TGPNl1yAAAAAAAAAAAAAAAAAEAkAAAACUEwAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAP/EADMQAAEEAgADBQcDBAMAAAAAAAQBAgMFBgcAECARFDFAQxITITAzQVAVFjIjNEKAJFNg/9oACAEBAAEIAP8AXJz2sarnpZgqqojJY5E7WdD5Y407XrZgp8FY9r2+0z8PkeRQY8B72S1vT7qdZDOIppYXe1EHmF2F8I2bKuE/m/ZVwv8AAzMLs34SSTSzOV0vFTen0s6SB43kMGQg+9j/AAssrIIXyyZBcyXlvMU/5WPXMlFbxFMhlZPCyWP8JsS17lQoKz5mu7TvtCor/wAJsM7vWSLB83XZ/dckSD8IvwRV4tClOtSyV+ZVFKDaikonxTt/BnpK6tJSA2msAFXvfzAqewPX/iV6Strhkn/CFUVWb/cT4BRT+E2sAvQk1dN6T9Y2f+C61uPsmtrnhms7b7x6vL9WDVw/rja7pIP5iY9UhfQROxOxP/HzkRCwrLPY7Fqg1VgxOzj3/wBq/YF6/wAEz6/TiLY12zxg2gV68GzwF+vBn9FN4wZNTEfTiKgnTth6pSoIEVZpsmph/wCc+f0UPhPs8BPoT7QK9CXY12/+C59frwzYF6zxF2cez+6rti1RaowmAiIqFJYPK5DfwY/XKRNb3p12QspnyUcrV7Uhtjx/oxZdeQ+CZ5fpwueX68S5feTeM1seR9ZXK5e1fk1F6dSEJKHj1/BkFchEPlNlyyLfQRr5zWcsiX08aeUzXHobkBs/EsaxSvjXzUUayytjTCsehpgHz+UyvM4qPtFFPszLSdZTfOV9oZVzpKFimZxXnYKV5HJ7tKGllJ4lmfPM+WXinwCzs4kmnj1eH6s+rovQyHGyMcmiYRzRFcvYgGGXViiOZBrAxfrpq1n3XVrfs/V0/pv1lZ/ZmsrP7s1dP6iatb911az7T6wMT6B+GXVciueqK1VReePY2Rkc0rB4NXReu/V4fpXGAWdZEs0HEMz4JmSxYxdpfUsRPkdk2Kz3UYaca7oGHEyWRMkrIYnyS2OzBYJlYABswKb4HZzbwW92x4fIAGeyNiFGx7EQaKJH/NyHEQb2Fz+DgZ602UUnlgtvBUXb3mH7MChVUBrdmCzzIw+KVk0TZItiUDASWWQ3GtrFYLqUNfIZMQpWSWEi8YLAkGJCcbLsXwVgwcfTrGtaqF2L+NnHvYoIceLZ8sCMDuIpWTRNki6pJWQxOklynPlnR4dPrE971OEk42dWtRBbFnTrSxfPWEhyZ1Ak+JGcsaIUXJAJPI2C+1ZFOXjCno/EgOLfGwrwyGY8zA6BYHqtnEHCfIyu564RExjlsErvOVSs5UGVn0D+yKjyivvWf0Oi8yivomL7+/yo+/eqS8a+K7tlMTOWxkRcY6KyIOY9jLEPA6BIGqlRjYVGZPMBmj0ZiR/KuX2bIZyeQyQRQsiPhXjWpyTUcwvLZN2sMMVXB0axPRRiwF4yHA7Qy3KMFmw29g8ZaWyh+qkRED0cmE5RamnsAM5ZtlFqGfIAGsRE71csVLZTfTgw29n8MewO0DtxTCuNnHogwgCdGtrt00MtXPxso5IaOIXljYim5EDCnkNl1Ksngs2cYVcpT3zFl4Pwkq+yEk0/OqivoxARQOdRaT01lEYPTXQl4EhAnzLm6EownEF29pPc2UphHPBaivvBDxTwMJKochGNA4zW5S4vnrFxrOpV889m/wAhaV0VtWzhzngzVp0whHGC5QlkIleXxsgn32Rti6QLEqsJScKr2b4MtQcupT1RsPIy1Br1ahkM0ZETZYZpox4nSzB2oNgrkD5G5dSgKrZrTZviyrPsSrMlZzejWxPucjfFyzrKErRFrxOAAZrI6IQerroqmthDg8jneM/qgffxOIZpBpmSw4rm8Fqxgp+Uk97yc+TpiikmkbHFR64nIRJretpQKiP2AuV9OQTemvL1fOQvfoONnzkJ3GDignIHvg3icrKlAt41Ybea4nHRZqiWJ8Mjo5ejFSe6ZOBJxlObwVTHigTTSEzPlm4wTGf0sPv5fk86xPucj7MDkvxVVXnT0xd2agwmP4uFQQ/0ui2xGquSffk1tWJUCIOFZVYluIo5tTiFVTE+/G6L/Fwr+Ffe3FMXSGuGL5p8F7U5YLiffJG2Z/lHsbIxzH5liL6aZTAugIOY8yIUego4KGuaND8i0y6oqu1JrTZZk/aytoL+0mycJ0vO+o4L6ueNMaHMAZKKR0YbiL7mZDDWMbGxGM8rLFHPE+ObLsMkp1UwDnrKrR85Vi/qPuAKpiuOtNmQM7WVdnlFrbdqE8oJpB52TQ41n8RfsC2/PZtYjJxrFnPEcMkuFQw+KKOCJscPl85tErcbmb0a3RP2yvTf5sDRTqNxaZ9bn9rYZJHyvV8vTj1FPf2TRooYmwQMibAWOUr0H42QifthOjBrRLLG4W+Z2Ja99vUFZz1nbMY8msk6LzBwLs1S3y6t/wCp+sDv8F1la/ZNZWn3frKwZA96EDyizvhnBCnsTIxRseooKCtaPFnOVfpkCgB11mXVFoQHjWcCXCNHL2Xbse+Csi567te5Xqiv8vMr2wvWJmuLE2d8552txxagiQflBPILOyeDGM2FuGMgM4mYssEjEx65bcAe0vVkmKiZDB2riuJxY7G+R+TX0dBVPnUgiUsiSefk975Xq+TlQYILdUEBj364sQp2TgQq90LFl8znOOLVWKmQc6jN7aqRI+AdlgTfA39wpUZcUfWVdoNbgsKE6rO0GqAXlF315PfWLyZ+mKJ80zI46oJK2qGETzZoUFgHKMVkuMkY+X1Ul8ZQl++Eocur7xiMZ0XuXV9ExzH3d8ZfFrMX1RvdE9r2YzsH+Al0x7ZGI9nmyw4DxXjlZPhJNOryQ+lPgvaldmlzWojGQ7QK9aXaBXo2OaXNkisevxVVXm1quXsb045l5lA9I1qbkO6EScLzfiiouR4AMf7ZFWfXFVhKwGfLFEnNIZALiWHxUUSEFZZgiEe2dUOY5jlY/orrIqqKaQFieUsyIV6SecPrBLQdYDbvXE8HbNUTjzCzOiI+RQ4qffPRYaLHAaCD2ReWUYYPeIpAxgRFeU8cvo1lWzpOSevnrKnBt4fdnW+tJWdslSbXF1sqxGdFVRWFzJ7AVHrsML2ZrNjGxsRjOi/x0O/FVhF3RGUJawF8saoJr+ySFoosIQsY4/4AgWAuJYibTXFcX2vBssGua7tVKzBrixVFWp15WAdjzI4o4Y0ZF12FaLaBvGMyXECqCVZGV1cTamMGEoaSChrGCw/j3NRyKjoRoB0X3P8ArV//xABBEAACAQIBBwcKBAUEAwAAAAABAgMABBEQEiAhMUFxIjJAUXKR0QUTIzBDUmGBocEzUGKxFEJTgpIkgIOTYMLS/9oACAEBAAk/AP8AbkwUDeTV5bfKUU6sPgcdF1UfE4VeW3/aKYMDvB/KOXM+qKLrNTsw3INSrwGSR0PWpwq/kcdUvL/eorV+KGorVOCGr+RB1Rcj9qkeQ9bEnJOyjeh1q3EVyJk1SxdR/JmCoilmJ3CuZzYl91d3q+ZzZV95d9MGRwGUjePyU8u7bN/tG31p5do2b/adn5LstkCfM6z63ZcoU+Y1j8l9rKzfX1vspVb6/ki50piYIOs4aqsp4viyHDv9bZzy/FU1d9LmyiJQ46jhr/JbC2f4mMY99QSQ9iQ1fTpxAavKUZ4xVd2h76ls/wDM+FPaf5nwq4s+9vCr+AcEJryjK3YQCknn7cngBXk+3UjfmYnvP/iMiRRrtZzgBQku3/RqWrS3i4ktU8ScIhV4PnElfw0nGOrCF+w5WrK4TgQ1TyRduI15Stfm+bU0UnZYHTmij7TAV5Stfk+dU8kvYiNWVw/EhasIU7blq/ho+EdXg/6lqeJ+MQq0t5exitCS0f8AXrWpEljbYyHEHo3LkbVFH7xqYn3YxzV4D1RIq9uU7MpFeUpz28Gq8B4xLV4BwiWvKU47OC1e3MnalJok+qmI96M81uIrkSJqlj909F5iQAr8yem8xoCW+RHRZ4oLiDmvKQFI6iaKkocMVII7+llQXIGLEAd9TxT3E/OeI4qB1A9EAmvfpHxq4eV/jsHAbum3DxP8Nh4jfQEN99JOHQvxm5EI62NOXkc4sx2k5CLSI+/zu6r+c8FAryi47cdSxSiUEqU+GgMTVoYkP803Iq/gTsAmvKndBXlTvgrylEeMVXVoe/wq6tB3+FeUohwiryp3QV5U74Kv4H7YIq0MqD+aHl0MDoSxRCIAsX+NeUXPYjq/nHFQaIu4l9znd2RykiEFWG0Gvxl5Ew6mHQeZbJ9WyIGjgOEQO96cIiDFmOwCrU3H63OaKtZIP1Ic8VKJYI4QobKmfLIcAKQTXe+Zvt61BDd7pk/9qTMljOBGWURwSQlS1Wsk/wCpzmCrU2/60OcKcOjgFWGwikCxznCUDc+TmXKfVegn2zAcBqybZM5z3mj+O5L8F0usQp+5yORtlb9hRJTYlxvHap1dGGIZTiDpuqIoxLMcAKJSPY9xvPZpydki/scnX5l/3GkfwHBTg1bY81x35N0yg8Dq6Dvmb98m5SPqaDukKkLGCQDjUL2wAxLrL41PJPANjuuGhvnbJsgRY/vkPnbbfC+ypcyffC+ptGXPn3Qpram81bboU2ZNk8bR/fJunXQnkggO10XGoXuQQCHaXwoOiTKA0ZJIGFb1A+oybpl/foO6ZiOB1jJtgl+jZDgZeXNw3DR2hhKuR4ZUmcuAXwavJ0h7BDVYXS8YmpJY3XYQCCKBuIiD6U7Uyg28QA9KNr0ksjttJBJNWF03CJq8nSDtkLTwxJC4cgPi2TaW862icTFy4eG8ZNs8v0XJvmUngNZ6Dsf0UvHdkOEE/opMk4gty+CIutyoqAK7lndzrY4aHOQ6xuYbxT9tDzkPUfWv2EHOc9QrnOdQ3KNw0IAzoVdHGphU4ntw+Do2pwpyHGCD0UeTYnoouO/oPNlXDgdxoZskTYHxyPhdwjkE+0XxGTZDCo0Z3ikG8ferT/kh8DV6A52I4KnLdwwFtgdwCakSSNtjKcQakSONdrMcAKu4Zyu0I4JGW9BcbUQFjVp/yTeAqd5ZDvP20dk0LDI+N3MOWR7NfE5BnSStgPGubEoHE7z0JMbqAcoe+niMjskiEFWU6waIhvO5ZK3TFRwXVoozuxwCqMSacwJ/RTn1apH1ttY/PKT50TMCDuwNa7cBSPg1archjxaifOmZQAN+Jy2qS9TbGHzpzOn9F+fSMjqcCrDAjR2eeCng2qiJrzvWOnaSRzizMdZORMLqccke4nieiJ6B9cye4dNMTtZjsQdZoeduSOXM23RhKzb3jObnVCI4/qT1k1CJY/qD1g1CzTbnkOdm6K+auQOROu2kwO1XGxx1jTT0Ca4U989FUMrDAg76BNi5+cR0VzpZWzVFAF9ssm929TdCWQezi5RqBLdffflNV9O/nZlRwz6iCdAAPtik3o1LmyxNmsNEEWKH/tNKFVQAAN3RkV0cYMpGoigXsj3xaHs/RR6d1FF8CdZ+VWpl/XL4VduIz7NOSuVykiMGVhuNEQzbptiNx0Paeik0AUsh3y0ioiDBVA1AdI/EufQr99DfO2ijz3IGJRdgqQWkR3ReNOzudpY4k6WqMa5ZPdWsc2NQox+FTxS5hzWzGBwOTdOuh+Jbehb7dJOMdoM3ix26B5/pYtGWaGdgAxTYa8p98NX1saubPvbwq6s+9vCru3eQDUlRtHIhwZWGsUheWQ4AVrkOuWT3mp/9XKOWR7NamMcg7j8D11hbXncr8KOJj9LLoHCO7Gb/AHDZ0hc+QKc1ScMTV7BG8jFmKguauJ5rtExTK5SRCGVhuNEQXvcsnDISpZSMRurVcwnzc6dTDT9FdIORMP2NOJruTa+4DqFEGd+TCnW1OXkkbOZjvOVmdztJJJOW4mhnkzuG0gVewSPGwZSwKGlzJCozlBxwPSk/0lwf8G3jQlFzCP5Jvsat5oD1jlrT+dtZZM4jYHU6yKfPRto3qeo6b5iLsG9j1CtSbI49yLpKWdyFUdZr2MYU8d/TEDwyDBgaxe1c+il0n7cZ5rinENzvhf7dei4mud0Kffqp+SOZGOag02KupBBG0VwW5/8AqmDKwBBB1HpkYlhcYFTQM9l9Y+Ondeej9yblVYQv2HIqwhTtuTV0YY/ch5OiCT8NIme03xHd2alDDeh5y8R03C3uN8f8j1A8Ug3N9uv1kbSyucFVRWEt84+UfwFIBLteDc/xWlKsDgQd2jM0Ug+vGkEV1Fz13EdY6bAkqfHaOB3VJ59P6T6nqN4pF2qwIPqU81bb5n2UmdKRy5m5zZcIb0b90nGojHKm1TogiAp5pP1Hp9ukvUf5hwNTiQf0Zfsat5IX/WNG3dxvc6lHzp/4qb3PZilCqNQAGoaIzZVHImHOWk7Eg5rj4ZcVgTXNJ1CkCRRLmqo/IYY5YztV1BFO9o/+SVB/Exe/DyvpUH8NH783hRN5L+rUndSKiDYqjAD1EQkjb6fEVjNZnZJ9mqMvI5+Q+JrW22R97t+YAEHcahjiB25igf7a/wD/xAAvEQABAwMDAwMEAgIDAQAAAAABAAIDBAUREiExEEFREyBAIjJQYRUwM3EUI4BC/9oACAECAQE/AP8AyBusILHUDpugXfiWRvcv+LIUYXDstJHUNJTYXHsv+NIE5jm/h+dlQ0Znd+lBSRRDZCMFOha7kKSggdyEbTChaYVHQQN4amwtbwEYwFPSRSjdVtGYHbcLjb8LG0vkACpadsMYAQDQj+umeueg/aIaVVU7ZoyFI3RIQfwtpp9curwgP6zwrtBok1efwtqi0Q6vKxj+sDJV1j1xavH4SMklUzRHFhAAN/rIBaqlofEQnkgkfghwqUt17qGohcNitedh/XrxsVLUQsG5VS5us4R4/Bh7uyjq52cFMusw5KbeiOQhem92oXiNfy0K/loUbvEjeW9mp17J4an3aY8KStnfyVrJ+4/hiM9+mQtllZ6brZZ/fXGfm88KOF8hwAobRK/k4TLOxn3bptqh8I2uHwjaoTwE6ytPBTrKRwU61TjgI0E45anQuby1aHeFhboZWAtCbA53DU2gnPDUy1TnkJtlJ5KbZWjkoWqEchC1w+EbXD4TrOx/27Ka0Ss4OU+F8ZwQuOfi0lIal36VPSRwtwAsNQ264CwemAtAXptRp2O5ajb4Dy1G2QeELZB4Qt1OOGptPGOGr02rQFgdMFYHU7rDVUUkczcEKrpDTO/XxbQ0CLI5We3yyrs0elk8/FtlQ6F/6THa9/ludp3V0ndM/bj4Y8Kgtxl+t3CipmsGGhfZwt0MrJCO3s3PTJ6j2ZPTcewbrJPC3QysBylpmSDDgq+2mL628I+Pg0NKZpgOyawMw1vCJAGSVPdY4zhu6N6d4TL0fCpKsVIyFnqXBv3Ka4QR8lOvDBwF/Nns1C9/pC9Dwm3iNOvEaN6HhG9/pfzZ7tTbww8hQ3CCTgoODvt65VXVimGSn3o+EL07woLpHKcO2Q4yCnND8tdwq6lMMxHb4NnixEZEOFdav0joCaHPdgKGzOcMuKlszm/aVbaYwxYKHCHKme2JpeVWV8kx0hfftyuEPJ95/S3KH0bcKjr5ITpKhe2VoeEeV2VxpjNHhQ2ZzvuKmszmjLSiHMfgq1Vfq/QURkFXeLXFr+A0ZKo26IAxOGFc3apzlWaIPcXFAdONkAirxMRhgQ53VlgbhzyFXWzX9bE9hYcO98bC84aqG1hn1vV5gbhrwF32VmmccsKCwudljpeIgx4cFbHaZwmqsZqgc1Eb/wBwUf3KnH0Ap25KuX+ZwKgrJKdpazuobjUE85ULi5v1D2XY/wDdjpamhtMD5RGFVULJxuFU2+aF2/CLSDgdQ0k4KprfNM7bhUtCyAcIDKurQ6mJ8LwrSf8Aux7JnFrfpCmuNQCd8KetkqG6X9lbf8zQE3YqoH0OKk5KP9oTOVRv1wg9LvDh4f5QeVaKZrj6pWkDjqThXmHH1ppwd1R3OJkQYUy4QHuhVxu4KMkZHlXCjha0yMO/W3UcLm+o87oSxgbbI1cbeSn3CAd1V3OF8ZjCO/Cs0OcvQOeuAeSrtTNafVCLirRD9Zf46VkmiEp/PwLPUBw0FAlyuMHrQkdwtO2Co7hHBCI2blWyolqMl/HXsqiATs0lVdK6nO4QWUHkd0ZHjgr1Hnnr6jxwhI88layVn99KWldUHYKngEDNI9lyqJafBZwpLhHPCY37FadsBW6D0YgO5WS1XioDRoHf4NNMYZA4KCYSMBCO4VzofTd6jeE06d1aIwINXXOk4WDlTQMkGHBT2fByxS0M8e5C/wBhbNUdNLKMtCliLNiooi/YKSmliGXBbOXPChoZ5Nw1QWfu9QwMjGGhYOVnUcdbvGDBqROrdWyh9R3qO4Q2CnmEbMlVExlkLj8EHyrXWek70ncIEchSRCTZ3CrLYWE+nwqJmiFoPXc7lZBTnBoyThVd3a3ZinqpZT9aJwNk3cjKpYgIQGK8MY3B7qzMYdR7qqiBgIenbE4QdnlQVcsJ+hUl3a7Z6a8OGQcrIC3G461rNcLgFRWwvI9ThRxiPZvCJHJVzrPVd6TeET4+DsUHFWyvDh6T+VuUW527IAN67k4VRUMphkqsrpKjvgLUFueUCQgVBXzQjSDsp53zOy/dQVD4XZZsp6+aYaSdllHJ5CwRwtQVHXSU55yFT1DKkZCGQcdSA5BuNuy3CudeGj0mcouK2Hw2P0uz3VBXiUaHcrO+Cj1llDGlxVZVGd+faQQskrIHZMZq4UNull42UFoYz791VUkLYDgI4BI7daOqMD8qKUPaHDqFq7BV9eIm6G8p79Ts/F53UcjmHU3lW+4iUaX8rPW8TkAMC59rW+VDSTSn6AoLPn/IVDQwxcBNAauU9gcNDuFWWstJdEiMdBsrPOSCw+y4XARDSzlSSOedTuVxv8e1QmSXV4QHW7OIlwgMHqeMqktz526uAobZFH9wyU2LR7AQVhVtQIG5KeS85T4HxjJCwrPky9SNldYTHJnz8m1Q+lFq8ojbrd4Mj1Eeep4wqW5PgZoxkJt7x/8AKF5YeQv5eNfzEabeYy7SopGvbkFTSiJpc5VdW6eTfhW2h9V/qP4UtPHI3Q8Kstj4TqZwrRSubmR/UBXWD1Y9Xj45UZAO6N1jYwNYMhRXYvkAIwEHZO3CO2yexsjdLlXW18Li6PhaT4UexVVSmJ2ey+oHPtG6o7i6nVZcDUbBUNMZ5MDhQxhgwgMlOGU0Y61VzdDKYwMr+WjkbiQYTyCTj5G+MJpI7q2VYlZoPKB3ytlpCqLdHL2T7O9m7UaIzU4a/lTwPjk0P9wIHKp6czvwxUlM2nbgIrGOoUjsBVUhkkc5ZOMfLhmMLtTVRVrJ2ftb8L9dcEKppWVAwVVUEsHG4WCegWCFS2+WfnYKmpGUwwEAefcRlV1qJGuJOYWnS7lYJWQeflQzOhOWqhuTZRh/3Jrs/d1GocrGEWgqa3RS8BOszPKbZmeVDboouya0BYyjk8dCR7qy3snG3KqKV9Md0QDv8tjt8jlUl0Me0qhnZKMgoElcLPvAxysgKWRjBqcVXXIyHTGqC6YOmVBwI1N4WSuestOyZpa9V9D6Dxjj5ZGekNQ+E5aVS3cSDD0yYPWfed1U18UA3VXWvmPOy4WVQXF0OzuFDMJBkIc9SrzOzAY3n58NVLCctKp7ww7SKKdkg+krJ7L/AEtu62U9XHEPrKqru9+0ewT3udud/bSVzoP9KlqmTt1NQOUQAqyqbBHk8qSUzPJd8/APK4Ucz2btKp7xKzZ6huUMnJwVNcoY+Dkqpu8j9m7J7y/cnKLuwTQR7f2VBO6J2phVHcI59ncqaobGMuOyrKozO1Hhcj8HlZ/rY4sTpS7v+RP/AI6//8QALhEAAgECBQMDAwQDAQAAAAAAAAECAxEEEBIhMRQgQEFRYRMwUCIjMnFCUoAz/9oACAEDAQE/AP8AnLUkfURqRfO5qR9RCkvw9rlWqoIlWcsk5IVeSOpmdTMddscr5RrOJSqqaErfhZS0oqz1s2RyfqLsuy7NsuDZlKehkZal+FrytGxyvuUJfpt+FxEryscP7a5MPL9VvwjJyu/u05aWR/BImThYt9tIhC5Af4O1x0Ex4aA8LE6VnSs6aZ00zpWdKxYWIsNAjQSLW/D2LI2LIsWLIsiyLLz1uSkojxEfQeJl6HUVDqKgsTMWKkLFRFiKbFWia0XysWyua0fWiPEQHi4jxUh4mZ1FQ6ioRxMvUjiI+pGSkPbxatXQidRzyu87suy+V2KckfVmKtM6iZ1Ez60z6szUzfO7L53eUKjgUquteLihbry3sjC+LXgpItZ+WldlCCj4fBXrKPBKerKzLMaQ9uzbOzLMsyzLMs89uxbiSEmWeUZ6ShWUluLfwas9CG3J7iRDDuR0i9x4Re5UouHZyRw7Z0rOl+TpF7nSfJ00jppHS/J0i9zpfk6UlQaOOylRcxYT5OkXuTw7iNCbi9ilPWvBxMryPUw9Pe5tGJPEpcEcSnyV563nCFylR0my+0zZlSjqJwtlyihPQyWKS4IYlPk2lExFPe56mGlaXg1XeZ6lCP7dzEyaiXa5Lt8ZcjMNC40YibgUsRcUk13udiriLGGk5CMTCwjjK7XJdvgw0m4laP7dxclF2n4DJ85Uf/NInRU2iWGha7J6U7Lsw/AmYhpzGmU6soFOspCs89kTrKJUrSkK5h2lPLEcdkNLdmRw0LXRCioNsrP9prKHJH77KsbPLDS1RN7GKqW2Qko7vNGFkclTDuUh0JodOQlKBRm3nXm0ySckKnIVCbKeHcZHDMTIebSlujC1L7MdzEy0wypRuxeBiYf5HyUJ6XYXFyVDXPcr01DjPkhLSyFRS4Le+VjSac9JpNOVvYnUUeSctTOM6FNT5IUNE9h8XK89TsfJhoevg1I6lYqLS7C9yhV1bHL2MQ/1ZrYW5GbhwQxX+xGsmc5SnYixsjO+XBKskSxX+pKTnyPYe+eHf6hbPcr1dOx8lOOp2KcNKt4LMRS1D2IyKNdNWZWe+2aRwJORTw1+SNJQyvZFVvUYZvcxLZSk7l7xEyVJSKmGtwNOIty2dB77laukrIlIW5h6WlC8LkrUrCR/Re3Ob2IU3Ip0lAe/BZs4LkqCZCCjcnBSIUUhOxyWaFtyTpKZOm4i3zvfg39RooUrnHiNatmV6OjdZWzjHW7FKGlW7rvJySJV4R4J4mT4KdSUpGzWdSGpWJR0O2aWVCjr3Ylp2Xi87oa1bMrUNAlnho/5Hz28EqiRPEEqrkciTRFuJRrp85/JiY/5dlGhrEtOyP47vx8RK0bHOeF/jYXZOtpJ15sep+pubiEy9tilTcmRWxCSbHdmJ/jbNOxQleNvJxM7ysJWeeGnvY9eydHUdKdKzp5HTSHhWkOOlkY63YpU1CNivW07IjNp3KWIUmYmd3na7MNO0reS8PdksPZZqWjgo1tXInck0inPXu+5FSiplKloK09CuN37qdHVEjhrC8jge6K9LQ8kXfoRryiRxMXyfU0zuiFRVF28lmVJ23KtR1GLuoq0D08txTVmVaTpu6y4zZCs4FOvGR/Qmi6F8k68Yk6zmLvo1/cTT4LtHPktXJJNWZUw7h2LYuhfBGvKIsW/YeLfsSrykf2XQ9+9u/BTquBGqpFvL5KuGUhwceS/tlbv5LIinN2KdBRRWo+w4tcl+yDs7lKtr282UFLknhv9Rxt9hlOi5kKSpiRxyVqKnwSjYXZhYW38+VNTJ4fTwOEjg3Zuj+iFOUiGGSErdtSkpInTcHuXypUnUkRVlp89/AvkcIsnhrkqEokKEpEMPo5El3rbknFS5KtDSQg2UoKmrC/HtCj+RX/HX//Z\" style=\"max-width: 100%; border-radius: 8px;\"><br>', '2025-12-12 00:00:00', '2026-12-12 00:00:00', 'completed', NULL, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `subjects`
--

CREATE TABLE `subjects` (
  `subject_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `subject_name` varchar(150) NOT NULL,
  `credits` int(11) DEFAULT 0,
  `teacher_name` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `subjects`
--

INSERT INTO `subjects` (`subject_id`, `user_id`, `subject_name`, `credits`, `teacher_name`) VALUES
(1, 1, 'Cấu trúc dữ liệu và giải thuật', 3, 'Thầy Nguyễn Văn A'),
(2, 1, 'Lập trình ứng dụng di động', 3, 'Cô Trần Thị B'),
(3, 1, 'Trí tuệ nhân tạo', 3, 'Thầy Lê Văn C'),
(4, 1, 'Tiếng Anh chuyên ngành', 2, 'Cô Phạm Thị D'),
(5, 1, 'Quản trị dự án CNTT', 3, 'Thầy Hoàng Văn E'),
(6, 2, 'Toán rời rạc', 3, 'Thầy Tuấn'),
(7, 2, 'Hệ điều hành', 3, 'Cô Lan'),
(8, 2, 'Mạng máy tính', 3, 'Thầy Bình'),
(9, 3, 'Thiết kế đồ họa', 3, 'Cô Hương'),
(10, 3, 'Phát triển Web', 3, 'Thầy Hưng'),
(11, 3, 'Cơ sở dữ liệu', 3, 'Cô Ngọc'),
(12, 4, 'Trí tuệ nhân tạo', 3, 'Thầy Huy'),
(13, 4, 'Lập trình Python', 3, 'Cô Mai'),
(14, 4, 'Kỹ nghệ phần mềm', 3, 'Thầy Đạt'),
(15, 5, 'Thương mại điện tử', 3, 'Cô An'),
(16, 5, 'Marketing số', 3, 'Thầy Phúc'),
(17, 5, 'Quản trị dự án', 3, 'Cô Tâm'),
(18, 2, 'Kiến trúc máy tính', 3, 'Thầy Nam'),
(19, 2, 'Lập trình C++', 3, 'Cô Vy'),
(20, 2, 'Cấu trúc dữ liệu', 3, 'Thầy Kiên'),
(21, 2, 'Nhập môn AI', 3, 'Cô Hà'),
(22, 2, 'Đồ họa máy tính', 3, 'Thầy Lâm'),
(23, 2, 'An toàn thông tin', 3, 'Cô Trâm'),
(24, 2, 'Kỹ năng mềm', 2, 'Thầy Tùng'),
(25, 3, 'Tiếng Nhật 1', 3, 'Cô Yến'),
(26, 3, 'Lập trình Java', 3, 'Thầy Cường'),
(27, 3, 'Toán rời rạc', 3, 'Cô Mai'),
(28, 3, 'Phân tích dữ liệu', 3, 'Thầy Bảo'),
(29, 3, 'Lập trình Android', 3, 'Cô Tuyết'),
(30, 3, 'Pháp luật đại cương', 2, 'Thầy Sơn'),
(31, 3, 'Xác suất thống kê', 3, 'Cô Đào'),
(32, 4, 'Lập trình Web', 3, 'Thầy Vinh'),
(33, 4, 'Điện toán đám mây', 3, 'Cô Ngân'),
(34, 4, 'Khởi nghiệp CNTT', 2, 'Thầy Toàn'),
(35, 4, 'Bảo mật ứng dụng', 3, 'Cô Phượng'),
(36, 4, 'Kiểm thử phần mềm', 3, 'Thầy Hải'),
(37, 4, 'Mạng không dây', 3, 'Cô Thủy'),
(38, 4, 'Quản trị mạng', 3, 'Thầy Tuấn'),
(39, 5, 'Thiết kế UI/UX', 3, 'Cô Chi'),
(40, 5, 'Đồ án cơ sở', 3, 'Thầy Quang'),
(41, 5, 'Kinh tế vĩ mô', 3, 'Cô Lan'),
(42, 5, 'Hệ quản trị CSDL', 3, 'Thầy Đức'),
(43, 5, 'Tiếng Anh giao tiếp', 2, 'Cô Quỳnh'),
(44, 5, 'Lập trình iOS', 3, 'Thầy Hưng'),
(45, 5, 'Thực tập tốt nghiệp', 3, 'Cô Ngọc');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `password_hash`) VALUES
(1, 'Trần quốc cường', 'cuontran204@gmail.com', '12092004'),
(2, 'Nguyễn Hải Phong', 'haiphong@edu.vn', '123456'),
(3, 'Trần Mai Linh', 'mailinh@edu.vn', '123456'),
(4, 'Lê Minh Triết', 'minhtriet@edu.vn', '123456'),
(5, 'Phạm Ngọc Hân', 'ngochan@edu.vn', '123456');

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `chat_history`
--
ALTER TABLE `chat_history`
  ADD PRIMARY KEY (`chat_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `grades`
--
ALTER TABLE `grades`
  ADD PRIMARY KEY (`grade_id`),
  ADD KEY `subject_id` (`subject_id`);

--
-- Chỉ mục cho bảng `schedules`
--
ALTER TABLE `schedules`
  ADD PRIMARY KEY (`schedule_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`subject_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Chỉ mục cho bảng `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `chat_history`
--
ALTER TABLE `chat_history`
  MODIFY `chat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `grades`
--
ALTER TABLE `grades`
  MODIFY `grade_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT cho bảng `schedules`
--
ALTER TABLE `schedules`
  MODIFY `schedule_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT cho bảng `subjects`
--
ALTER TABLE `subjects`
  MODIFY `subject_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT cho bảng `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `chat_history`
--
ALTER TABLE `chat_history`
  ADD CONSTRAINT `chat_history_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `grades`
--
ALTER TABLE `grades`
  ADD CONSTRAINT `grades_ibfk_1` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`subject_id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `schedules`
--
ALTER TABLE `schedules`
  ADD CONSTRAINT `schedules_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Các ràng buộc cho bảng `subjects`
--
ALTER TABLE `subjects`
  ADD CONSTRAINT `subjects_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
