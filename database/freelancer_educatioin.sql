CREATE TABLE freelancer_education (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    freelancer_id BIGINT UNSIGNED NOT NULL,
    education_level_id BIGINT UNSIGNED NOT NULL,

    institution VARCHAR(200) NULL,
    field_of_study VARCHAR(150) NULL,
    start_year YEAR NULL,
    end_year YEAR NULL,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (freelancer_id)
        REFERENCES freelancer_profiles(id)
        ON DELETE CASCADE,

    FOREIGN KEY (education_level_id)
        REFERENCES education_levels(id)
        ON DELETE RESTRICT,

    INDEX idx_freelancer_education_freelancer (
        freelancer_id
    )
);