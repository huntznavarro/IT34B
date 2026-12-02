CREATE TABLE user_sessions(
    -- session id to be used in dashboards and references
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    -- User ID reference 
    user_id INT NOT NULL,
    -- Session Attributes
    session_start DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    session_end DATETIME DEFAULT NULL,
    session_duration INT DEFAULT NULL,

    -- Constraints and foreign key Implementation 
    CONSTRAINT fk_user_sessions_user_id 
        FOREIGN KEY (user_id) 
        REFERENCES users(user_id) 
        ON DELETE CASCADE
        ON UPDATE CASCADE
);


ALTER TABLE users
    ADD COLUMN user_google_id     VARCHAR(255) UNIQUE NULL AFTER user_password,
    ADD COLUMN user_auth_provider ENUM('local','google') NOT NULL DEFAULT 'local' AFTER user_role,
    ADD COLUMN user_avatar_url    VARCHAR(255) NULL AFTER user_auth_provider;

ALTER TABLE users MODIFY user_password VARCHAR(255) NULL;