DROP TABLE project_applications;

CREATE TABLE project_applications (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    project_id BIGINT UNSIGNED NOT NULL,
    freelancer_id BIGINT UNSIGNED NOT NULL,
    cover_letter TEXT NULL,
    status ENUM(
        'APPLIED',
        'SHORTLISTED',
        'REJECTED',
        'HIRED'
    ) NOT NULL DEFAULT 'APPLIED',
    applied_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (id),

    UNIQUE KEY unique_project_freelancer (
        project_id,
        freelancer_id
    ),

    CONSTRAINT fk_application_project
        FOREIGN KEY (project_id)
        REFERENCES projects(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_application_freelancer
        FOREIGN KEY (freelancer_id)
        REFERENCES freelancer_profiles(id)
        ON DELETE CASCADE
) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_0900_ai_ci;
  DESCRIBE project_applications;
  ALTER TABLE project_applications
DROP COLUMN cover_letter;
ALTER TABLE project_applications
MODIFY COLUMN status
ENUM(
    'APPLIED',
    'SHORTLISTED',
    'NOT_ACCEPTED',
    'REJECTED',
    'HIRED'
) NOT NULL DEFAULT 'APPLIED';
SHOW COLUMNS FROM project_applications LIKE 'status';
ALTER TABLE project_applications
MODIFY COLUMN status
ENUM(
    'APPLIED',
    'SHORTLISTED',
    'NOT_ACCEPTED',
    'REJECTED',
    'HIRED',
    'CANCELLED'
)
NOT NULL DEFAULT 'APPLIED';