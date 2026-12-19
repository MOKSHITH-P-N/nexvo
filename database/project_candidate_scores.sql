CREATE TABLE project_candidate_scores (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,

    project_id BIGINT UNSIGNED NOT NULL,
    freelancer_id BIGINT UNSIGNED NOT NULL,

    project_score DECIMAL(5,2) DEFAULT NULL,
    education_score DECIMAL(5,2) DEFAULT NULL,
    dynamic_test_score DECIMAL(5,2) DEFAULT NULL,
    github_activity_score DECIMAL(5,2) DEFAULT NULL,
    communication_score DECIMAL(5,2) DEFAULT NULL,
    experience_score DECIMAL(5,2) DEFAULT NULL,
    others_composite_score DECIMAL(5,2) DEFAULT NULL,

    candidate_quality_score DECIMAL(5,2) DEFAULT NULL,
    model_score DECIMAL(10,4) DEFAULT NULL,

    model_version VARCHAR(50) DEFAULT NULL,
    calculated_at DATETIME DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),

    UNIQUE KEY unique_project_freelancer (project_id, freelancer_id),

    CONSTRAINT fk_pcs_project
        FOREIGN KEY (project_id)
        REFERENCES projects(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_pcs_freelancer
        FOREIGN KEY (freelancer_id)
        REFERENCES freelancer_profiles(id)
        ON DELETE CASCADE

) ENGINE=InnoDB
DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;