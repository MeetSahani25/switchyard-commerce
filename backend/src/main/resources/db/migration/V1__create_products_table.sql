CREATE TABLE products (
    id UUID NOT NULL,
    sku VARCHAR(64) NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    currency VARCHAR(3) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_products
        PRIMARY KEY (id),

    CONSTRAINT uk_products_sku
        UNIQUE (sku),

    CONSTRAINT ck_products_sku_not_blank
        CHECK (BTRIM(sku) <> ''),

    CONSTRAINT ck_products_name_not_blank
        CHECK (BTRIM(name) <> ''),

    CONSTRAINT ck_products_price_non_negative
        CHECK (price >= 0),

    CONSTRAINT ck_products_currency_format
        CHECK (currency ~ '^[A-Z]{3}$')
);