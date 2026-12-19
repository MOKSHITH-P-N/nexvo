CREATE TABLE education_levels (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    education_score DECIMAL(5,2) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO education_levels (name, education_score)
VALUES
    ('High School', 30),
    ('B.Sc CS', 50),
    ('BCA', 55),
    ('B.Tech IT', 68),
    ('B.Tech CSE', 70),
    ('MCA', 72),
    ('MBA Tech', 78),
    ('M.Tech', 85),
    ('PhD', 95);