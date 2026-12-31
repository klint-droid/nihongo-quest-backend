-- Support third-party OAuth sign-in (e.g., Google) alongside email/password accounts

ALTER TABLE users
    MODIFY COLUMN password_hash VARCHAR(255) NULL,
    ADD COLUMN auth_provider VARCHAR(32) NOT NULL DEFAULT 'local' AFTER password_hash,
    ADD COLUMN provider_sub VARCHAR(160) NULL AFTER auth_provider,
    ADD UNIQUE INDEX idx_users_provider_sub (auth_provider, provider_sub);
