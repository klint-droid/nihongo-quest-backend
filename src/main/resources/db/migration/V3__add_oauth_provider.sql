-- Support third-party OAuth sign-in (e.g., Google) alongside email/password accounts
-- Split into separate ALTER TABLE statements for full TiDB Cloud & MySQL 8 compatibility.

ALTER TABLE users MODIFY COLUMN password_hash VARCHAR(255) NULL;

ALTER TABLE users ADD COLUMN auth_provider VARCHAR(32) NOT NULL DEFAULT 'local' AFTER password_hash;

ALTER TABLE users ADD COLUMN provider_sub VARCHAR(160) NULL AFTER auth_provider;

ALTER TABLE users ADD UNIQUE INDEX idx_users_provider_sub (auth_provider, provider_sub);
