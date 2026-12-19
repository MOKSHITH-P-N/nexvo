CREATE TABLE freelancer_open_source (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    freelancer_id BIGINT UNSIGNED NOT NULL,

    project_name VARCHAR(200) NOT NULL,
    repository_url VARCHAR(500) NULL,
    contributions_count INT UNSIGNED NOT NULL DEFAULT 0,
    description TEXT NULL,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (freelancer_id)
        REFERENCES freelancer_profiles(id)
        ON DELETE CASCADE,

    INDEX idx_open_source_freelancer (
        freelancer_id
    )
);