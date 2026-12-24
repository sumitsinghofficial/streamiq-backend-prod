CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    full_name VARCHAR(150) NOT NULL,

    email VARCHAR(255) NOT NULL UNIQUE,

    password_hash VARCHAR(255),

    status VARCHAR(30) NOT NULL DEFAULT 'PENDING',

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE plans (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    name VARCHAR(100) NOT NULL UNIQUE,

    monthly_price NUMERIC(10,2) NOT NULL,

    max_stream_slots INTEGER NOT NULL,

    max_storage_gb INTEGER NOT NULL,

    max_resolution VARCHAR(20) NOT NULL,

    is_active BOOLEAN NOT NULL DEFAULT TRUE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE subscriptions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL REFERENCES users(id),

    plan_id UUID NOT NULL REFERENCES plans(id),

    status VARCHAR(30) NOT NULL DEFAULT 'PENDING',

    start_date TIMESTAMPTZ,

    end_date TIMESTAMPTZ,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_subscriptions_user_id
ON subscriptions(user_id);

CREATE INDEX idx_subscriptions_status
ON subscriptions(status);

INSERT INTO plans (
    name,
    monthly_price,
    max_stream_slots,
    max_storage_gb,
    max_resolution
)
VALUES
    ('Starter', 299, 1, 5, '720p'),
    ('Creator', 699, 2, 15, '1080p'),
    ('Professional', 1499, 5, 50, '1080p'),
    ('Agency', 3999, 15, 200, '1080p');