CREATE TABLE portfolio_projects (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    freelancer_id BIGINT UNSIGNED NOT NULL,

    title VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    technologies TEXT NULL,

    github_url VARCHAR(500) NULL,
    live_url VARCHAR(500) NULL,

    has_deployment BOOLEAN NOT NULL DEFAULT FALSE,
    github_stars INT UNSIGNED NOT NULL DEFAULT 0,

    complexity TINYINT NULL,
    complexity_reason TEXT NULL,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (freelancer_id)
        REFERENCES freelancer_profiles(id)
        ON DELETE CASCADE,

    INDEX idx_portfolio_projects_freelancer (
        freelancer_id
    )
);
ALTER TABLE projects
MODIFY COLUMN status
ENUM('OPEN','CLOSED','CANCELLED','COMPLETED')
NOT NULL DEFAULT 'OPEN';
SHOW COLUMNS FROM projects LIKE 'status';