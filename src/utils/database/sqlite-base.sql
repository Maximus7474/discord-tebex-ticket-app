CREATE TABLE IF NOT EXISTS `users` (
    `id` TEXT PRIMARY KEY NOT NULL,
    `username` TEXT NOT NULL,
    `display_name` TEXT NULL,
    `avatar` TEXT NULL
);

CREATE INDEX IF NOT EXISTS `idx_users_username` ON `users` (`username`);
CREATE INDEX IF NOT EXISTS `idx_users_display_name` ON `users` (`display_name`);

CREATE TABLE IF NOT EXISTS `tickets` (
    `id` INTEGER PRIMARY KEY AUTOINCREMENT,
    `tbx_id` TEXT NULL,
    `subject` TEXT NULL,
    `channel_id` TEXT NULL,
    `status` INTEGER DEFAULT 0, /* 0 open, 1 closed */
    `author_id` TEXT NOT NULL, /* discord id of user opening the ticket */
    `opened_at` INTEGER DEFAULT (strftime('%s', 'now')),
    `closed_at` INTEGER NULL,

    FOREIGN KEY (`discord_id`) REFERENCES users(`id`)
);

CREATE TABLE IF NOT EXISTS `ticket_members` (
    `ticket_id` INTEGER NOT NULL,
    `discord_id` TEXT NOT NULL,

    UNIQUE(ticket_id, discord_id),
    FOREIGN KEY (`discord_id`) REFERENCES users(`id`),
    FOREIGN KEY (`ticket_id`) REFERENCES tickets(`id`)
);

CREATE TABLE IF NOT EXISTS `ticket_messages` (
    `id` INTEGER PRIMARY KEY AUTOINCREMENT,
    `ticket_id` INTEGER NOT NULL,
    `author_id` TEXT NOT NULL,
    `content` TEXT NOT NULL,
    `attachments` TEXT NULL,
    `sent_at` INTEGER DEFAULT (strftime('%s', 'now')),
    `edited_at` INTEGER NULL,

    FOREIGN KEY (`author_id`) REFERENCES users(`id`),
    FOREIGN KEY (`ticket_id`) REFERENCES tickets(`id`)
);