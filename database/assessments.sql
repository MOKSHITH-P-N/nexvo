CREATE TABLE assessments (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    freelancer_id BIGINT UNSIGNED NOT NULL,

    assessment_type VARCHAR(100) NOT NULL,

    score DECIMAL(5,2) NULL,
    communication_score DECIMAL(5,2) NULL,

    started_at DATETIME NULL,
    completed_at DATETIME NULL,
    expires_at DATETIME NULL,

    status ENUM(
        'IN_PROGRESS',
        'COMPLETED',
        'EXPIRED'
    ) NOT NULL DEFAULT 'IN_PROGRESS',

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (freelancer_id)
        REFERENCES freelancer_profiles(id)
        ON DELETE CASCADE,

    INDEX idx_assessments_freelancer (
        freelancer_id
    ),

    INDEX idx_assessments_expiry (
        expires_at
    )
);
USE nexvo;

ALTER TABLE assessments
ADD COLUMN skill_id BIGINT UNSIGNED NULL AFTER freelancer_id;

ALTER TABLE assessments
ADD CONSTRAINT fk_assessments_skill
FOREIGN KEY (skill_id)
REFERENCES skills(id);

ALTER TABLE assessments
MODIFY COLUMN status
ENUM('IN_PROGRESS','COMPLETED','EXPIRED','VIOLATION')
NOT NULL DEFAULT 'IN_PROGRESS';

ALTER TABLE assessments
ADD COLUMN retry_available_at DATETIME DEFAULT NULL
AFTER expires_at;