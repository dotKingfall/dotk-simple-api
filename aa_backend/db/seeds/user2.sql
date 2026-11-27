INSERT INTO users (email, password_hash)
VALUES ('user2@example.com', crypt('local-demo-two', gen_salt('bf', 12)))
ON CONFLICT (email) DO NOTHING;

INSERT INTO products (id, name, description, seller, price_cents, discount_price_cents)
VALUES
    -- Apparel & Everyday Carry
    ('prod_19', 'Water-Resistant Commuter Backpack 24L', 'Padded 16-inch laptop sleeve, hidden anti-theft pocket, and luggage pass-through strap.', 'UrbanCarry', 11000, 8800),
    ('prod_20', 'Merino Wool Crewneck T-Shirt', 'Breathable, odor-resistant everyday tee crafted from 100% fine merino wool.', 'NorthThread', 6800, NULL),
    ('prod_21', 'Minimalist RFID Blocking Wallet', 'Slim full-grain leather cardholder holding up to 8 cards and folded bills.', 'UrbanCarry', 3900, 2900),
    ('prod_22', 'Lightweight Packable Rain Jacket', 'Seam-sealed waterproof shell that folds into its own chest pocket.', 'TrailGear', 9800, 7800),
    ('prod_23', 'Polarized Classic Sunglasses', 'UV400 protection acetate frames with scratch-resistant polarized lenses.', 'NorthThread', 5500, NULL),
    ('prod_24', 'Tech Pouch Cable Organizer', 'Weatherproof zippered accessory organizer with elastic loops and mesh pockets.', 'UrbanCarry', 3200, 2500),

    -- Fitness & Books
    ('prod_25', 'Adjustable Dumbbell Pair (5–52.5 lbs)', 'Space-saving dial-adjust dumbbells replacing 15 sets of weights.', 'IronPeak Fitness', 34900, 29900),
    ('prod_26', 'High-Density Natural Rubber Yoga Mat', '5mm non-slip alignment mat with carrying strap.', 'IronPeak Fitness', 6500, NULL),
    ('prod_27', 'Percussion Deep Tissue Massage Gun', 'Quiet brushless motor with 5 speed levels and 6 interchangeable attachment heads.', 'IronPeak Fitness', 10900, 8490),
    ('prod_28', 'Designing Data-Intensive Applications', 'Comprehensive guide to the principles and practicalities of reliable distributed systems.', 'TechPress Books', 4990, 3990),
    ('prod_29', 'The Pragmatic Programmer (20th Anniv.)', 'Classic software engineering practices from career responsibility to architectural flexibility.', 'TechPress Books', 4490, NULL),
    ('prod_30', 'A5 Dotted Hardcover Notebook', '120gsm fountain-pen friendly acid-free paper with lay-flat binding and bookmark ribbons.', 'DeskFlow', 1990, 1590)
ON CONFLICT (id) DO NOTHING;

INSERT INTO user_products (user_id, product_id)
SELECT users.id, products.id
FROM users
CROSS JOIN generate_series(19, 30) AS demo(product_number)
JOIN products ON products.id = 'prod_' || lpad(demo.product_number::text, 2, '0')
WHERE users.email = 'user2@example.com'
ON CONFLICT (user_id, product_id) DO NOTHING;
