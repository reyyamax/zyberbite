-- Run this if you already created the database earlier with the old sample.png images.
-- It points the seed food items at the new lightweight images.
USE zyberbite;

UPDATE food_items SET image_path = 'assets/uploads/pizza.jpg'     WHERE name = 'Margherita Pizza';
UPDATE food_items SET image_path = 'assets/uploads/burger.jpg'    WHERE name = 'Chicken Burger';
UPDATE food_items SET image_path = 'assets/uploads/ricecurry.jpg' WHERE name = 'Chicken Rice & Curry';
UPDATE food_items SET image_path = 'assets/uploads/coffee.jpg'    WHERE name = 'Iced Coffee';
UPDATE food_items SET image_path = 'assets/uploads/cake.jpg'      WHERE name = 'Chocolate Cake';

-- Any item still pointing at the old heavy placeholder -> use the new light one
UPDATE food_items SET image_path = 'assets/uploads/sample.jpg' WHERE image_path = 'assets/uploads/sample.png';
