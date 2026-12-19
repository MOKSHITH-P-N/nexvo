CREATE TABLE project_skills (
    project_id BIGINT UNSIGNED NOT NULL,
    skill_id BIGINT UNSIGNED NOT NULL,

    PRIMARY KEY (project_id, skill_id),

    FOREIGN KEY (project_id)
        REFERENCES projects(id)
        ON DELETE CASCADE,

    FOREIGN KEY (skill_id)
        REFERENCES skills(id)
        ON DELETE RESTRICT
);
DESCRIBE project_skills;
SELECT
    ps.project_id,
    ps.skill_id,
    s.name
FROM project_skills ps
JOIN skills s
    ON ps.skill_id = s.id
WHERE ps.project_id = 3;

ALTER TABLE project_skills
ADD COLUMN weight DECIMAL(5,4) NOT NULL DEFAULT 0.0000
AFTER skill_id;
DESCRIBE project_skills;