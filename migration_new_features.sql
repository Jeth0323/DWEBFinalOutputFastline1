USE fl_db;

--Activity log tablee
CREATE TABLE IF NOT EXISTS activity_logs (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    admin_username VARCHAR(50)  NOT NULL,
    action         VARCHAR(100) NOT NULL,
    details        VARCHAR(255),
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Notifications table
CREATE TABLE IF NOT EXISTS notifications (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    title      VARCHAR(150) NOT NULL,
    message    TEXT         NOT NULL,
    type       ENUM('info','warning','emergency') DEFAULT 'info',
    is_active  TINYINT(1) DEFAULT 1,
    created_by VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
