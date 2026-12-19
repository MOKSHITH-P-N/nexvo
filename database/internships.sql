CREATE TABLE freelancer_internships (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    freelancer_id BIGINT UNSIGNED NOT NULL,

    company_name VARCHAR(200) NOT NULL,
    role VARCHAR(150) NULL,

    start_date DATE NOT NULL,
    end_date DATE NULL,

    description TEXT NULL,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (freelancer_id)
        REFERENCES freelancer_profiles(id)
        ON DELETE CASCADE,

    INDEX idx_internships_freelancer (
        freelancer_id
    )
);