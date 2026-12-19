CREATE TABLE freelancer_hackathons (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    freelancer_id BIGINT UNSIGNED NOT NULL,

    hackathon_name VARCHAR(200) NOT NULL,
    position VARCHAR(100) NULL,
    won BOOLEAN NOT NULL DEFAULT FALSE,
    event_date DATE NULL,
    description TEXT NULL,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (freelancer_id)
        REFERENCES freelancer_profiles(id)
        ON DELETE CASCADE,

    INDEX idx_hackathons_freelancer (
        freelancer_id
    )
);