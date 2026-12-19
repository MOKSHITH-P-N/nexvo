CREATE TABLE skills (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

    name VARCHAR(100) NOT NULL UNIQUE,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
DESCRIBE skills;
INSERT INTO skills (name) VALUES
('C'),
('C++'),
('Java'),
('Python'),
('JavaScript'),
('TypeScript'),
('React'),
('Angular'),
('Vue.js'),
('Node.js'),
('Express.js'),
('Spring Boot'),
('Django'),
('Flask'),
('FastAPI'),
('HTML'),
('CSS'),
('Tailwind CSS'),
('Bootstrap'),
('MySQL'),
('PostgreSQL'),
('MongoDB'),
('Redis'),
('Git'),
('GitHub'),
('Docker'),
('Jenkins'),
('AWS'),
('Machine Learning'),
('Deep Learning'),
('Natural Language Processing'),
('Data Science');
SELECT * FROM skills ORDER BY id;
INSERT INTO skills (name) VALUES
('JWT'),
('REST API'),
('GraphQL'),
('GitLab'),
('Kubernetes'),
('Linux'),
('Firebase')
ON DUPLICATE KEY UPDATE name = VALUES(name);
SELECT id, name
FROM skills
WHERE is_active = TRUE
ORDER BY name ASC;