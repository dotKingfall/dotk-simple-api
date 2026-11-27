CREATE TABLE IF NOT EXISTS products (
    id text PRIMARY KEY,
    name text NOT NULL,
    description text NOT NULL,
    seller text NOT NULL,
    price_cents integer NOT NULL CHECK (price_cents > 0),
    discount_price_cents integer CHECK (
        discount_price_cents > 0 AND discount_price_cents < price_cents
    )
);
