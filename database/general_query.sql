USE nexvo;

SELECT * FROM freelancer_profiles;
USE nexvo;

DESCRIBE freelancer_skills;

SELECT * FROM freelancer_skills;
DESCRIBE skills;
SELECT id, name, is_active
FROM skills
ORDER BY id;
USE nexvo;

DESCRIBE education_levels;
DESCRIBE freelancer_education;
DESCRIBE freelancer_experience;
SELECT id, name, score
FROM education_levels
ORDER BY id;
USE nexvo;

SELECT id, name, education_score
FROM education_levels
ORDER BY id;
SELECT * FROM freelancer_experience;

SELECT
    id,
    freelancer_id,
    title,
    technologies,
    has_deployment,
    github_stars,
    complexity,
    complexity_reason
FROM portfolio_projects;

DESCRIBE assessments;

USE nexvo;

SELECT COUNT(*) AS assessment_count
FROM assessments;

DESCRIBE freelancer_skills;

USE nexvo;

SELECT
    fs.skill_id,
    s.name
FROM freelancer_skills fs
JOIN skills s ON s.id = fs.skill_id
WHERE fs.freelancer_id = YOUR_FREELANCER_ID;

USE nexvo;

SELECT id, user_id, bio
FROM freelancer_profiles;

USE nexvo;

SELECT
    fs.skill_id,
    s.name
FROM freelancer_skills fs
JOIN skills s ON s.id = fs.skill_id
WHERE fs.freelancer_id = 1;

SELECT *
FROM assessment_answers
WHERE assessment_id = 3;

SELECT
    a.id,
    a.status,
    a.score,
    a.completed_at,
    a.expires_at,
    aq.questions,
    aa.answers
FROM assessments a
JOIN assessment_questions aq
    ON aq.assessment_id = a.id
LEFT JOIN assessment_answers aa
    ON aa.assessment_id = a.id
WHERE a.id = 4;

SELECT answers
FROM assessment_answers
WHERE assessment_id = 5;

SELECT questions
FROM assessment_questions
WHERE assessment_id = 5;
SHOW CREATE TABLE assessments;

SHOW CREATE TABLE assessments;
DESCRIBE assessment_violations;

SELECT id, name
FROM skills
WHERE id NOT IN (
    SELECT skill_id
    FROM freelancer_skills
    WHERE freelancer_id =3

);
SELECT id, user_id
FROM freelancer_profiles;
SELECT
    id,
    freelancer_id,
    skill_id,
    status,
    started_at,
    expires_at,
    retry_available_at
FROM assessments
ORDER BY id DESC;
SELECT *
FROM freelancer_skills
WHERE freelancer_id = 1
  AND skill_id = 4;
INSERT INTO freelancer_skills (freelancer_id, skill_id)
VALUES (1, 4);
UPDATE assessments
SET
    expires_at = DATE_SUB(NOW(), INTERVAL 1 MINUTE)
WHERE id = 8;
SELECT
    id,
    skill_id,
    status,
    started_at,
    expires_at,
    retry_available_at
FROM assessments
WHERE id = 8;
SELECT
    id,
    skill_id,
    status,
    retry_available_at
FROM assessments
WHERE skill_id = 4
ORDER BY id DESC;
USE nexvo;

DESCRIBE candidate_scores;
SHOW CREATE TABLE candidate_scores;
USE nexvo;

SELECT *
FROM candidate_scores;
USE nexvo;

SELECT *
FROM candidate_scores
WHERE freelancer_id = 1;
USE nexvo;

SELECT id, freelancer_id, skill_id, score, status, expires_at
FROM assessments
WHERE freelancer_id = 1
ORDER BY id DESC;
USE nexvo;

SELECT
    freelancer_id,
    project_score,
    education_score,
    dynamic_test_score,
    github_activity_score,
    communication_score,
    experience_score,
    others_composite_score,
    candidate_quality_score,
    quality_label,
    model_version,
    calculated_at
FROM candidate_scores
WHERE freelancer_id = 1;
USE nexvo;

SHOW TABLES LIKE 'project_applications';
SELECT
    NOW() AS mysql_now,
    UTC_TIMESTAMP() AS utc_now,
    @@session.time_zone AS session_timezone,
    @@global.time_zone AS global_timezone;
SELECT
    id,
    status,
    application_open_at,
    application_close_at,
    NOW() AS mysql_now,
    application_open_at <= NOW() AS opened,
    application_close_at >= NOW() AS not_expired
FROM projects
WHERE id = 4;
ALTER TABLE projects
MODIFY COLUMN status ENUM('OPEN', 'CLOSED', 'CANCELLED')
NOT NULL DEFAULT 'OPEN';
DESCRIBE projects;
SELECT
    id,
    title,
    status,
    application_close_at
FROM projects
ORDER BY id;
UPDATE projects
SET status = 'CLOSED'
WHERE status = 'OPEN'
  AND application_close_at IS NOT NULL
  AND application_close_at < NOW();
  SELECT
    id,
    title,
    status,
    application_close_at
FROM projects
ORDER BY id;
SELECT
    id,
    status,
    application_open_at,
    application_close_at,
    NOW() AS now_time,
    application_open_at <= NOW() AS opened,
    application_close_at >= NOW() AS not_expired
FROM projects
WHERE id = 4;
UPDATE projects
SET application_open_at = '2026-10-03 19:00:00',
    application_close_at = '2026-10-10 23:59:59'
WHERE id = 4;
SELECT
    id,
    status,
    application_open_at,
    application_close_at,
    NOW() AS current_time,
    application_open_at <= NOW() AS opened,
    application_close_at >= NOW() AS not_expired
FROM projects
WHERE id = 4;
SELECT
    id,
    status,
    application_open_at,
    application_close_at,
    NOW() AS server_time,
    application_open_at <= NOW() AS opened,
    application_close_at >= NOW() AS not_expired
FROM projects
WHERE id = 4;
SELECT
    u.id AS user_id,
    u.email,
    u.role,
    fp.id AS freelancer_profile_id
FROM users u
LEFT JOIN freelancer_profiles fp
    ON fp.user_id = u.id
WHERE u.email = 'freelancer1@nexvo.test';
SELECT
    id,
    project_id,
    freelancer_id,
    status
FROM project_applications
WHERE id = 1;
DESCRIBE project_skills;
SELECT * FROM project_skills;
SELECT
    ps.project_id,
    ps.skill_id,
    s.name AS skill,
    ps.weight
FROM project_skills ps
JOIN skills s
    ON s.id = ps.skill_id
WHERE ps.project_id = 5
ORDER BY ps.weight DESC;
SELECT
    project_id,
    SUM(weight) AS total_weight
FROM project_skills
WHERE project_id = 5
GROUP BY project_id;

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
DESCRIBE project_candidate_scores;
SELECT
    project_id,
    freelancer_id,
    project_score,
    education_score,
    dynamic_test_score,
    github_activity_score,
    communication_score,
    experience_score,
    others_composite_score,
    candidate_quality_score,
    model_score,
    model_version,
    calculated_at
FROM project_candidate_scores
WHERE project_id = 5
  AND freelancer_id = 2;
  SELECT
    u.id AS user_id,
    u.name,
    u.email,
    u.role,
    fp.id AS freelancer_profile_id
FROM users u
LEFT JOIN freelancer_profiles fp
    ON fp.user_id = u.id
WHERE u.email = 'freelancer2@nexvo.test';
SELECT
    project_id,
    freelancer_id,
    project_score,
    education_score,
    dynamic_test_score,
    github_activity_score,
    communication_score,
    experience_score,
    others_composite_score,
    candidate_quality_score,
    model_score,
    model_version,
    calculated_at
FROM project_candidate_scores
WHERE project_id = 5
ORDER BY freelancer_id;
SELECT id, title, status, application_open_at, application_close_at, deadline
FROM projects
WHERE id = 5;
UPDATE projects
SET deadline = '2026-10-01 23:59:59'
WHERE id = 5;
SELECT id, title, status, deadline
FROM projects
WHERE id = 5;
UPDATE projects
SET deadline = '2026-10-20 23:59:59'
WHERE id = 5;
SELECT id, title, status, deadline
FROM projects
WHERE id = 5;
SHOW COLUMNS FROM projects LIKE 'status';
SHOW COLUMNS FROM project_applications LIKE 'status';
UPDATE projects
SET deadline = '2026-10-01 23:59:59'
WHERE id = 5;
SELECT id, project_id, freelancer_id, status
FROM project_applications
WHERE project_id = 5;
SELECT id, project_id, freelancer_id, status
FROM project_applications
WHERE project_id = 5;
SELECT id, project_id, freelancer_id, status
FROM project_applications
WHERE project_id = 5
ORDER BY id;
UPDATE projects
SET deadline = '2026-10-20 23:59:59'
WHERE id = 5;
SELECT id, project_id, freelancer_id, status
FROM project_applications
WHERE project_id = 5
ORDER BY id;
SELECT id, project_id, freelancer_id, status
FROM project_applications
WHERE project_id = 5
ORDER BY id;
UPDATE projects
SET deadline = '2026-10-01 23:59:59'
WHERE id = 5;
UPDATE project_applications
SET status = 'APPLIED'
WHERE project_id = 5;
UPDATE projects
SET deadline = '2026-10-20 23:59:59',
    status = 'OPEN'
WHERE id = 5;
SELECT id, project_id, freelancer_id, status
FROM project_applications
WHERE project_id = 5
ORDER BY id;
SELECT id, project_id, freelancer_id, status
FROM project_applications
WHERE project_id = 5
ORDER BY id;
SELECT id, title, status, deadline
FROM projects
WHERE id = 5;
UPDATE projects
SET deadline = '2026-10-01 23:59:59'
WHERE id = 5;
SELECT id, freelancer_id, status
FROM project_applications
WHERE project_id = 5
ORDER BY id;
SELECT id, title, status
FROM projects
WHERE id = 5;
SELECT id, title, status, deadline
FROM projects
ORDER BY id DESC
LIMIT 5;
SELECT 
    p.id,
    p.title,
    p.description,
    p.budget_min,
    p.budget_max,
    p.application_open_at,
    p.application_close_at,
    p.deadline,
    p.status
FROM projects p
WHERE p.id = 4;
SELECT 
    ps.project_id,
    s.id AS skill_id,
    s.name AS skill_name,
    ps.weight
FROM project_skills ps
JOIN skills s ON s.id = ps.skill_id
WHERE ps.project_id = 4
ORDER BY ps.weight DESC;
SELECT id, name
FROM skills
WHERE name IN ('React', 'Node.js', 'Express.js', 'MySQL');
SELECT
    ps.project_id,
    s.name AS skill,
    ps.weight
FROM project_skills ps
JOIN skills s ON s.id = ps.skill_id
WHERE ps.project_id = 6
ORDER BY ps.weight DESC;
SELECT id, name, email, role
FROM users
WHERE role = 'FREELANCER'
ORDER BY id;
SELECT
    fp.id AS freelancer_profile_id,
    fp.user_id,
    u.name,
    u.email,
    fp.bio,
    fp.years_experience,
    fp.github_url
FROM freelancer_profiles fp
JOIN users u ON u.id = fp.user_id
WHERE fp.user_id IN (3, 6, 7)
ORDER BY fp.user_id;
SELECT
    fs.freelancer_id,
    u.name,
    s.id AS skill_id,
    s.name AS skill
FROM freelancer_skills fs
JOIN freelancer_profiles fp ON fp.id = fs.freelancer_id
JOIN users u ON u.id = fp.user_id
JOIN skills s ON s.id = fs.skill_id
WHERE fp.user_id IN (3, 6, 7)
ORDER BY fs.freelancer_id, s.name;
SELECT id, name
FROM skills
WHERE name IN ('React', 'Node.js', 'Express.js', 'MySQL', 'JWT', 'Java');
START TRANSACTION;

-- Freelancer 1 profile_id = 1
DELETE FROM freelancer_skills
WHERE freelancer_id = 1;

INSERT INTO freelancer_skills (freelancer_id, skill_id)
VALUES
(1, 7),   -- React
(1, 10),  -- Node.js
(1, 11),  -- Express.js
(1, 20),  -- MySQL
(1, 33);  -- JWT


-- Freelancer 2 profile_id = 2
DELETE FROM freelancer_skills
WHERE freelancer_id = 2;

INSERT INTO freelancer_skills (freelancer_id, skill_id)
VALUES
(2, 7),   -- React
(2, 10),  -- Node.js
(2, 11),  -- Express.js
(2, 20);  -- MySQL


-- Freelancer 3 profile_id = 3
DELETE FROM freelancer_skills
WHERE freelancer_id = 3;

INSERT INTO freelancer_skills (freelancer_id, skill_id)
VALUES
(3, 7),   -- React
(3, 10),  -- Node.js
(3, 3);   -- Java

COMMIT;
SELECT
    fs.freelancer_id,
    u.name,
    s.name AS skill
FROM freelancer_skills fs
JOIN freelancer_profiles fp ON fp.id = fs.freelancer_id
JOIN users u ON u.id = fp.user_id
JOIN skills s ON s.id = fs.skill_id
WHERE fs.freelancer_id IN (1, 2, 3)
ORDER BY fs.freelancer_id, s.name;
INSERT INTO freelancer_skills (freelancer_id, skill_id)
VALUES
(2, 7),   -- React
(2, 10),  -- Node.js
(2, 11),  -- Express.js
(2, 20);  -- 
SELECT id, name, email, role, password
FROM users
WHERE email = 'freelancer@nexvo.com';
DESCRIBE users;
UPDATE projects
SET deadline = NOW()
WHERE id = 6;
SELECT id, title, status, application_open_at, application_close_at, deadline
FROM projects
WHERE id = 6;
SELECT id, project_id, freelancer_id, status
FROM project_applications
WHERE project_id = 6
ORDER BY id;
SELECT id, title, status, deadline
FROM projects

SELECT
    freelancer_id,
    education_score,
    others_composite_score,
    candidate_quality_score,
    quality_label,
    calculated_at
FROM candidate_scores
WHERE freelancer_id = 1;
SELECT
    fp.id AS freelancer_id,
    fp.user_id,
    u.name,
    u.email
FROM freelancer_profiles fp
JOIN users u ON u.id = fp.user_id;
SELECT
    freelancer_id,
    project_score,
    education_score,
    dynamic_test_score,
    github_activity_score,
    communication_score,
    experience_score,
    others_composite_score,
    candidate_quality_score,
    quality_label,
    calculated_at
FROM candidate_scores
WHERE freelancer_id = 1;
SELECT
    id,
    user_id,
    bio,
    years_experience,
    github_url
FROM freelancer_profiles
ORDER BY id DESC
LIMIT 1;
SELECT
    id,
    name,
    email,
    role,
    created_at
FROM users
WHERE email = 'scoretest@nexvo.com';
SELECT
    id,
    user_id,
    bio,
    years_experience,
    github_url
FROM freelancer_profiles
WHERE user_id = (
    SELECT id
    FROM users
    WHERE email = 'scoretest@nexvo.com'
);
SELECT id, name, education_score
FROM education_levels
ORDER BY id;
SELECT
    freelancer_id,
    project_score,
    education_score,
    dynamic_test_score,
    github_activity_score,
    communication_score,
    experience_score,
    others_composite_score,
    candidate_quality_score,
    quality_label,
    calculated_at
FROM candidate_scores
WHERE freelancer_id = (
    SELECT id
    FROM freelancer_profiles
    WHERE user_id = 10
);
SELECT
    id,
    title,
    technologies,
    complexity,
    complexity_reason
FROM portfolio_projects
WHERE freelancer_id  = (
    SELECT id
    FROM freelancer_profiles
    WHERE user_id = 10
);
SELECT
    id,
    title,
    complexity,
    has_deployment,
    github_stars,
    github_url,
    live_url
FROM portfolio_projects
WHERE freelancer_id = 5;
SELECT id, name
FROM skills
ORDER BY id;
SELECT
    fs.skill_id,
    s.name
FROM freelancer_skills fs
JOIN skills s ON s.id = fs.skill_id
WHERE fs.freelancer_id = 5;
SHOW CREATE TABLE projects;
SHOW CREATE TABLE project_applications;