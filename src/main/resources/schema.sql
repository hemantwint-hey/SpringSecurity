CREATE TABLE IF NOT EXISTS users (
    username VARCHAR(50) NOT NULL PRIMARY KEY,
    password VARCHAR(500) NOT NULL,
    enabled BOOLEAN NOT NULL
    );

CREATE TABLE IF NOT EXISTS authorities (
                                           username VARCHAR(50) NOT NULL,
    authority VARCHAR(50) NOT NULL,
    CONSTRAINT fk_authorities_users
    FOREIGN KEY(username) REFERENCES users(username),
    UNIQUE KEY ix_auth_username (username, authority)
    );

INSERT IGNORE INTO users (username, password, enabled) VALUES
('user1', '{noop}password1', true),
('admin', '{noop}adminPass', true);

INSERT IGNORE INTO authorities (username, authority) VALUES
('user1', 'ROLE_USER'),
('admin', 'ROLE_ADMIN');
