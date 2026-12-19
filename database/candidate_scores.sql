CREATE TABLE candidate_scores (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    freelancer_id BIGINT UNSIGNED NOT NULL UNIQUE,

    project_score DECIMAL(5,2) NULL,
    education_score DECIMAL(5,2) NULL,
    dynamic_test_score DECIMAL(5,2) NULL,
    github_activity_score DECIMAL(5,2) NULL,
    communication_score DECIMAL(5,2) NULL,

    experience_score DECIMAL(5,2) NULL,
    others_composite_score DECIMAL(5,2) NULL,

    candidate_quality_score DECIMAL(5,2) NULL,

    quality_label ENUM(
        'EXCELLENT',
        'GOOD',
        'AVERAGE',
        'POOR'
    ) NULL,

    model_version VARCHAR(50) NULL,
    calculated_at DATETIME NULL,

    FOREIGN KEY (freelancer_id)
        REFERENCES freelancer_profiles(id)
        ON DELETE CASCADE
);
SHOW TABLES;
