CREATE TABLE projects (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

    client_id BIGINT UNSIGNED NOT NULL,

    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,

    budget_min DECIMAL(10,2) NULL,
    budget_max DECIMAL(10,2) NULL,

    application_open_at DATETIME NULL,
    application_close_at DATETIME NULL,

    deadline DATETIME NULL,

    status ENUM(
        'OPEN',
        'CLOSED',
        'CANCELLED'
    ) NOT NULL DEFAULT 'OPEN',

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (client_id) REFERENCES users(id)
        ON DELETE CASCADE,

    INDEX idx_projects_client_id (client_id),
    INDEX idx_projects_status (status),
    INDEX idx_projects_application_dates (
        application_open_at,
        application_close_at
    )
);
USE nexvo;

ALTER TABLE projects
ADD COLUMN complexity TINYINT NULL,
ADD COLUMN complexity_reason TEXT NULL;
DESCRIBE projects;