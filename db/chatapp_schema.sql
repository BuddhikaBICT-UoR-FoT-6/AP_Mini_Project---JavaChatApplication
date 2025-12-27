-- Chat Application schema generated from JPA entities
-- Entities: com.chatapp.model.entity.User, Chat, ChatSubscription
-- Target DB: MySQL 8+

-- Create DB (optional; matches persistence.xml: jdbc:mysql://127.0.0.1:3306/chatapp)
CREATE DATABASE IF NOT EXISTS `chatapp`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE `chatapp`;

-- Drop in dependency order (optional)
DROP TABLE IF EXISTS `chat_subscriptions`;
DROP TABLE IF EXISTS `chats`;
DROP TABLE IF EXISTS `users`;

-- Table: users
CREATE TABLE `users` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `email` VARCHAR(255) NOT NULL,
  `username` VARCHAR(50) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `nick_name` VARCHAR(255) NOT NULL,
  `profile_picture` LONGBLOB NULL,
  `is_admin` BOOLEAN NOT NULL DEFAULT FALSE,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_users_email` (`email`),
  UNIQUE KEY `uk_users_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Table: chats
CREATE TABLE `chats` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `created_at` DATETIME(6) NOT NULL,
  `started_at` DATETIME(6) NULL,
  `ended_at` DATETIME(6) NULL,
  `file_path` VARCHAR(1024) NULL,
  `is_active` BOOLEAN NOT NULL DEFAULT FALSE,
  `file_name` VARCHAR(255) NOT NULL,
  `file_data` LONGBLOB NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_chats_is_active` (`is_active`),
  KEY `idx_chats_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Table: chat_subscriptions
CREATE TABLE `chat_subscriptions` (
  `id` BIGINT NOT NULL AUTO_INCREMENT,
  `user_id` BIGINT NOT NULL,
  `chat_id` BIGINT NOT NULL,
  `subscribed_at` DATETIME(6) NOT NULL,
  `unsubscribed_at` DATETIME(6) NULL,
  `is_active` BOOLEAN NOT NULL DEFAULT TRUE,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_chat_subscriptions_user_chat` (`user_id`, `chat_id`),
  KEY `idx_chat_subscriptions_user_id` (`user_id`),
  KEY `idx_chat_subscriptions_chat_id` (`chat_id`),
  CONSTRAINT `fk_chat_subscriptions_user`
    FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_chat_subscriptions_chat`
    FOREIGN KEY (`chat_id`) REFERENCES `chats` (`id`)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


USE `chatapp`;

-- 1) Admin user(s)
-- Password is stored as plain text in your codebase (no hashing), so this matches that behavior.
INSERT INTO `users` (`email`, `username`, `password`, `nick_name`, `profile_picture`, `is_admin`)
VALUES
  ('admin@chatapp.local', 'admin', 'admin123', 'Administrator', NULL, TRUE);

-- Optional: a second admin
INSERT INTO `users` (`email`, `username`, `password`, `nick_name`, `profile_picture`, `is_admin`)
VALUES
  ('superadmin@chatapp.local', 'superadmin', 'superadmin123', 'Super Admin', NULL, TRUE);


-- 2) Sample chats
-- Note: file_data is required (NOT NULL). Using an empty BLOB or small text is fine.
INSERT INTO `chats`
  (`name`, `created_at`, `started_at`, `ended_at`, `file_path`, `is_active`, `file_name`, `file_data`)
VALUES
  ('General Chat', NOW(6), NULL, NULL, NULL, TRUE,  'general_chat.txt',  _binary 'Welcome to General Chat\n'),
  ('Project Discussion', NOW(6), NULL, NULL, NULL, TRUE,  'project_chat.txt',  _binary 'Project chat created\n'),
  ('Announcements', NOW(6), NULL, NULL, NULL, FALSE, 'announcements.txt', _binary 'Announcements archive\n');