INSERT INTO users (email, password_hash)
VALUES ('user1@example.com', crypt('local-demo-one', gen_salt('bf', 12)))
ON CONFLICT (email) DO NOTHING;

INSERT INTO products (id, name, description, seller, price_cents, discount_price_cents)
VALUES
    -- Tech & Peripherals
    ('prod_01', 'Mechanical Keyboard 75%', 'Compact hot-swappable mechanical keyboard with tactile brown switches and aluminum frame.', 'KeyCraft Hardware', 12990, 9990),
    ('prod_02', 'Ergonomic Wireless Mouse', 'Lightweight wireless mouse with 26K DPI optical sensor and programmable side buttons.', 'KeyCraft Hardware', 7990, NULL),
    ('prod_03', '27" 1440p IPS Monitor', '165Hz QHD gaming and productivity monitor with 1ms response time and adjustable stand.', 'VisionDisplay', 28900, 24900),
    ('prod_04', 'USB-C 10-in-1 Docking Station', 'Dual HDMI 4K output, 100W PD pass-through charging, Gigabit Ethernet, and SD card reader.', 'PortHub', 6490, 4990),
    ('prod_05', 'Studio Condenser USB Microphone', 'Cardioid pickup pattern with built-in pop filter, gain knob, and zero-latency headphone monitoring.', 'AudioForge', 11500, NULL),
    ('prod_06', 'Active Noise-Cancelling Headphones', 'Over-ear wireless headphones with 40-hour battery life and multipoint Bluetooth 5.3.', 'AudioForge', 19900, 15900),
    ('prod_07', '1TB NVMe PCIe 4.0 SSD', 'High-speed M.2 solid state drive with read speeds up to 7,300 MB/s and integrated heatsink.', 'SiliconStore', 8990, 7490),
    ('prod_08', '4K Webcam with Ring Light', 'Autofocus streaming camera with dual stereo microphones and adjustable color temperature.', 'VisionDisplay', 8500, NULL),
    ('prod_09', 'GaN 100W 4-Port Wall Charger', 'Compact gallium nitride fast charger with three USB-C ports and one USB-A port.', 'PortHub', 4590, 3690),
    ('prod_10', 'Adjustable Aluminum Laptop Stand', 'Foldable ventilated riser compatible with 10 to 17-inch laptops.', 'DeskFlow', 3490, NULL),

    -- Home & Kitchen
    ('prod_11', 'Pour-Over Gooseneck Electric Kettle', 'Precision temperature control kettle with 0.8L stainless steel body and hold timer.', 'BrewCraft', 9500, 7900),
    ('prod_12', 'Conical Burr Coffee Grinder', '40 grind settings for espresso to French press with anti-static grounds container.', 'BrewCraft', 11900, NULL),
    ('prod_13', 'Cast Iron Dutch Oven 6-Quart', 'Enameled heavy-duty Dutch oven suitable for braising, baking, and stovetop searing.', 'HearthKitchen', 13500, 10800),
    ('prod_14', 'Digital Instant-Read Meat Thermometer', 'Waterproof backlit kitchen thermometer with 2-second readout and magnetic back.', 'HearthKitchen', 2490, 1890),
    ('prod_15', 'Bamboo Drawer Organizer Set', 'Expandable 7-compartment cutlery and kitchen utensil tray made from natural bamboo.', 'HomeNest', 3200, NULL),
    ('prod_16', 'HEPA Air Purifier for Large Rooms', 'True H13 HEPA filtration capturing 99.97% of airborne particles with quiet sleep mode.', 'PureAir Living', 16900, 13900),
    ('prod_17', 'Smart Wi-Fi LED Desk Lamp', 'Dimmable task light with stepless color temperature and schedule automation.', 'HomeNest', 4200, NULL),
    ('prod_18', 'Insulated Stainless Steel Tumbler 30oz', 'Double-wall vacuum insulated travel mug with leak-resistant straw lid.', 'TrailGear', 2990, 2290)
ON CONFLICT (id) DO NOTHING;

INSERT INTO user_products (user_id, product_id)
SELECT users.id, products.id
FROM users
CROSS JOIN generate_series(1, 18) AS demo(product_number)
JOIN products ON products.id = 'prod_' || lpad(demo.product_number::text, 2, '0')
WHERE users.email = 'user1@example.com'
ON CONFLICT (user_id, product_id) DO NOTHING;
