CREATE TABLE freelancer_certificates (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    freelancer_id BIGINT UNSIGNED NOT NULL,

    certificate_name VARCHAR(200) NOT NULL,
    issuing_organization VARCHAR(200) NULL,

    certificate_url VARCHAR(500) NOT NULL,

    issued_at DATE NULL,

    verification_status ENUM(
        'PENDING',
        'VERIFIED',
        'REJECTED'
    ) NOT NULL DEFAULT 'PENDING',

    verified_at DATETIME NULL,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (freelancer_id)
        REFERENCES freelancer_profiles(id)
        ON DELETE CASCADE,

    INDEX idx_certificates_freelancer (
        freelancer_id
    ),

    INDEX idx_certificates_verification (
        verification_status
    )
);