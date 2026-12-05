-- Seed data generated from the labelled food-ingredient and medicine CSV datasets (food_ingredients_and_allergens.csv, medicine_dataset.csv)
-- Demo logins:  admin / admin123  (ADMIN)   sara, ali, maria, john / password123  (USER)
USE aisafety4u;
SET FOREIGN_KEY_CHECKS = 0;

INSERT INTO users (username, email, password_hash, role) VALUES
('admin', 'admin@aisafety4u.com', '$2b$10$.OtMpSfdtA4FTloeqmpD0ea3uO/0Y6h9vhjEuifq8VxMfEfw0h02a', 'ADMIN'),
('sara', 'sara@example.com', '$2b$10$XKuZIZKR5NQX27yljAZhUewYrvRfJwinClP8WBjXYRJNRV0YLREtC', 'USER'),
('ali', 'ali@example.com', '$2b$10$nKKWnvK/Z.RlXnuy.RZfm.QtAmtXv14CvpFOcTQROlxLMSDN7IXR2', 'USER'),
('maria', 'maria@example.com', '$2b$10$9c6ptw4jL5AgkpIlq1KTCu7fTa6EK7tEEzkiJ5KCv4rZCaE2F/5UW', 'USER'),
('john', 'john@example.com', '$2b$10$UDcb7t6GsbsNv0O2th5YwuavPzOmvV4nFsAEj5XxSOVaEAhbNlrha', 'USER');
INSERT INTO health_profiles (user_id, age, gender, weight, height, allergies, medical_conditions, medications, dietary_restrictions, health_goals) VALUES
(1, 35, 'male', 80.0, 180.0, NULL, NULL, NULL, NULL, 'Stay healthy'),
(2, 28, 'female', 60.0, 165.0, 'Peanuts,Dairy', 'Asthma', 'Salbutamol', 'Vegetarian', 'Lose weight'),
(3, 45, 'male', 92.0, 175.0, 'Shellfish', 'Type 2 diabetes,Hypertension', 'Metformin', 'Low sugar', 'Control blood sugar'),
(4, 32, 'female', 55.0, 160.0, 'Wheat,Eggs', 'Celiac disease', NULL, 'Gluten free', 'Better digestion'),
(5, 60, 'male', 85.0, 178.0, 'Fish', 'High cholesterol', 'Atorvastatin', NULL, 'Heart health');
INSERT INTO ingredients (name, category, risk_level, is_allergen, description, side_effects) VALUES
('Alfredo sauce', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Almond milk', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Almonds', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Apples', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Arborio rice', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Artificial flavoring', 'Additive', 'MEDIUM', FALSE, 'Additive commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Avocado', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('BBQ sauce', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Bacon', 'Main ingredient', 'MEDIUM', FALSE, 'Main ingredient commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Baking powder', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Baking soda', 'Leavening', 'LOW', FALSE, 'Leavening commonly found in packaged and prepared foods', NULL),
('Balsamic glaze', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Balsamic vinaigrette', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Balsamic vinegar', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Bananas', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Basil', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Basmati rice', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Beef', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Beef broth', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Bell peppers', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Berries', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Biryani masala', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Black beans', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Blueberries', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Brandy', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Bread', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Bread crumbs', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Breadcrumbs', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Brie cheese', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Brown sugar', 'Sweetener', 'MEDIUM', FALSE, 'Sweetener commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Brussels sprouts', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Buffalo sauce', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Burger bun', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Burrito seasoning', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Butter', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Buttermilk', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Butternut squash', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Cabbage', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Caesar dressing', 'Fat/Oil', 'LOW', FALSE, 'Fat/Oil commonly found in packaged and prepared foods', NULL),
('Caffeine', 'Additive', 'MEDIUM', FALSE, 'Additive commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Capers', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Caramel', 'Sweetener', 'MEDIUM', FALSE, 'Sweetener commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Cardamom', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Cardamom syrup', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Carrots', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Cauliflower', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Celery', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Cheese', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Chicken', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Chicken breast', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Chicken broth', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Chicken wings', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Chickpeas', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Chili powder', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Chocolate', 'Main ingredient', 'MEDIUM', FALSE, 'Main ingredient commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Chocolate chips', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Chole masala', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Chutney', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Cilantro', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Cinnamon', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Citric acid', 'Additive', 'LOW', FALSE, 'Additive commonly found in packaged and prepared foods', NULL),
('Cocoa', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Cocoa butter', 'Sweetener', 'MEDIUM', TRUE, 'Sweetener commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Cocoa powder', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Coconut milk', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Coconut oil', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Cod', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Coffee', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Coffee liqueur', 'Fat/Oil', 'MEDIUM', FALSE, 'Fat/Oil commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Cookies', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Corn starch', 'Grain', 'LOW', FALSE, 'Grain commonly found in packaged and prepared foods', NULL),
('Corn syrup', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Cottage cheese', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Cream', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Cream cheese', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Creamy sauce', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Creamy tomato sauce', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Croutons', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Cucumber', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Cucumbers', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Cultures)', 'Fat/Oil', 'LOW', FALSE, 'Fat/Oil commonly found in packaged and prepared foods', NULL),
('Curry leaves', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Curry paste', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Curry powder', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Curry spices', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Dill', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Dough', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Egg', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Eggplant', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Eggs', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Emulsifiers', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Enchilada sauce', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Fajita seasoning', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Fermented batter', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Feta cheese', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Fish', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Fish (salmon, tuna)', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Fish fillets', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Flour', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Fresh tomatoes', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL);

INSERT INTO ingredients (name, category, risk_level, is_allergen, description, side_effects) VALUES
('Garlic', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Gelatin', 'Thickener', 'LOW', FALSE, 'Thickener commonly found in packaged and prepared foods', NULL),
('Ghee', 'Fat/Oil', 'LOW', FALSE, 'Fat/Oil commonly found in packaged and prepared foods', NULL),
('Ginger', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Goat cheese', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Graham cracker crust', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Graham crackers', 'Main ingredient', 'MEDIUM', FALSE, 'Main ingredient commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Granola', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Greek yogurt', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Grilled chicken', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Ground beef', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Ground meat', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Ham', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Heavy cream', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Herbs', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Honey', 'Sweetener', 'MEDIUM', FALSE, 'Sweetener commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Icing', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Kashmiri red chili', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Kidney beans', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Kulcha bread', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Ladyfingers', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Lamb', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Lamb/Chicken', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Lemon', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Lemon juice', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Lemon pepper seasoning', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Lemon zest', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Lentil dumplings', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Lentils', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Lettuce', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Lime', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Lime juice', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Lobster', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Manchurian sauce', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Mango', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Maple syrup', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Marinara sauce', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Marshmallows', 'Sweetener', 'MEDIUM', FALSE, 'Sweetener commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Masala spices', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Mascarpone cheese', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Mayonnaise', 'Sweetener', 'MEDIUM', FALSE, 'Sweetener commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Meat/vegetables', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Milk', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Milk powder', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Milk solids', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Mint', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Miso paste', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Mixed berries', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Mixed fruits', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Mixed vegetables', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Mozzarella', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Mozzarella cheese', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Mushroom', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Mushrooms', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Mustard', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Mustard seeds', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Mutton', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Noodles', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Nori (seaweed)', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Nutmeg', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Nuts', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Oats', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Oil', 'Fat/Oil', 'MEDIUM', FALSE, 'Fat/Oil commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Olive oil', 'Fat/Oil', 'MEDIUM', FALSE, 'Fat/Oil commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Olives', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Onion', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Onions', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Orange sauce', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Oranges', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Palm oil', 'Fat/Oil', 'MEDIUM', FALSE, 'Fat/Oil commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Pancetta', 'Fat/Oil', 'LOW', FALSE, 'Fat/Oil commonly found in packaged and prepared foods', NULL),
('Paneer', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Paprika', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Parmesan cheese', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Pasta', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Pastry', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Pav bread', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Pav bun', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Peanut butter', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Peanut oil', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Peas', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Pecans', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Pectin', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Pepper', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Pesto sauce', 'Main ingredient', 'MEDIUM', FALSE, 'Main ingredient commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Phyllo dough', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Pineapple', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Pizza dough', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Popcorn', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Poppy seeds', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Pork ribs', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Portobello mushrooms', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Potato', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Potato masala', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Potatoes', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Prawns', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Puff pastry', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Pumpkin', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Pumpkin spice', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Quinoa', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL);

INSERT INTO ingredients (name, category, risk_level, is_allergen, description, side_effects) VALUES
('Raisins', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Raspberries', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Ratatouille vegetables', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Raw fish', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Red onion', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Rice', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Rice vinegar', 'Sweetener', 'LOW', FALSE, 'Sweetener commonly found in packaged and prepared foods', NULL),
('Romaine lettuce', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Rose water', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Saffron syrup', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Salmon', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Salmon fillet', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Salt', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Satay sauce', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Sausage', 'Main ingredient', 'MEDIUM', FALSE, 'Main ingredient commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Seasonings', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Seaweed', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Semolina', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Sesame oil', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Shawarma seasoning', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Shawarma spices', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Shortcake', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Shrimp', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Sour cream', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Soy lecithin', 'Emulsifier', 'MEDIUM', TRUE, 'Emulsifier commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Soy sauce', 'Seasoning', 'MEDIUM', TRUE, 'Seasoning commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Soybeans', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Spiced water', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Spices', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Spinach', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Strawberries', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Sugar', 'Sweetener', 'MEDIUM', FALSE, 'Sweetener commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Sushi rice', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Sweet potatoes', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Syrup', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Taco seasoning', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Tamarind', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Tamarind chutney', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Tandoori spices', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Teriyaki sauce', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Tikka masala', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Tikka masala sauce', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Tofu', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Tomato broth', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Tomato sauce', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Tomatoes', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Tortillas', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Tuna', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Turmeric', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Tzatziki sauce', 'Seasoning', 'MEDIUM', FALSE, 'Seasoning commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Vanilla extract', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Vanilla pudding mix', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Vegetable broth', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Vegetable oil', 'Fat/Oil', 'MEDIUM', FALSE, 'Fat/Oil commonly found in packaged and prepared foods', 'Excess intake linked to weight gain, blood pressure or blood sugar problems'),
('Vegetables', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Vinaigrette', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Vinegar', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Vitamin C', 'Vitamin', 'LOW', FALSE, 'Vitamin commonly found in packaged and prepared foods', NULL),
('Water', 'Fat/Oil', 'LOW', FALSE, 'Fat/Oil commonly found in packaged and prepared foods', NULL),
('Watermelon', 'Main ingredient', 'LOW', FALSE, 'Main ingredient commonly found in packaged and prepared foods', NULL),
('Wheat flour', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Whipped cream', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Xanthan gum', 'Thickener', 'LOW', FALSE, 'Thickener commonly found in packaged and prepared foods', NULL),
('Yeast', 'Leavening', 'LOW', FALSE, 'Leavening commonly found in packaged and prepared foods', NULL),
('Yogurt', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Yogurt (milk', 'Fat/Oil', 'MEDIUM', TRUE, 'Fat/Oil commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Yogurt (milk, cultures)', 'Main ingredient', 'MEDIUM', TRUE, 'Main ingredient commonly found in packaged and prepared foods', 'Allergic reaction (hives, swelling, breathing difficulty) in sensitive people'),
('Zucchini', 'Seasoning', 'LOW', FALSE, 'Seasoning commonly found in packaged and prepared foods', NULL),
('Monosodium glutamate (MSG)', 'Additive', 'HIGH', FALSE, 'Flavour enhancer', 'Headache, flushing, sweating in sensitive people'),
('Aspartame', 'Sweetener', 'HIGH', FALSE, 'Artificial sweetener', 'Headache; must be avoided by people with phenylketonuria'),
('High fructose corn syrup', 'Sweetener', 'HIGH', FALSE, 'Highly processed sweetener', 'Weight gain, insulin resistance, fatty liver'),
('Sodium nitrite', 'Preservative', 'HIGH', FALSE, 'Preservative used in cured meat', 'Linked to increased colorectal cancer risk'),
('Partially hydrogenated oil', 'Fat/Oil', 'HIGH', FALSE, 'Source of trans fat', 'Raises LDL cholesterol, heart disease risk'),
('Tartrazine (E102)', 'Colouring', 'HIGH', FALSE, 'Yellow azo dye', 'Hyperactivity in children, hives, asthma'),
('Sodium benzoate', 'Preservative', 'HIGH', FALSE, 'Preservative', 'May form benzene with vitamin C; hyperactivity'),
('Potassium bromate', 'Additive', 'HIGH', FALSE, 'Flour improver', 'Possible carcinogen, banned in many countries'),
('BHA (E320)', 'Preservative', 'HIGH', FALSE, 'Antioxidant preservative', 'Possible endocrine disruptor'),
('Peanuts', 'Nut', 'HIGH', TRUE, 'Legume, major allergen', 'Can cause severe anaphylaxis in allergic people'),
('Shellfish', 'Seafood', 'HIGH', TRUE, 'Crustaceans and molluscs', 'Severe allergic reactions');
INSERT INTO medicines (name, therapeutic_class, action_class, uses, side_effects, substitutes, habit_forming) VALUES
('Augmentin 625 Duo Tablet', 'ANTI INFECTIVES', NULL, 'Treatment of Bacterial infections', 'Vomiting, Nausea, Diarrhea', 'Penciclav 500 mg/125 mg Tablet, Moxikind-CV 625 Tablet, Moxiforce-CV 625 Tablet, Fightox 625 Tablet, Novamox CV 625mg Tablet', FALSE),
('Azithral 500 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Zithrocare 500mg Tablet, Azax 500 Tablet, Zady 500 Tablet, Cazithro 500mg Tablet, Trulimax 500mg Tablet', FALSE),
('Ascoril Ls Syrup', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Nausea, Vomiting, Diarrhea, Upset stomach, Stomach pain, Allergic reaction, Dizziness, Headache, Rash, Hives, Tremors, Palpitations, Muscle cramp, Increased heart rate', 'Solvin LS Syrup, Ambrodil-LX Syrup, Zerotuss XP Syrup, Capex LS Syrup, Broxum LS Syrup', FALSE),
('Allegra 120Mg Tablet', 'RESPIRATORY', 'H1 Antihistaminics (second Generation)', 'Treatment of Sneezing and runny nose due to allergies, Treatment of Allergic conditions', 'Headache, Drowsiness, Dizziness, Nausea', 'Lcfex Tablet, Etofex 120mg Tablet, Nexofex 120mg Tablet, Fexise 120mg Tablet, Histafree 120 Tablet', FALSE),
('Avil 25 Tablet', 'RESPIRATORY', 'H1 Antihistaminics (First Generation)', 'Treatment of Allergic conditions', 'Sleepiness, Dryness in mouth', 'Eralet 25mg Tablet', FALSE),
('Allegra-M Tablet', 'RESPIRATORY', NULL, 'Treatment of Sneezing and runny nose due to allergies', 'Nausea, Diarrhea, Vomiting, Skin rash, Flu-like symptoms, Headache, Drowsiness, Dizziness', 'Emlukast-FX Tablet, LCFEX-Mont Tablet, Fixar 10mg/120mg Tablet, Histakind-M Tablet, Histafree-M Tablet', FALSE),
('Amoxyclav 625 Tablet', 'ANTI INFECTIVES', NULL, 'Treatment of Bacterial infections', 'Vomiting, Nausea, Diarrhea', 'Penciclav 500 mg/125 mg Tablet, Moxikind-CV 625 Tablet, Moxiforce-CV 625 Tablet, Fightox 625 Tablet, Novamox CV 625mg Tablet', FALSE),
('Azee 500 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Zithrocare 500mg Tablet, Azax 500 Tablet, Zady 500 Tablet, Cazithro 500mg Tablet, Trulimax 500mg Tablet', FALSE),
('Atarax 25Mg Tablet', 'RESPIRATORY', 'H1 Antihistaminics (First Generation)', 'Treatment of Anxiety, Treatment of Skin conditions with inflammation & itching', 'Sedation, Nausea, Vomiting, Upset stomach, Constipation', 'HD Zine 25mg Tablet, Hyzox 25 Tablet, Hizet 25mg Tablet, Hydil 25mg Tablet, Zyzine 25mg Tablet', FALSE),
('Ascoril D Plus Syrup Sugar Free', 'RESPIRATORY', NULL, 'Treatment of Dry cough', 'Nausea, Vomiting, Loss of appetite, Headache', 'Arnikof D Syrup, Cofsolve-D Syrup, Tucin D Syrup, Akof-D Syrup Sugar Free, Krisbro D Syrup', FALSE),
('Aciloc 150 Tablet', 'GASTRO INTESTINAL', 'H2 Receptor Blocker', 'Treatment of Gastroesophageal reflux disease (Acid reflux), Treatment of Peptic ulcer disease', 'Headache, Diarrhea, Gastrointestinal disturbance', 'Zinemac 150 Tablet, Monoloc 150mg Tablet, Ranitas 150mg Tablet, Ranloc 150mg Tablet, Zynol 150mg Tablet', FALSE),
('Alex Syrup', 'RESPIRATORY', NULL, 'Treatment of Dry cough', 'Nausea, Vomiting, Loss of appetite, Headache', 'Alkof Junior Syrup, Respicure-D Syrup, Torex Junior Syrup, Chericof Syrup, Respicure-D Syrup', FALSE),
('Anovate Cream', 'DERMA', NULL, 'Treatment of Piles', 'Application site reactions (burning, irritation, itching and redness)', 'Pilo GO Cream, PileClear Cream, Proctosedyl BD Cream', FALSE),
('Augmentin Duo Oral Suspension', 'ANTI INFECTIVES', NULL, 'Treatment of Resistance Tuberculosis (TB), Treatment of Bacterial infections', 'Nausea, Vomiting, Abdominal pain, Diarrhea, Allergy, Skin rash', 'Goldclav Oral Suspension, Moxiclip Dry Syrup, Tervis DS Oral Suspension, Bestomax Dry Syrup, Amoxyril-CV Dry Syrup', FALSE),
('Ambrodil-S Syrup', 'RESPIRATORY', NULL, 'Treatment of Cough', 'Headache, Palpitations, Upset stomach, Tremors, Muscle cramp, Allergic reaction, Increased heart rate', NULL, FALSE),
('Arkamin Tablet', 'CARDIAC', 'Alpha 2-adrenoceptors agonist (Central sympatholytics)', 'Treatment of Hypertension (high blood pressure)', 'Dizziness, Dryness in mouth, Headache, Nausea, Fatigue, Orthostatic hypotension (sudden lowering of blood pressure on standing), Erectile dysfunction, Enlarged salivary gland', 'Albamine 100mcg Tablet, Arkapres 100 Tablet, Cloud 100mcg Tablet, Closidin 100mcg Tablet, Cata-Dict 0.1 Tablet', FALSE),
('Avomine Tablet', 'GASTRO INTESTINAL', 'H1 Antihistaminics (First Generation)', 'Treatment of Nausea, Treatment of Vomiting, Treatment of Allergic conditions, Treatment of Motion sickness', 'Unusual production of breast milk in women and men', 'Propazine Tablet, Progene 25mg Tablet, Proz 25mg Tablet, Prometh 25mg Tablet, Emin 25mg Tablet', FALSE),
('Asthakind-Dx Syrup Sugar Free', 'RESPIRATORY', NULL, 'Treatment of Dry cough', 'Nausea, Vomiting, Loss of appetite, Headache', 'Wytuss-DMR Syrup Mint Sugar Free, Dcrocof-DX Syrup Sugar Free, Broxino-DX Syrup Sugar Free, Imotus D Syrup, Brikuff-DX Syrup', FALSE),
('Allegra 180Mg Tablet', 'RESPIRATORY', 'H1 Antihistaminics (second Generation)', 'Treatment of Sneezing and runny nose due to allergies, Treatment of Allergic conditions', 'Headache, Drowsiness, Dizziness, Nausea', 'Lcfex 180 Tablet, Fexofen 180mg Tablet, Mavifex 180mg Tablet, Histafree 180 Tablet, Vilofex 180 Tablet', FALSE),
('Albendazole 400Mg Tablet', 'ANTI INFECTIVES', 'Antiprotozoal agents', 'Treatment of Parasitic infections', 'Vomiting, Dizziness, Increased liver enzymes, Nausea, Loss of appetite', 'Olworm 400mg Tablet, Zeebee Tablet, Zybend Tablet, Albekem 400mg Tablet, Sezole 400mg Tablet', FALSE),
('Asthalin Syrup', 'RESPIRATORY', 'Short acting β2-agonists', 'Treatment of Chronic obstructive pulmonary disease (COPD)', 'Tremors, Headache, Palpitations, Increased heart rate, Muscle cramp', 'Brethmol 2mg/5ml Syrup, Salvent 2mg Syrup, Ralbet 2mg Syrup, Asthabon 2mg Syrup, VENTORLIN 2MG/5ML SYRUP', FALSE),
('Alprax 0.25 Tablet', 'NEURO CNS', 'Benzodiazepines', 'Treatment of Anxiety, Treatment of Panic disorder', 'Lightheadedness, Drowsiness', 'Alltop 0.25mg Tablet, Alprasafe 0.25mg Tablet, Nindra 0.25mg Tablet, Alora 0.25mg Tablet, Exal 0.25mg Tablet', TRUE),
('Altraday Capsule Sr', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Flatulence, Indigestion, Diarrhea, Constipation', 'Krd AR 200mg/20mg Capsule SR, Rient-A Capsule SR, Rabispan-AC Capsule SR, Douxrab Ace 200mg/20mg Capsule SR, Rabewan AC 200mg/20mg Capsule SR', FALSE),
('Ativan 2Mg Tablet', 'RESPIRATORY', 'Benzodiazepines', 'Treatment of Short term anxiety, Treatment of Anxiety disorder', 'Fatigue, Balance disorder (loss of balance), Dizziness, Sleepiness', 'Zepnap 2mg Tablet, Lorel 2mg Tablet, Texina 2mg Tablet, Larpose 2mg Tablet, Zelor 2mg Tablet', TRUE),
('Ascoril Ls Junior Syrup', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Nausea, Vomiting, Diarrhea, Upset stomach, Stomach pain, Allergic reaction, Dizziness, Headache, Rash, Hives, Tremors, Palpitations, Muscle cramp, Increased heart rate', 'Bronkolyte Levo PD Syrup, Nakuf LS Syrup, Cleartuss LS Syrup, Chericof-LS Junior Syrup, Ventiphylline LS Junior Syrup', FALSE),
('Asthalin 100Mcg Inhaler', 'RESPIRATORY', 'Short acting β2-agonists', 'Treatment of Chronic obstructive pulmonary disease (COPD)', 'Tachycardia, Tremors, Headache, Palpitations, Increased heart rate, Muscle cramp', 'RHEOLIN 100 MCG INHALER, Ventorlin Inhaler CFC Free, Bronkonat 100mcg Inhaler, Durasal Breathaler 100mcg Inhaler, Asthavent 100mcg Inhaler', FALSE),
('Almox 500 Capsule', 'ANTI INFECTIVES', 'Cell wall active agent -Extended spectrum Penicillin', 'Treatment of Bacterial infections', 'Rash, Vomiting, Allergic reaction, Nausea, Diarrhea', 'Tormoxin 500mg Capsule, Cipmox 500 Capsule, Tidoxyl 500mg Capsule, Actimox 500mg Capsule, SB Mox 500mg Capsule', FALSE),
('Atarax 10Mg Tablet', 'RESPIRATORY', 'H1 Antihistaminics (First Generation)', 'Treatment of Anxiety, Treatment of Skin conditions with inflammation & itching', 'Sedation, Nausea, Vomiting, Upset stomach, Constipation', 'Evall 10mg Tablet, Hydil 10mg Tablet, Stoprax 10mg Tablet, Hynorax 10mg Tablet, Hydrobal 10 Tablet', FALSE),
('Aciloc Rd 20 Tablet', 'GASTRO INTESTINAL', NULL, 'Treatment of Gastroesophageal reflux disease (Acid reflux), Treatment of Peptic ulcer disease', 'Diarrhea, Stomach pain, Dryness in mouth, Headache, Flatulence', 'Zydero 10mg/20mg Tablet, Try DM 10mg/20mg Tablet, Omtro D 10mg/20mg Tablet, Prazowel D 10mg/20mg Tablet, Ospicid D 10mg/20mg Tablet', FALSE),
('Aldactone Tablet', 'CARDIAC', 'Potassium- sparing Diuretics', ' Hypertension (high blood pressure),  Edema,  Low potassium,  Heart failure', 'Nausea, Vomiting, Leg cramps, Dizziness, Drowsiness, Confusion, Breast enlargement in male, Increased creatinine level in blood', 'Aldobloc 25mg Tablet, Spirix 25mg Tablet, Spiromax 25mg Tablet, Spirolact 25mg Tablet, Spironot 25 Tablet', FALSE),
('Allegra Suspension Raspberry & Vanilla', 'RESPIRATORY', 'H1 Antihistaminics (second Generation)', 'Treatment of Sneezing and runny nose due to allergies, Treatment of Allergic conditions', 'Headache, Drowsiness, Dizziness, Nausea', 'Fexovis 30mg Oral Suspension, Fextric Oral Suspension, Fexonix Oral Suspension, Fext Oral Suspension, Xaria Kidz Oral Suspension Mango', FALSE),
('Atarax Syrup', 'RESPIRATORY', 'H1 Antihistaminics (First Generation)', 'Treatment of Anxiety, Treatment of Skin conditions with inflammation & itching', 'Sedation, Nausea, Vomiting, Upset stomach, Constipation', 'Hydil 10mg Syrup, Pru 10mg Syrup, Hedosat 10mg Syrup, Livrox 10mg Syrup, Anzine 10mg Syrup', FALSE),
('Amlokind-At Tablet', 'CARDIAC', NULL, 'Treatment of Hypertension (high blood pressure)', 'Sleepiness, Headache, Ankle swelling, Flushing (sense of warmth in the face, ears, neck and trunk), Slow heart rate, Palpitations, Nausea, Edema (swelling), Constipation, Tiredness, Cold extremities', 'Biopress AM Tablet, Lupidip-A Tablet, Amlip AT Tablet, Amlovas-AT Tablet, Amdepin-AT Tablet', FALSE),
('Axcer  90Mg Tablet', 'BLOOD RELATED', 'P2Y12 inhibitors (ADP receptor)', ' Prevention of heart attack and stroke', 'Bleeding, Breathlessness', 'Tikacad 90 Tablet, Brigrel Tablet, Xygrel 90 Tablet, Ticastro 90 Tablet, Ticavic 90 Tablet', FALSE),
('Ativan 1Mg Tablet', 'RESPIRATORY', 'Benzodiazepines', 'Treatment of Short term anxiety, Treatment of Anxiety disorder', 'Dizziness, Weakness, Sedation, Balance disorder (loss of balance)', 'Lzepam 1mg Tablet, Lopam 1mg Tablet, Zepnap 1mg Tablet, Lorel 1mg Tablet, Larpose 1mg Tablet', TRUE),
('Alkasol Oral Solution', 'UROLOGY', 'Uricosuric agent-gout', 'Treatment of Gout, Treatment of Kidney stone', 'Stomach pain, Tiredness, Diarrhea, Nausea, Vomiting, Frequent urge to urinate', 'Uridol Oral Solution', FALSE),
('Aldigesic P 100Mg/325Mg Tablet', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Vomiting, Stomach pain/epigastric pain, Loss of appetite, Heartburn, Diarrhea', 'Dolostat PC 100 mg/325 mg Tablet, Acimol 100 mg/325 mg Tablet, Topnac P Tablet, Arflur-P Tablet, Ark-AP Tablet', FALSE),
('Alfoo 10Mg Tablet Pr', 'UROLOGY', 'Uroselective adrenergic receptor(α1a) antagonist', 'Treatment of Benign prostatic hyperplasia', 'Upper respiratory tract infection, Dizziness, Headache, Nausea, Abdominal pain, Impotence', 'DavaIndia Alfuzosin 10mg Tablet PR, Alfucal 10mg Tablet PR, Alfugress Tablet PR, Emzosin Tablet PR, Zyalfa Tablet PR', FALSE),
('Alprax 0.5Mg Tablet', 'NEURO CNS', 'Benzodiazepines', 'Treatment of Anxiety, Treatment of Panic disorder', 'Lightheadedness, Drowsiness', 'Alprasafe 0.5mg Tablet, Alparazole 0.5mg Tablet, Alprazol 0.5mg Tablet, Texidep 0.5mg Tablet, Zolipax 0.5mg Tablet', TRUE),
('Arachitol 6L Injection', 'VITAMINS MINERALS NUTRIENTS', 'Vitamins', 'Treatment of Vitamin D deficiency, Treatment of Osteoporosis', 'Injection site reactions (pain, swelling, redness), Weakness, Muscle pain, Metallic taste', 'Sychitol 600000IU Injection, Devita 600000IU Injection, Huch D3 Injection, Dvital 600000IU Injection, Gen-D3 600000IU Injection', FALSE),
('Anafortan 25 Mg/300 Mg Tablet', 'GASTRO INTESTINAL', NULL, 'Treatment of Abdominal pain', 'Dryness in mouth, Constipation, Blurred vision, Increased heart rate', 'Carespas CP 25mg/300mg Tablet, Camyfyl 25mg/300mg Tablet, Cyclobid CP 25mg/300mg Tablet, Camylyn-P Tablet, Cyclobrex CP 25mg/300mg Tablet', FALSE),
('Alex Junior Syrup', 'RESPIRATORY', NULL, 'Treatment of Dry cough', 'Upset stomach, Sleepiness', 'Kuffery-DMR Junior Syrup, Rizet DX Jr Syrup Kiwi, Irinil D Syrup, Dexgen Syrup, Abrotus DX Junior Syrup', FALSE),
('Azithral 200 Liquid', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Azam 200 Oral Suspension, Spazit Suspension, Azimox 200mg Oral Suspension, Uber 200 Oral Suspension, Azee 200mg Dry Syrup', FALSE),
('Ab Phylline Capsule', 'RESPIRATORY', 'Theophylline & its derivatives', ' Chronic obstructive pulmonary disease (COPD)', 'Nausea, Headache, Vomiting, Upset stomach, Restlessness', 'Broncocet ACB Capsule, Broncofil 100mg Capsule, Bronet 100mg Capsule, Axeldox 100 Capsule, Ambrodil-XP Capsule', FALSE),
('Althrocin 500 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Erythromycin Estol 500mg Tablet, Eryster 500mg Tablet, Eltocin 500mg Tablet, Erytho 500mg Tablet, Elucin 500mg Tablet', FALSE),
('Augmentin Dds Suspension', 'ANTI INFECTIVES', NULL, 'Treatment of Resistant Tuberculosis (TB), Treatment of Bacterial infections', 'Nausea, Vomiting, Abdominal pain, Diarrhea, Allergy, Skin rash', 'Bactoclav DS 457 Dry Syrup, Extclav-DS Dry Syrup, Clavio-DS Oral Suspension, Medgud-CV Forte Dry Syrup, Clomaxin-DS Dry Syrup', FALSE),
('Azicip 500 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Zithrocare 500mg Tablet, Azax 500 Tablet, Zady 500 Tablet, Cazithro 500mg Tablet, Trulimax 500mg Tablet', FALSE),
('Aldigesic-Sp Tablet', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Vomiting, Stomach pain, Indigestion, Heartburn, Loss of appetite, Diarrhea', 'Asozen SR Plus 100mg/325mg/10mg Tablet, Accept-SP Tablet, Combifenac SP 100mg/325mg/10mg Tablet, Aceloflam SP Tablet, Parofen-S Tablet', FALSE),
('Amoxycillin 500Mg Capsule', 'ANTI INFECTIVES', 'Cell wall active agent -Extended spectrum Penicillin', 'Treatment of Bacterial infections', 'Rash, Vomiting, Allergic reaction, Nausea, Diarrhea', 'Tormoxin 500mg Capsule, Cipmox 500 Capsule, Tidoxyl 500mg Capsule, Actimox 500mg Capsule, SB Mox 500mg Capsule', FALSE),
('Asthakind Expectorant Sugar Free', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Nausea, Diarrhea, Bloating, Indigestion, Vomiting, Stomach pain, Sweating, Dizziness, Headache, Skin rash, Hives, Tremors, Increased heart rate', 'Eascof  Expectorant, Ventoranz Cough Expectorant, Eledyl SF Expectorant, Ascoril SF Expectorant', FALSE),
('Acemiz Plus Tablet', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Vomiting, Stomach pain/epigastric pain, Loss of appetite, Heartburn, Diarrhea', 'Dolostat PC 100 mg/325 mg Tablet, Acimol 100 mg/325 mg Tablet, Topnac P Tablet, Arflur-P Tablet, Acenext P 100mg/325mg Tablet', FALSE),
('Aceclo Plus Tablet', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Vomiting, Stomach pain/epigastric pain, Loss of appetite, Heartburn, Diarrhea', 'Dolostat PC 100 mg/325 mg Tablet, Acimol 100 mg/325 mg Tablet, Topnac P Tablet, Arflur-P Tablet, Acenext P 100mg/325mg Tablet', FALSE),
('Anobliss Cream', 'PAIN ANALGESICS', NULL, 'Treatment of Anal fissure', 'Anal irritation', 'Nifedip LA  Cream, Anozest Cream, Anomed L Cream, Anorelief Cream, Escot Cream', FALSE),
('Alex Cough Lozenges Lemon Ginger', 'RESPIRATORY', 'Cough suppressants', ' Dry cough', 'Sleepiness, Dizziness, Confusion, Nausea', 'CHERICOF 5MG LOZENGES, Tossex D 5mg Lozenges', FALSE),
('Asthalin Respules', 'RESPIRATORY', 'Short acting β2-agonists', 'Treatment of Chronic obstructive pulmonary disease (COPD)', 'Tachycardia, Tremors, Headache, Palpitations, Increased heart rate, Muscle cramp', 'Derihaler 2.5mg Respules, Asthavent 2.5mg Respules, Axamol 2.5mg Respules 2.5ml, Pneumasal 2.5mg Respules (2.5ml Each)', FALSE),
('Avil Injection', 'RESPIRATORY', 'H1 Antihistaminics (First Generation)', 'Treatment of Allergic conditions', 'Sleepiness, Dryness in mouth', 'Nicophen 22.75mg Injection, Instavil 22.75mg Injection, Eurovil 22.75mg Injection, Kayphen 22.75mg Injection', FALSE),
('Azee 200Mg Dry Syrup', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Azam 200 Oral Suspension, Spazit Suspension, Azimox 200mg Oral Suspension, Uber 200 Oral Suspension, Azmo 200mg Oral Suspension', FALSE),
('Atorva Tablet', 'CARDIAC', 'HMG CoA inhibitors (statins)', ' High cholesterol, Prevention of Heart attack', 'Dyspepsia, Abdominal pain, Indigestion, Diarrhea, Joint pain, Nasopharyngitis (inflammation of the throat and nasal passages), Nausea, Pain in extremities, Urinary tract infection, Abnormal liver function tests', 'Atorast 10mg Tablet, Zivast 10 Tablet, Storvas 10 Tablet, Tonact 10 Tablet, Atorlip 10 Tablet', FALSE),
('Asthakind-Ls Expectorant Cola Sugar Free', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Nausea, Vomiting, Diarrhea, Upset stomach, Stomach pain, Allergic reaction, Dizziness, Headache, Rash, Hives, Tremors, Palpitations, Muscle cramp, Increased heart rate', 'Tarific Expectorant, Nakuf LS+ SF Expectorant Cherry Sugar Free, Piritexyl-LS SF Expectorant, Tuspel LS 1 Expectorant, Macbery LS Expectorant Sugar Free', FALSE),
('Ascoril Ls Drops', 'RESPIRATORY', NULL, 'Acute Sore throat, Treatment of Cough with mucus', 'Vomiting, Diarrhea, Excessive salivation, Fatigue, Headache, Dizziness, Rash, Numbness of extremity, Nausea, Increased heart rate, Stomach discomfort, Palpitations, Tremors, Muscle cramp', 'Usal LS Drops, Levokof Oral Drops, Coffact-S Drop, Nosicold LS Oral Drops, Zerotuss XP Drop', FALSE),
('Azmarda 50Mg Tablet', 'CARDIAC', NULL, 'Treatment of Heart failure', 'Dizziness, Increased potassium level in blood, Fatigue, Hypotension (low blood pressure)', 'Sacutan 50 Tablet, Sacurise 50 Tablet, Arney 50 Tablet, Sacuval 50 Tablet, Sacu-V 50 Tablet', FALSE),
('Amixide-H Tablet', 'NEURO CNS', NULL, 'Treatment of Depression', 'Constipation, Difficulty in urination, Weight gain, Confusion, Orthostatic hypotension (sudden lowering of blood pressure on standing), Tiredness, Blurred vision, Dryness in mouth, Increased heart rate, Uncoordinated body movements, Depression, Memory impairment', 'Trixide-H Tablet, Emotrip 12.5 mg/5 mg Tablet, Aculip H 12.5mg/5mg Tablet, Trixide 12.5 mg/5 mg Tablet, Kimitrip 12.5mg/5mg Tablet', TRUE),
('Ab-Flo-N Tablet', 'RESPIRATORY', NULL, 'Treatment of Chronic obstructive pulmonary disease (COPD)', 'Vomiting, Heartburn, Stomach pain, Upset stomach, Rash, Hives, Itching, Breathing problems, Nasal inflammation, Increased white blood cell count', 'Oxydex Tablet, Pulmotol Tablet, Amucoe Nac Tablet, Aphyren-N Tablet, Asmasafe-N Tablet', FALSE),
('Af Kit Tablet', 'GYNAECOLOGICAL', NULL, 'Treatment of Syndromic treatment of vaginal discharge', 'Taste change, Vomiting, Headache, Dizziness, Stomach pain, Nausea, Indigestion, Diarrhea, Loss of appetite', 'Afo Kit 1000 mg/750 mg/150 mg Tablet, Femiriv 3 Kit Tablet, Vaginobact 1000 mg/750 mg/150 mg Tablet', FALSE),
('Amlokind 5 Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain)', 'Headache, Fatigue, Nausea, Abdominal pain, Sleepiness', 'Amset 5mg Tablet, Amlip 5 Tablet, Avacard 5mg Tablet, Amcard 5 Tablet, Amlong Tablet', FALSE),
('Amlong Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain)', 'Headache, Fatigue, Nausea, Abdominal pain, Sleepiness', 'Amset 5mg Tablet, Amlip 5 Tablet, Avacard 5mg Tablet, Amcard 5 Tablet, Camlodip 5mg Tablet', FALSE),
('Akt 4 Kit', 'ANTI INFECTIVES', NULL, 'Treatment of Tuberculosis (TB)', 'Nausea, Vomiting, Rash, Fever, Dark colored urine, Sweating, Increased sputum production, Salivation, Watery eyes, Peripheral neuropathy (tingling and numbness of feet and hand), Increased liver enzymes, Jaundice, Increased uric acid level in blood, Visual impairment', 'RF 4 Kit, Anticox 4 Kit, 4D Kit, Afb 4 Kit, CAVICIN E KIT', FALSE),
('Ascoril D Junior Cough Syrup', 'RESPIRATORY', NULL, 'Treatment of Dry cough', 'Nausea, Vomiting, Loss of appetite, Headache', 'Alkof Junior Syrup, Respicure-D Syrup, Chericof Syrup, Respicure-D Syrup, Ataqued Syrup', FALSE),
('Amitone 10Mg Tablet', 'NEURO CNS', 'Tricyclic antidepressants', 'Treatment of Depression,  Neuropathic pain, Treatment of Migraine', 'Constipation, Dryness in mouth, Orthostatic hypotension (sudden lowering of blood pressure on standing), Weight gain, Aggressive behavior, Nasal congestion (stuffy nose), Sleepiness, Dizziness, Headache, Decreased libido, Nausea, Fatigue, Confusion, Tremors, Speech disorder, Palpitations, Taste change, Paresthesia (tingling or pricking sensation), Abnormality of voluntary movements, Loss of accommodation, Atrioventricular block, Micturition disorders, Erectile dysfunction, Abnormal ECG, Decreased sodium level in blood', 'Triptop 10mg Tablet, Relidep 10mg Tablet, Tryp 10mg Tablet, Amitril 10mg Tablet, Odep 10mg Tablet', FALSE),
('Aulin 100Mg Tablet', 'PAIN ANALGESICS', 'NSAID''s-Non-Selective COX 1&2 Inhibitors (Others)', ' Pain relief, Treatment of Fever', 'Vomiting, Nausea, Diarrhea', 'Nimprex Tablet, Pyrimide 100mg Tablet, Nicip Tablet, Nimtech 100mg Tablet, Nalgis 100mg Tablet', FALSE),
('Amikacin Sulphate 500Mg Injection', 'OPHTHAL', 'Aminoglycosides', ' Bacterial infections', 'Increased blood urea, Injection site reactions (pain, swelling, redness)', 'Amilab 500mg Injection, Acil 500mg Injection, Emica 500mg Injection, Mika Best 500mg Injection, Ivimicin 500mg Injection', FALSE),
('Ambrodil-Lx Syrup', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Nausea, Vomiting, Diarrhea, Upset stomach, Stomach pain, Allergic reaction, Dizziness, Headache, Rash, Hives, Tremors, Palpitations, Muscle cramp, Increased heart rate', 'Solvin LS Syrup, Zerotuss XP Syrup, Capex LS Syrup, Broxum LS Syrup, Asthalin AX Syrup', FALSE),
('Aquasol A Capsule', 'VITAMINS MINERALS NUTRIENTS', 'Vitamins', 'Treatment of Vitamin A deficiency', 'No common side effects seen', NULL, FALSE),
('Ab Phylline Sr 200 Tablet', 'RESPIRATORY', 'Theophylline & its derivatives', ' Chronic obstructive pulmonary disease (COPD)', 'Nausea, Headache, Vomiting, Upset stomach, Restlessness', 'Venphylin-SR Tablet, Uliphyalline 200 SR Tablet, Asmasafe 200mg Tablet SR, Acethama 200 SR Tablet, Abiways 200 SR Tablet', FALSE),
('Azoran Tablet', 'ANTI NEOPLASTICS', 'Immunosuppressant- Purine analogs', ' Prevention of organ rejection in transplant patients, Treatment of Rheumatoid arthritis', 'Decreased white blood cell count, Increased bleeding tendency, Nausea, Infection, Loss of appetite', 'Transimune 50mg Tablet, Azap 50 Tablet, Zesoris-AZ 50mg Tablet, Autorin 50mg Tablet, Azawan Tablet', FALSE),
('Aztor 10 Tablet', 'CARDIAC', 'HMG CoA inhibitors (statins)', ' High cholesterol, Prevention of Heart attack', 'Dyspepsia, Abdominal pain, Indigestion, Diarrhea, Joint pain, Nasopharyngitis (inflammation of the throat and nasal passages), Nausea, Pain in extremities, Urinary tract infection, Abnormal liver function tests', 'Atorast 10mg Tablet, Zivast 10 Tablet, Storvas 10 Tablet, Tonact 10 Tablet, Atorlip 10 Tablet', FALSE),
('Atorva 40 Tablet', 'CARDIAC', 'HMG CoA inhibitors (statins)', ' High cholesterol, Prevention of Heart attack', 'Dyspepsia, Abdominal pain, Indigestion, Diarrhea, Joint pain, Nasopharyngitis (inflammation of the throat and nasal passages), Nausea, Pain in extremities, Urinary tract infection, Abnormal liver function tests', 'Atorless 40mg Tablet, Atchol 40 Tablet, Lipikind 40 Tablet, Mactor 40 Tablet, Atorsave 40 Tablet', FALSE),
('Azax 500 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Zithrocare 500mg Tablet, Zady 500 Tablet, Cazithro 500mg Tablet, Trulimax 500mg Tablet, Azifast 500 Tablet', FALSE),
('Alex Syrup Sugar Free', 'RESPIRATORY', NULL, 'Treatment of Dry cough', 'Nausea, Vomiting, Loss of appetite, Headache', 'Alkof Junior Syrup, Respicure-D Syrup, Torex Junior Syrup, Chericof Syrup, Respicure-D Syrup', FALSE),
('Anxit 0.5 Tablet', 'NEURO CNS', 'Benzodiazepines', 'Treatment of Anxiety, Treatment of Panic disorder', 'Lightheadedness, Drowsiness', 'Alprasafe 0.5mg Tablet, Alparazole 0.5mg Tablet, Alprazol 0.5mg Tablet, Texidep 0.5mg Tablet, Zolipax 0.5mg Tablet', TRUE),
('Anxit 0.25Mg Tablet', 'NEURO CNS', 'Benzodiazepines', 'Treatment of Anxiety, Treatment of Panic disorder', 'Lightheadedness, Drowsiness', 'Alltop 0.25mg Tablet, Alprasafe 0.25mg Tablet, Nindra 0.25mg Tablet, Alora 0.25mg Tablet, Exal 0.25mg Tablet', TRUE),
('Acitrom 2 Tablet', 'CARDIAC', 'Vitamin K antagonists', 'Treatment and prevention of Blood clots', 'Hemorrhage', 'Nicoz 2mg Tablet, Nistrom 2mg Tablet, Acimalone 2 Tablet, Acethromb 2mg Tablet, Cenorol 2mg Tablet', FALSE),
('Angispan - Tr 2.5Mg Capsule', 'CARDIAC', 'NO Donors', 'Treatment of Angina (heart-related chest pain)', 'Blurred vision, Decreased blood pressure, Dizziness, Headache, Increased heart rate, Lightheadedness, Paresthesia (tingling or pricking sensation)', 'Angiplat 2.5 Capsule TR, Angistat 2.5 Capsule TR, Vasovin - XL 2.5 Capsule', FALSE),
('Azeflo Nasal Spray', 'RESPIRATORY', NULL, 'Treatment of Sneezing and runny nose due to allergies', 'Taste change, Nosebleeds, Headache, Cough, Upper respiratory tract infection, Dryness in mouth, Nasopharyngitis (inflammation of the throat and nasal passages), Sinus inflammation, Stomach discomfort, Fungal infection of oropharynx, Tremors, Palpitations, Voice change', 'Sarnase 50 mcg/140 mcg Nasal Spray, Sernase Nasal Spray, Armist Nasal Spray, Lergiset-AF Nasal Spray, Flotaze Nasal Spray', FALSE),
('Acemiz -Mr Tablet', 'PAIN ANALGESICS', NULL, 'Treatment of Muscular pain', 'Nausea, Vomiting, Heartburn, Stomach pain, Diarrhea, Loss of appetite, Tiredness, Sleepiness', 'Acimol MR 100mg/325mg/250mg Tablet, Kapinac CZ Tablet, Zoceclo MR 100mg/325mg/250mg Tablet, Clanac MR Tablet, Acelyn MR 100mg/325mg/250mg Tablet', FALSE),
('Akurit 4 Tablet', 'ANTI INFECTIVES', NULL, 'Treatment of Tuberculosis (TB)', 'Nausea, Vomiting, Rash, Fever, Dark colored urine, Sweating, Increased sputum production, Salivation, Watery eyes, Peripheral neuropathy (tingling and numbness of feet and hand), Increased liver enzymes, Jaundice, Increased uric acid level in blood, Visual impairment', 'MONITOR 4 TABLET, Trac 4 Tablet, Coxcure 4 Tablet, Mycurit 4 mg Tablet, Vicox 4 Tablet', FALSE),
('Aerocort Inhaler', 'RESPIRATORY', NULL, ' Asthma', 'Hoarseness of voice, Headache, Dizziness, Pharyngitis, Vomiting, Bronchitis (inflammation of the airways), Dryness in mouth, Cough, Application site irritation, Nausea, Gastrointestinal motility disorder, Thrush, Throat irritation', NULL, FALSE),
('Adaferin Gel', 'DERMA', 'Retinoids- Third generation', ' Acne', 'Erythema (skin redness), Dry skin, Skin peeling, Skin burn, Itching', 'Alene Gel, Adaple 0.1% Gel, Acfree Gel, Vandep 0.1% Gel, Admark Gel', FALSE),
('Acivir 400 Dt Tablet', 'ANTI INFECTIVES', 'Antiviral (Non-HIV) drugs', ' Herpes Simplex Virus Infections,  Chickenpox,  Herpes labialis,  Shingles,  Genital herpes infection', 'Headache, Dizziness, Vomiting, Nausea, Fatigue, Fever, Stomach pain, Diarrhea, Skin rash, Photophobia', 'Acivex 400mg Tablet DT, Zoylex 400mg Tablet DT, Acloriv 400mg Tablet DT, Docvir 400mg Tablet DT, Zoster 400mg Tablet DT', FALSE),
('Aptimust Syrup', 'VITAMINS MINERALS NUTRIENTS', NULL, ' Appetite stimulant', 'Constipation, Dryness in mouth, Drowsiness, Sleepiness, Blurred vision', 'Actizer Syrup, Pepcip Syrup, Cycoline Syrup, Yopon  Syrup, Oditril Syrup', FALSE),
('Augmentin 1000 Duo Tablet', 'ANTI INFECTIVES', NULL, 'Treatment of Bacterial infections', 'Vomiting, Nausea, Diarrhea', 'Moxikind-CV 1gm Tablet, Acuclav 1000mg Tablet, Mega-CV Duo 875mg/125mg Tablet, Bactoclav 875 mg/125 mg Tablet, Lmx Forte 875mg/125mg Tablet', FALSE),
('Ambrodil Syrup', 'RESPIRATORY', 'Mucolytics', 'Treatment of Respiratory tract disorders associated with viscid mucus', 'Vomiting, Nausea, Upset stomach', 'Ambril Syrup, Respolite Syrup, Ambrolene Syrup, Revibrox Plus 30mg/5ml Syrup, Cofnil AM 30mg Syrup', FALSE),
('Acogut Tablet', 'GASTRO INTESTINAL', 'Anticholinesterase-Prokinetic agent ', 'Treatment of Functional dyspepsia', 'Headache, Diarrhea', 'Actapro Tablet, Dycotiam Tablet, Tocamide Tablet, Actapro Tablet, Acotrust  Tablet', FALSE),
('Atarax Drops', 'RESPIRATORY', 'H1 Antihistaminics (First Generation)', 'Treatment of Anxiety, Treatment of Skin conditions with inflammation & itching', 'Sedation, Nausea, Vomiting, Upset stomach, Constipation', NULL, FALSE),
('Amlip 5 Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain)', 'Headache, Fatigue, Nausea, Abdominal pain, Sleepiness', 'Amset 5mg Tablet, Avacard 5mg Tablet, Amcard 5 Tablet, Amlong Tablet, Camlodip 5mg Tablet', FALSE),
('Antid 300Mcg/Ml Injection', 'VACCINES', 'Immunoglobulin', 'Prevention of Infections', 'Fever, Headache, Injection site tenderness, Injection site pain, Feeling of discomfort', NULL, FALSE),
('Alerid Syrup', 'RESPIRATORY', 'H1 Antihistaminics (second Generation)', 'Treatment of Allergic conditions', 'Nausea, Headache, Muscle pain, Edema (swelling), Sleepiness, Dizziness', 'Cetrilix 5mg Syrup, Cetmac 5mg/5ml Syrup, Ralcet 5mg/5ml Syrup, Mast 1 Syrup, Ezin Syrup', FALSE),
('Aldactone 50 Tablet', 'CARDIAC', 'Potassium- sparing Diuretics', ' Hypertension (high blood pressure),  Edema,  Low potassium,  Heart failure', 'Nausea, Vomiting, Leg cramps, Dizziness, Drowsiness, Confusion, Breast enlargement in male, Increased creatinine level in blood', 'Spilactone 50mg Tablet, Spirix 50 Tablet, Spirolact 50mg Tablet, Edeflow 50 Tablet, Aldotone 50mg Tablet', FALSE),
('Ampoxin 500 Capsule', 'ANTI INFECTIVES', NULL, 'Treatment of Bacterial infections', 'Allergic reaction, Rash, Stomach pain, Nausea, Diarrhea', 'Baciclox Plus Capsule, Cilclox 250mg/250mg Capsule, Dynacil Plus 250mg/250mg Capsule, Mivon 250mg/250mg Capsule, AROCLOX 250MG/250MG CAPSULE', FALSE),
('Azee 250 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Azicip 250 Tablet, Azikem 250mg Tablet, Fitzee 250 Tablet, Azi Q 250mg Tablet, Azax 250 Tablet', FALSE);

INSERT INTO medicines (name, therapeutic_class, action_class, uses, side_effects, substitutes, habit_forming) VALUES
('Alerid Tablet', 'RESPIRATORY', 'H1 Antihistaminics (second Generation)', 'Treatment of Allergic conditions', 'Sleepiness, Dizziness', 'Cetral O 10mg Tablet, Dio 1 10mg Tablet, Leecet Tablet, CTZ Tablet, Cetcip Tablet', FALSE),
('Augmentin 375 Tablet', 'ANTI INFECTIVES', NULL, 'Treatment of Bacterial infections', 'Vomiting, Nausea, Diarrhea', 'Moxiforce-CV 375 Tablet, Moxikind-CV 375 Tablet, Flemiclav 375 Tablet, Erox CV 250mg/125mg Tablet, Mega-CV 375 Tablet', FALSE),
('Acenac-P  Tablet', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Vomiting, Stomach pain/epigastric pain, Loss of appetite, Heartburn, Diarrhea', 'Dolostat PC 100 mg/325 mg Tablet, Acimol 100 mg/325 mg Tablet, Topnac P Tablet, Arflur-P Tablet, Ark-AP Tablet', FALSE),
('Acivir Cream', 'DERMA', 'Antiviral (Non-HIV) drugs', ' Herpes labialis', 'Application site reactions (burning, irritation, itching and redness)', 'Setuvir Cream, Herpesafe Cream, Zoster Cream, Zovistar Cream, Aciherpin Cream', FALSE),
('Ab-Flo Capsule', 'RESPIRATORY', 'Theophylline & its derivatives', ' Chronic obstructive pulmonary disease (COPD)', 'Nausea, Headache, Vomiting, Upset stomach, Restlessness', 'Broncocet ACB Capsule, Broncofil 100mg Capsule, Bronet 100mg Capsule, Axeldox 100 Capsule, Ambrodil-XP Capsule', FALSE),
('Ab Phylline N Tablet', 'RESPIRATORY', NULL, 'Treatment of Chronic obstructive pulmonary disease (COPD)', 'Vomiting, Heartburn, Stomach pain, Upset stomach, Rash, Hives, Itching, Breathing problems, Nasal inflammation, Increased white blood cell count', 'Oxydex Tablet, Pulmotol Tablet, Amucoe Nac Tablet, Aphyren-N Tablet, Asmasafe-N Tablet', FALSE),
('Amifru 40 Tablet', 'CARDIAC', NULL, 'Treatment of Edema', 'Nausea, Vomiting, Diarrhea, Weakness, Headache, Dehydration, Muscle cramp, Decreased sodium level in blood, Decreased magnesium level in blood, Decreased calcium level in blood, Increased blood uric acid', 'Frumide 40 mg/5 mg Tablet, Frumil Tablet, LASIRIDE 40MG/5MG TABLET, FRUMIDE 40MG/5MG TABLET, Exna K 40 mg/5 mg Tablet', FALSE),
('Avamys Nasal Spray', 'RESPIRATORY', 'Glucocorticoids', 'Treatment of Sneezing and runny nose due to allergies', 'Nasal inflammation, Headache, Nosebleeds, Nasal ulceration, Breathlessness', NULL, FALSE),
('Alkasol Oral Solution Sugar Free', 'UROLOGY', 'Uricosuric agent-gout', 'Treatment of Gout, Treatment of Kidney stone', 'Stomach pain, Tiredness, Diarrhea, Nausea, Vomiting, Frequent urge to urinate', 'Uridol Oral Solution', FALSE),
('Aciloc 300 Tablet', 'GASTRO INTESTINAL', 'H2 Receptor Blocker', 'Treatment of Gastroesophageal reflux disease (Acid reflux), Treatment of Peptic ulcer disease', 'Headache, Diarrhea, Gastrointestinal disturbance', 'Gertac 300mg Tablet, Rancer 300mg Tablet, Zantid 300mg Tablet, Zynol 300mg Tablet, Rdin 300mg Tablet', FALSE),
('Aziderm 20% Cream', 'DERMA', 'Antimicrobials- Acne', 'Treatment of Acne', 'Application site reactions (burning, irritation, itching and redness)', 'Azecne Cream, Azac 20% Cream, Exazel 20% Cream, Dermac 20% Cream, Azecare 20 Cream', FALSE),
('Ace Proxyvon Tablet', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Vomiting, Stomach pain/epigastric pain, Loss of appetite, Heartburn, Diarrhea', 'Dolostat PC 100 mg/325 mg Tablet, Acimol 100 mg/325 mg Tablet, Topnac P Tablet, Arflur-P Tablet, Ark-AP Tablet', FALSE),
('Avil Injection', 'RESPIRATORY', 'H1 Antihistaminics (First Generation)', 'Treatment of Allergic conditions', 'Sleepiness, Dryness in mouth', 'Nicophen 22.75mg Injection, Instavil 22.75mg Injection, Eurovil 22.75mg Injection, Kayphen 22.75mg Injection', FALSE),
('Ano Metrogyl Cream', 'CARDIAC', NULL, 'Treatment of Anal fissure', 'Burning sensation, Tingling, Rash', 'Sucross Ano Cream, Elfate-LM Rectal Cream, Anosum Cream, Pileclear S Cream, Surect Cream', FALSE),
('Admenta 5 Tablet', 'NEURO CNS', 'NMDA inhibitors- Alzheimer''s disease', ' Alzheimer''s disease', 'Dizziness, Headache, Confusion, Sleepiness, Diarrhea, Abnormal liver function tests, Balance disorder (loss of balance), Breathlessness, Pulmonary hypertension (high blood pressure), Hypersensitivity', 'DavaIndia Memantine 5mg Tablet, Almantin 5mg Tablet, Mentra 5mg Tablet, Mentadem 5mg Tablet, Memantal 5mg Tablet', FALSE),
('Aceclo-Mr Tablet', 'PAIN ANALGESICS', NULL, 'Treatment of Muscular pain', 'Nausea, Vomiting, Heartburn, Stomach pain, Diarrhea, Loss of appetite, Tiredness, Sleepiness', 'Vetory MX Tablet, Dolostat MR 100 mg/325 mg/500 mg Tablet, Arflur-MR Tablet, Nacease MR 100mg/325mg/500mg Tablet, Clorace-MR Tablet', FALSE),
('Alerid-D Tablet', 'RESPIRATORY', NULL, 'Treatment of Sneezing and runny nose due to allergies', 'Dryness in mouth, Headache, Vomiting, Sleepiness, Fatigue, Constipation, Diarrhea', 'Cezor Plus 5mg/10mg Tablet, Zyncet-D Tablet', FALSE),
('Acemiz-S Tablet', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Vomiting, Stomach pain, Indigestion, Heartburn, Loss of appetite, Diarrhea', 'Vetory SP Tablet, Ibugesic ASP Tablet, Dolokind AA Tablet, Anaflam Xps  Tablet, Buta Proxyvon SP Tablet', FALSE),
('Allercet-Dc Tablet', 'RESPIRATORY', NULL, 'Treatment of Sneezing and runny nose due to allergies', 'Dryness in mouth, Headache, Vomiting, Sleepiness, Fatigue, Constipation, Diarrhea', 'Rycez D 10mg/10mg Tablet, Lemoson 10 mg/10 mg Tablet, Rhinocet D Tablet, Lwin DC 10mg/10mg Tablet, Hicet-DC Tablet', FALSE),
('Aztolet  10 Tablet', 'CARDIAC', NULL, ' Heart attack prevention and high cholesterol', 'Stomach pain, Diarrhea, Indigestion, Constipation, Headache, Dizziness, Muscle pain, Weakness, Increased glucose level in blood, Increased liver enzymes', 'Lipiloss CV 10mg/75mg Tablet, Dualclop 10mg/75mg Tablet, Gamator C 10mg/75mg Tablet, Atetor C 10mg/75mg Tablet, Nasclo AT 10mg/75mg Tablet', FALSE),
('Augmentin 1.2Gm Injection', 'ANTI INFECTIVES', NULL, 'Treatment of Bacterial infections', 'Vomiting, Nausea, Diarrhea', 'Amoluck Injection, Aoxy-CV 1.2gm Injection, Blumox-CA 1.2gm Injection, Moxfit CV 1000mg/200mg Powder for Injection, Relin 1000mg/200mg Injection', FALSE),
('Ambrodil-Plus Rf Syrup', 'RESPIRATORY', NULL, ' Common cold', 'Nausea, Stomach discomfort, Sleepiness, Insomnia (difficulty in sleeping), Headache, Dizziness, Nervousness, Restlessness, Allergic reaction', NULL, FALSE),
('Amlopres-At Tablet', 'CARDIAC', NULL, 'Treatment of Hypertension (high blood pressure)', 'Sleepiness, Headache, Ankle swelling, Flushing (sense of warmth in the face, ears, neck and trunk), Slow heart rate, Palpitations, Nausea, Edema (swelling), Constipation, Tiredness, Cold extremities', 'Biopress AM Tablet, Lupidip-A Tablet, Amlip AT Tablet, Amlovas-AT Tablet, Amdepin-AT Tablet', FALSE),
('Ajaduo 25Mg/5Mg Tablet', 'ANTI DIABETIC', NULL, 'Treatment of Type 2 diabetes mellitus', 'Hypoglycemia (low blood glucose level), Cough, Nasopharyngitis (inflammation of the throat and nasal passages), Urinary tract infection, Nausea, Vomiting, Constipation, Genital fungal infection', 'Glyxambi 25mg/5mg Tablet, Tiptengio 25mg/5mg Tablet, Xilingio 25mg/5mg Tablet', FALSE),
('Avanair 100 Tablet', 'SEX STIMULANTS REJUVENATORS', NULL, ' Erectile dysfunction', 'Headache, Flushing (sense of warmth in the face, ears, neck and trunk), Nasal congestion (stuffy nose), Nasopharyngitis (inflammation of the throat and nasal passages), Back pain', 'Avanext 100mg Tablet', FALSE),
('Acton-Or Tablet Sr', 'PAIN ANALGESICS', NULL, ' Pain relief,  Fever', 'No common side effects seen', 'Xtpara Tablet SR, Parvon 1000 SR Tablet, Instaflex P Tablet SR, Para 1000-SR Tablet, PA 12 Tablet SR', FALSE),
('Aquazide 12.5 Tablet', 'CARDIAC', 'Low-ceiling Diuretics (Inhibitors of Na+Cl symport)', 'Treatment of Hypertension (high blood pressure), Treatment of Edema', 'Headache, Nausea, Altered blood lipid level, Weakness, Dizziness', 'DavaIndia Hydrochlorothiazide 12.5mg Tablet, Xenia 12.5mg Tablet, Thiazide 12.5mg Tablet, Bpzide 12.5mg Tablet, Dizide 12.5mg Tablet', FALSE),
('Alaspan Am Tablet', 'RESPIRATORY', NULL, ' Cough', 'Upset stomach, Headache, Sleepiness, Allergic reaction', 'Loridin AM Tablet, Alastin AM Tablet, CLARIDIN AM TABLET, Lorpd AM 60mg/5mg Tablet, Lorich-AM Tablet', FALSE),
('Althrocin 250 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Agrocin 250mg Tablet, Eryster 250mg Tablet, Erythrokem 250mg Tablet, Erythrotone 250mg Tablet, E Mycin 250mg Tablet', FALSE),
('Azikem 500Mg Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Zithrocare 500mg Tablet, Azax 500 Tablet, Zady 500 Tablet, Trulimax 500mg Tablet, Azifast 500 Tablet', FALSE),
('Aldosmin 500Mg Tablet', 'CARDIAC', NULL, ' Varicose veins', 'Diarrhea, Dizziness, Hives, Itching, Nausea, Erythema (skin redness), Stomach pain', 'Venostor 500 Tablet, Daflon 500 MG Tablet, Veinmax Tablet', FALSE),
('Amlovas 5 Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain)', 'Headache, Fatigue, Nausea, Abdominal pain, Sleepiness', 'Amset 5mg Tablet, Amlip 5 Tablet, Avacard 5mg Tablet, Amcard 5 Tablet, Amlong Tablet', FALSE),
('Acitrom 1 Tablet', 'CARDIAC', 'Vitamin K antagonists', 'Treatment and prevention of Blood clots', 'Hemorrhage', 'Nistrom 1mg Tablet, Nicoz 1mg Tablet, Acimalone 1 Tablet, Acethromb 1mg Tablet, Cenorol 1mg Tablet', FALSE),
('Af 150 Tablet Dt', 'ANTI INFECTIVES', 'Fungal ergosterol synthesis inhibitor', 'Treatment of Fungal infections', 'Headache, Nausea, Stomach pain', 'Flika 150mg Tablet DT, Flutican 150mg Tablet DT, Fluco 150mg Tablet DT, Cone 150mg Tablet DT', FALSE),
('Ascoril Sf Expectorant', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Nausea, Diarrhea, Bloating, Indigestion, Vomiting, Stomach pain, Sweating, Dizziness, Headache, Skin rash, Hives, Tremors, Increased heart rate', 'Eascof  Expectorant, Ventoranz Cough Expectorant, Eledyl SF Expectorant, Asthakind Expectorant Sugar Free, Asthakind Expectorant Sugar Free', FALSE),
('Amaryl M  1Mg Tablet Pr', 'ANTI DIABETIC', NULL, 'Treatment of Type 2 diabetes mellitus', 'Hypoglycemia (low blood glucose level), Headache, Nausea, Diarrhea, Flatulence', 'Glyzee M1 PR Tablet, Glimestar-M 1 Tablet PR, Metride 1 Tablet PR, Diapride M1 Tablet PR, Glycomet-GP 1 Tablet PR', FALSE),
('Azithral Xl 200 Liquid', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Zythro 200mg Oral Suspension, Azimox 200mg Oral Suspension, Azimcin 200mg Oral Suspension, Uber 200 Oral Suspension, Aziitech 200mg Oral Suspension', FALSE),
('Af 400 Tablet', 'ANTI INFECTIVES', 'Fungal ergosterol synthesis inhibitor', 'Treatment of Fungal infections', 'Headache, Nausea, Stomach pain', 'Q Can 400mg Tablet, Force 400 Tablet, Fole 400mg Tablet, Fazol 400mg Tablet, Flucus 400mg Tablet', FALSE),
('Amantrel Tablet', 'ANTI INFECTIVES', 'Dopamine facilitator', ' Parkinson''s disease', 'Nausea, Dryness in mouth, Constipation, Dizziness, Blurred vision, Insomnia (difficulty in sleeping), Hallucination, Peripheral edema, Balance disorder (loss of balance), Orthostatic hypotension (sudden lowering of blood pressure on standing)', 'Comantrel-T Tablet, Manotrel 100mg Tablet, Amantex Tablet, Parkitidin Tablet', FALSE),
('Atorva 20 Tablet', 'CARDIAC', 'HMG CoA inhibitors (statins)', ' High cholesterol, Prevention of Heart attack', 'Dyspepsia, Abdominal pain, Indigestion, Diarrhea, Joint pain, Nasopharyngitis (inflammation of the throat and nasal passages), Nausea, Pain in extremities, Urinary tract infection, Abnormal liver function tests', 'Atchol 20 Tablet, Lipikind 20 Tablet, Atorace 20 Tablet, Zivast 20 Tablet, Lipvas 20 Tablet', FALSE),
('Acenac-Mr Tablet', 'PAIN ANALGESICS', NULL, 'Treatment of Muscular pain', 'Nausea, Vomiting, Heartburn, Stomach pain, Diarrhea, Loss of appetite, Dryness in mouth', 'Thioford AP Tablet, Bakwel-AP Tablet, Fense TH Tablet, Anaflam TH  4  Tablet, Thio-Seradic Tablet', FALSE),
('Ambrolite-S Expectorant', 'RESPIRATORY', NULL, ' Cough', 'Nausea, Diarrhea, Vomiting, Dizziness, Headache, Rash, Tremors, Increased heart rate, Upper abdominal pain, Urticaria, Itching, Sweating, Changes in serum aminotransferase levels, Bloating, Indigestion', 'Kouf-X Expectorant Mixed Fruit Sugar Free', FALSE),
('Asthalin 4 Tablet', 'RESPIRATORY', 'Short acting β2-agonists', 'Treatment of Chronic obstructive pulmonary disease (COPD)', 'Tremors, Headache, Palpitations, Increased heart rate, Muscle cramp', 'Salmaplon 4mg Tablet, Salbetol 4mg Tablet, Sal 4mg Tablet, Salcen 4mg Tablet, Avihist 4mg Tablet', FALSE),
('Abiways Tablet', 'RESPIRATORY', NULL, 'Treatment of Chronic obstructive pulmonary disease (COPD)', 'Vomiting, Heartburn, Stomach pain, Upset stomach, Rash, Hives, Itching, Breathing problems, Nasal inflammation, Increased white blood cell count', 'Oxydex Tablet, Amucoe Nac Tablet, Aphyren-N Tablet, Asmasafe-N Tablet, Effenac AB Tablet', FALSE),
('Amaryl M  2Mg Tablet Pr', 'ANTI DIABETIC', NULL, 'Treatment of Type 2 diabetes mellitus', 'Hypoglycemia (low blood glucose level), Headache, Nausea, Diarrhea, Flatulence', 'Glimiprex MF 2/500 Tablet PR, Glimestar-M 2 Tablet PR, Metride 2 Tablet PR, Geminor M 2 Tablet PR, Exermet GM 502 Tablet PR', FALSE),
('Azoran Tablet', 'ANTI NEOPLASTICS', 'Immunosuppressant- Purine analogs', ' Prevention of organ rejection in transplant patients, Treatment of Rheumatoid arthritis', 'Decreased white blood cell count, Increased bleeding tendency, Nausea, Infection, Loss of appetite', 'Transimune 50mg Tablet, Azap 50 Tablet, Zesoris-AZ 50mg Tablet, Autorin 50mg Tablet, Azawan Tablet', FALSE),
('Ampilox Capsule', 'ANTI INFECTIVES', NULL, 'Treatment of Bacterial infections', 'Rash, Vomiting, Allergic reaction, Stomach pain, Nausea, Diarrhea', 'Ampoxid 250 mg/250 mg Capsule, Versatillin DC 250 mg/250 mg Capsule, Baxin D 250 mg/250 mg Capsule, Rampiclix 250mg/250mg Capsule, Broadiclox Novo 500 mg Capsule', FALSE),
('Adrenaline Tartrate Injection', 'CARDIAC', 'Sympathomimetics agonist', ' Severe allergic reactions,  Cardiac arrest', 'Headache, Palpitations, Tremors', 'Enatrate Injection, Adrelin Injection', FALSE),
('Acogut 300 Er Tablet', 'GASTRO INTESTINAL', 'Anticholinesterase-Prokinetic agent ', 'Treatment of Functional dyspepsia', 'Headache, Diarrhea', 'Acotop 300mg Tablet ER, Dycotiam SR 300mg Tablet, Orgamide 300mg Tablet ER, Actapro OD Tablet, Acotrust  OD 300mg Tablet ER', FALSE),
('Acuvin Tablet', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Vomiting, Constipation, Weakness, Dizziness, Dryness in mouth, Sleepiness', 'Tolydol Tablet, PT 325mg/37.5mg Tablet, Calpol T  Tablet, Dolonat Tablet, Ultramol 325 mg/37.5 mg Tablet', TRUE),
('Ab-Flo Sr Tablet', 'RESPIRATORY', 'Theophylline & its derivatives', ' Chronic obstructive pulmonary disease (COPD)', 'Nausea, Headache, Vomiting, Upset stomach, Restlessness', 'Venphylin-SR Tablet, Uliphyalline 200 SR Tablet, Asmasafe 200mg Tablet SR, Acethama 200 SR Tablet, Abiways 200 SR Tablet', FALSE),
('Air-M Tablet', 'RESPIRATORY', NULL, 'Treatment of Sneezing and runny nose due to allergies', 'Nausea, Diarrhea, Vomiting, Skin rash, Flu-like symptoms, Headache, Drowsiness, Dizziness', 'Emlukast-FX Tablet, LCFEX-Mont Tablet, Fixar 10mg/120mg Tablet, Histakind-M Tablet, Histafree-M Tablet', FALSE),
('Atorlip-F Tablet', 'CARDIAC', NULL, 'Treatment of High cholesterol, Prevention of Heart attack', 'Nausea, Stomach pain, Constipation, Flatulence, Headache, Muscle pain, Increased liver enzymes, Increased glucose level in blood', 'Atortrue F 10mg/145mg Tablet, Bettor Plus Tablet, Medistatin F 10mg/145mg Tablet, Fenovast 10mg/145mg Tablet, Atoor F 10mg/145mg Tablet', FALSE),
('Advent Forte 457Mg Syrup Tangy Orange', 'ANTI INFECTIVES', NULL, 'Treatment of Resistant Tuberculosis (TB), Treatment of Bacterial infections', 'Nausea, Vomiting, Abdominal pain, Diarrhea, Allergy, Skin rash', 'Cynoclav DS Syrup, Amoxyclav DS Syrup, Satclav DS Syrup, Amoclave  DS  Syrup, Semox CV Forte Syrup', FALSE),
('Amlodac 5 Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain)', 'Headache, Fatigue, Nausea, Abdominal pain, Sleepiness', 'Amset 5mg Tablet, Amlip 5 Tablet, Avacard 5mg Tablet, Amcard 5 Tablet, Amlong Tablet', FALSE),
('Aztor 40 Tablet', 'CARDIAC', 'HMG CoA inhibitors (statins)', ' High cholesterol, Prevention of Heart attack', 'Dyspepsia, Abdominal pain, Indigestion, Diarrhea, Joint pain, Nasopharyngitis (inflammation of the throat and nasal passages), Nausea, Pain in extremities, Urinary tract infection, Abnormal liver function tests', 'Atorless 40mg Tablet, Atchol 40 Tablet, Lipikind 40 Tablet, Atorsave 40 Tablet, Atorfit 40 Tablet', FALSE),
('Ascoril Plus Expectorant', 'RESPIRATORY', NULL, 'Treatment of Cough', 'Nausea, Indigestion, Bloating, Vomiting, Diarrhea, Stomach pain, Dizziness, Headache, Sweating, Skin rash, Hives, Tremors, Increased heart rate, Palpitations', 'Megaril Expectorant, Pulmo Rest S Expectorant, Respidac TBG Expectorant, Pedicute-A Expectorant, Sudin-EX Expectorant', FALSE),
('Alupent 10Mg Tablet', 'RESPIRATORY', 'Short acting β2-agonists', 'Treatment and prevention of Chronic obstructive pulmonary disease (COPD)', 'Tremors, Headache, Restlessness, Insomnia (difficulty in sleeping), Palpitations', 'Orcibest Tablet', FALSE),
('Amlip At Tablet', 'CARDIAC', NULL, 'Treatment of Hypertension (high blood pressure)', 'Sleepiness, Headache, Ankle swelling, Flushing (sense of warmth in the face, ears, neck and trunk), Slow heart rate, Palpitations, Nausea, Edema (swelling), Constipation, Tiredness, Cold extremities', 'Biopress AM Tablet, Lupidip-A Tablet, Amlovas-AT Tablet, Amdepin-AT Tablet, Check AT Tablet', FALSE),
('Asthakind-P Drops', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Excessive salivation, Fatigue, Paresthesia (tingling or pricking sensation), Stomach discomfort, Arrhythmia (irregular heartbeats), Nausea, Vomiting, Diarrhea, Dizziness, Headache, Rash, Tremors, Increased heart rate, Indigestion, Bloating, Upper abdominal pain, Urticaria, Itching, Sweating, Changes in serum aminotransferase levels', 'Afrodyl Oral Drops, Meddryl Oral Drops, Vizcof-AX Oral Drops, Amrox GT Oral Drops, Posthma-X Oral Drops', FALSE),
('Allegra Nasal Spray', 'RESPIRATORY', 'Glucocorticoids', 'Treatment of Sneezing and runny nose due to allergies', 'Nasal inflammation, Headache, Nosebleeds, Nasal ulceration, Breathlessness', 'Isomet-F Nasal Spray, Sinospray-FT Nasal Spray, Spiroflut Nasal Spray, Spiroflut Nasal Spray, Ryno Nasal Spray', FALSE),
('Addnok 0.2Mg Tablet', 'NEURO CNS', 'Opioids- Partial agonist', ' Opioid (Morphine) dependence', 'Weakness, Drug withdrawal syndrome, Anxiety, Nervousness, Dizziness, Headache, Diarrhea, Nausea, Vomiting, Sleepiness, Abdominal pain', 'Tidigesic 0.2mg Tablet, Buprocare 0.2mg Tablet', TRUE),
('Aldosmin 1000Mg Tablet', 'CARDIAC', NULL, ' Varicose veins', 'Diarrhea, Dizziness, Hives, Itching, Nausea, Erythema (skin redness), Stomach pain', 'Samflav 900mg/100mg Tablet, Daflon 1000mg Tablet, Daflon 1000mg Tablet, Dezoflav Tablet', FALSE),
('Andre I-Kul Eye Drop', 'OPHTHAL', NULL, 'Treatment of Allergic eye disease', 'Eye pain, Eye irritation, Stinging in the eyes, Blurred vision, Photophobia', 'Eyce Eye Drop, Kono-CP Eye Drop, Recool Eye Drop, Cooleye Eye Drop, Relax Plus Eye Drop', FALSE),
('Antiflu 75Mg Capsule', 'ANTI INFECTIVES', 'Neuraminidase Inhibitors', 'Treatment of Influenza (flu)', 'Nausea, Vomiting, Abdominal pain, Diarrhea', 'Oselet 75mg Capsule, Mcosvir 75mg Capsule, Starflu 75mg Capsule, Osiflu 75 Capsule, Oselow 75 Capsule', FALSE),
('Alerfix Total Tablet Sr', 'RESPIRATORY', NULL, 'Treatment of Respiratory tract disorders associated with viscid mucus', 'Nausea, Upset stomach, Dryness in mouth, Headache, Fatigue, Allergic reaction, Sleepiness, Flu-like symptoms', 'Trikast Tablet SR, Levotac-Max Tablet SR, Monexia AL 75mg/5mg/10mg Tablet SR, Monticope-A Tablet SR, Albicet AM Plus 75mg/5mg/10mg Tablet SR', FALSE),
('Alex-L Cough Syrup Mango', 'RESPIRATORY', 'Cough suppressants', 'Treatment of Dry cough', 'Nausea, Drowsiness, Dizziness, Dryness in mouth, Fatigue', 'Zerotuss Oral Suspension, Kofdip Oral Suspension Mango, Coff-Tuss Oral Suspension Mango, Zerotuss Oral Suspension Sugar Free, Lecofil LC Oral Suspension Delicious Mango', FALSE),
('Atropine Sulphate Injection', 'OPHTHAL', 'Anticholinergics', ' Bradycardia', 'Injection site pain', 'Atropa 0.6mg Injection, Atronex 0.6mg Injection, Atromac 0.6mg Injection, Atrowok 0.6mg Injection, Atrofine 0.6mg Injection', FALSE),
('Aquaviron Injection 1Ml', 'SEX STIMULANTS REJUVENATORS', 'Androgens', 'Treatment of Male hypogonadism', 'Injection site reactions (pain, swelling, redness), Acne, Voice change, Breast enlargement in male', NULL, FALSE),
('Aciclovir 400 Tablet', 'ANTI INFECTIVES', 'Antiviral (Non-HIV) drugs', ' Herpes Simplex Virus Infections,  Chickenpox,  Herpes labialis,  Shingles,  Genital herpes infection', 'Headache, Dizziness, Vomiting, Nausea, Fatigue, Fever, Stomach pain, Diarrhea, Skin rash, Photophobia', 'Norbita 400mg Tablet, Axovir 400mg Tablet, Cyclopiz 400mg Tablet, Aciv 400mg Tablet, Vircyclo 400mg Tablet', FALSE),
('Alkof Dx Syrup', 'RESPIRATORY', NULL, 'Treatment of Dry cough', 'Upset stomach, Sleepiness', 'Terlin DM Syrup, Leerex-DX Syrup, Cofrex-DX Syrup, EL Tuss Syrup, Riacof Kid Syrup', FALSE),
('Atm 500 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Zithrocare 500mg Tablet, Azax 500 Tablet, Zady 500 Tablet, Trulimax 500mg Tablet, Azifast 500 Tablet', FALSE),
('Assurans Tablet', 'SEX STIMULANTS REJUVENATORS', 'Phosphodiesterase-V inhibitors', 'Treatment of Erectile dysfunction', 'Flushing (sense of warmth in the face, ears, neck and trunk), Headache, Stiffness, Nosebleeds, Blurred vision, Indigestion, Muscle pain, Upset stomach, Rash', 'Sildaflow 20mg Tablet, Pulmoday 20mg Tablet, PAH 20 Tablet, Esylnafil 20mg Tablet, Penegra Pah Tablet', FALSE),
('Ambrolite D Syrup', 'RESPIRATORY', NULL, 'Treatment of Dry cough', 'Nausea, Vomiting, Loss of appetite, Headache', 'Respicure-D Syrup, Chericof Syrup, Respicure-D Syrup, Ataqued Syrup, Ascoril D Junior Cough Syrup', FALSE),
('Actrapid Hm 100Iu/Ml Penfill', 'ANTI DIABETIC', 'Human insulin-  short acting', ' Diabetes', 'Hypoglycemia (low blood glucose level), Weight gain, Edema (swelling), Injection site reactions (pain, swelling, redness)', 'Wosulin-R DispoPen, Lupisulin R 100IU/ml Cartridge, Insuman Rapid 100IU/ml Solution for Injection, Actrapid 100IU/ml Solution for Injection, Huminsulin R 100IU Cartridge', FALSE),
('Aten 50 Tablet', 'CARDIAC', 'Beta blocker- Cardioselective', 'Treatment of Hypertension (high blood pressure), Treatment of Angina (heart-related chest pain), Treatment of Arrhythmia, Prevention of Heart attack, Prevention of Migraine', 'Cold extremities, Fatigue, Slow heart rate, Nausea, Diarrhea, Dizziness', 'Ziblok 50 Tablet, Ozoten 50mg Tablet, Hipres 50 Tablet, Obeta 50mg Tablet, Anol 50mg Tablet', FALSE),
('Azmarda 100Mg Tablet', 'CARDIAC', NULL, 'Treatment of Heart failure', 'Dizziness, Increased potassium level in blood, Fatigue, Hypotension (low blood pressure)', 'Sacutan 100 Tablet, Sacurise 100 Tablet, Arney 100 Tablet, Arnicor 100 Tablet, Sacumada 100 Tablet', FALSE),
('Asthalin Ax Syrup', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Nausea, Vomiting, Diarrhea, Upset stomach, Stomach pain, Allergic reaction, Dizziness, Headache, Rash, Hives, Tremors, Palpitations, Muscle cramp, Increased heart rate', 'Solvin LS Syrup, Ambrodil-LX Syrup, Zerotuss XP Syrup, Capex LS Syrup, Broxum LS Syrup', FALSE),
('Alzolam 0.5Mg Tablet', 'NEURO CNS', 'Benzodiazepines', 'Treatment of Anxiety, Treatment of Panic disorder', 'Lightheadedness, Drowsiness', 'Alprasafe 0.5mg Tablet, Alparazole 0.5mg Tablet, Alprazol 0.5mg Tablet, Texidep 0.5mg Tablet, Zolipax 0.5mg Tablet', TRUE),
('A Kare Combipack', 'GYNAECOLOGICAL', NULL, ' Medical abortion', 'Nausea, Vomiting, Diarrhea, Stomach cramp, Uterine contractions, Menorrhagia (heavy menstrual bleeding)', 'Mifeprin 200 mg/200 mcg Kit, Mifebax Kit, Contra Kit, Herwont Kit, Insta Kit', FALSE),
('Ambulax Tablet', 'NEURO CNS', NULL, ' Anxiety disorder', 'Confusion, Drowsiness, Memory impairment, Slow heart rate, Tiredness, Uncoordinated body movements, Nightmares, Cold extremities', 'Alltop P 0.25mg/20mg Tablet, Cardilax 0.25mg/20mg Tablet, Beloc Plus 0.25mg/20mg Tablet, Proprazolam 0.25 mg/20 mg Tablet, Zepro 0.25mg/20mg Tablet', TRUE),
('Amlovas-At Tablet', 'CARDIAC', NULL, 'Treatment of Hypertension (high blood pressure)', 'Sleepiness, Headache, Ankle swelling, Flushing (sense of warmth in the face, ears, neck and trunk), Slow heart rate, Palpitations, Nausea, Edema (swelling), Constipation, Tiredness, Cold extremities', 'Biopress AM Tablet, Lupidip-A Tablet, Amlip AT Tablet, Amdepin-AT Tablet, Check AT Tablet', FALSE),
('Asthakind-Dx Junior Syrup Cherry', 'RESPIRATORY', NULL, 'Treatment of Dry cough', 'Nausea, Vomiting, Loss of appetite, Headache', 'Cozymin-DX Junior RF Syrup, Chericof Junior Syrup, Agelite-D Junior Syrup', FALSE),
('Advent 228.5Mg Dry Syrup', 'ANTI INFECTIVES', NULL, 'Treatment of Resistant Tuberculosis (TB), Treatment of Bacterial infections', 'Nausea, Vomiting, Abdominal pain, Diarrhea, Allergy, Skin rash', 'Sarimox-CV Dry Syrup, August Dry Syrup, Oximox XL Dry Syrup, Augwin Dry Syrup, Lymonk CV Dry Syrup', FALSE),
('Acivir 800 Dt Tablet', 'ANTI INFECTIVES', 'Antiviral (Non-HIV) drugs', ' Herpes Simplex Virus Infections,  Chickenpox,  Herpes labialis,  Shingles,  Genital herpes infection', 'Headache, Dizziness, Vomiting, Nausea, Fatigue, Fever, Stomach pain, Diarrhea, Skin rash, Photophobia', 'DavaIndia Acyclovir 800mg Tablet DT, Ospivir Tablet DT, HERPESAFE 800MG TABLET DT, Clovirax 800mg Tablet DT, Avir 800mg Tablet DT', FALSE),
('Alfusin Tablet Pr', 'UROLOGY', 'Uroselective adrenergic receptor(α1a) antagonist', 'Treatment of Benign prostatic hyperplasia', 'Upper respiratory tract infection, Dizziness, Headache, Nausea, Abdominal pain, Impotence', 'DavaIndia Alfuzosin 10mg Tablet PR, Alfucal 10mg Tablet PR, Alfugress Tablet PR, Emzosin Tablet PR, Zyalfa Tablet PR', FALSE),
('Aziwok 500 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Zithrocare 500mg Tablet, Azax 500 Tablet, Zady 500 Tablet, Cazithro 500mg Tablet, Trulimax 500mg Tablet', FALSE),
('Alkacitral Liquid', 'UROLOGY', 'Uricosuric agent-gout', 'Treatment of Gout, Treatment of Kidney stone', 'Stomach pain, Tiredness, Diarrhea, Nausea, Vomiting, Frequent urge to urinate', 'Nisalka 1.25gm/5ml Syrup, Dicital 1.25gm Syrup, Citalka 1.25gm/5ml Syrup, Alkadin 1.25gm Syrup, Tradium Syrup', FALSE),
('Almox-Cv 625 Tablet', 'ANTI INFECTIVES', NULL, 'Treatment of Bacterial infections', 'Vomiting, Nausea, Diarrhea', 'Penciclav 500 mg/125 mg Tablet, Moxikind-CV 625 Tablet, Moxiforce-CV 625 Tablet, Fightox 625 Tablet, Novamox CV 625mg Tablet', FALSE),
('Azithral 100 Liquid', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'AZ3 100 Liquid', FALSE),
('Azee 100Mg Dry Syrup Peppermint', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Azicor 100mg/5ml Suspension, Corzi 100mg/5ml Suspension, Azitras 100mg/5ml Suspension, Zithrolect 100mg/5ml Suspension, Aziagio 100mg/5ml Suspension', FALSE),
('Ace-Proxyvon Cr Tablet', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Flatulence, Indigestion, Diarrhea, Constipation', NULL, FALSE),
('Ascoril C  Syrup', 'RESPIRATORY', NULL, ' Dry cough', 'Nausea, Vomiting, Constipation, Sleepiness, Lightheadedness, Dizziness, Breathlessness, Sweating', 'Cosome Lcd 4 mg/10 mg Syrup, Histolate Syrup, Codine  4 mg/10 mg Syrup, Indikof C Syrup, Comtus DX Syrup', TRUE),
('Aprezo 30Mg Tablet', 'PAIN ANALGESICS', 'Phosphodiesterase-IV inhibitors (PsA & PSO)', ' Plaque psoriasis', 'Diarrhea, Nausea, Vomiting', 'Apremist 30mg Tablet, Aplex 30mg Tablet, Aprotyl 30mg Tablet, Mprila Tablet, Pdlast Tablet', FALSE),
('Apidra 100Iu Cartridge', 'ANTI DIABETIC', 'Insulin analogues- rapid acting', ' Diabetes', 'Hypoglycemia (low blood glucose level), Nasopharyngitis (inflammation of the throat and nasal passages), Upper respiratory tract infection', 'Apidra 100IU/ml Solution for Injection', FALSE),
('Amlosafe 3D Tablet', 'CARDIAC', NULL, ' Hypertension (high blood pressure)', 'Ankle swelling, Dizziness, Nausea, Peripheral edema, Mood changes, Visual disturbance', 'Telmiride Amh Tablet, Telmikaa AMH Tablet, Amodep-TMH Tablet, Telmikind-AMH Tablet, Telvas 3D Tablet', FALSE),
('Andial 2Mg Tablet', 'GASTRO INTESTINAL', 'Opioid Agonist- Antidiarrheal', ' Diarrhea', 'Constipation, Nausea, Headache, Stomach pain', 'Tropamide 2mg Tablet, Lopramide 2mg Tablet, Lopidus Tablet, Lopipen 2mg Tablet, Rokamide 2mg Tablet', FALSE),
('Acenext P 100Mg/325Mg Tablet', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Vomiting, Stomach pain/epigastric pain, Loss of appetite, Heartburn, Diarrhea', 'Dolostat PC 100 mg/325 mg Tablet, Acimol 100 mg/325 mg Tablet, Topnac P Tablet, Arflur-P Tablet, Ark-AP Tablet', FALSE),
('Acnesol A Nano Gel', 'DERMA', NULL, 'Treatment of Acne', 'Skin peeling, Erythema (skin redness), Itching, Dry skin, Burning sensation at the site of application', 'Alight Plus Gel 15gm for Acne Treatment, Nayzit Gel, Cutiwel Gel, Nioclean AD Gel, Acnicin Gel', FALSE),
('Ascoril Flu Syrup', 'RESPIRATORY', NULL, 'Treatment of Common cold', 'Vomiting, Headache, Restlessness, Anxiety, Dizziness, Tremors, Pale skin, High blood pressure, Seizure, Cerebral hemorrhage, Palpitations, Paresthesia (tingling or pricking sensation), Abdominal pain, Allergic reaction, Decreased appetite, Blurred vision, Dry nose, Dry throat, Excitement, Rash', 'Histacare Syrup, Zincold PD Syrup, Noblok-AF Syrup, Welminic Syrup Gluten Free, Solvin Cold AF Syrup', FALSE);

INSERT INTO medicines (name, therapeutic_class, action_class, uses, side_effects, substitutes, habit_forming) VALUES
('Asomex 2.5 Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain), Prevention of Heart attack, Prevention of Stroke', 'Ankle swelling, Dizziness, Fatigue, Flushing (sense of warmth in the face, ears, neck and trunk), Headache, Palpitations, Abdominal pain, Muscle cramp, Nausea, Sleepiness, Visual disturbance, Dyspepsia, Breathlessness, Change in bowel habits', 'S-Amcard 2.5 Tablet, Amlocard-S 2.5 Tablet, Big Dvr 2.5mg Tablet, Amlovas S 2.5mg Tablet, S-Amleod 2.5 Tablet', FALSE),
('Angiplat 2.5 Capsule Tr', 'CARDIAC', 'NO Donors', 'Treatment of Angina (heart-related chest pain)', 'Blurred vision, Decreased blood pressure, Dizziness, Headache, Increased heart rate, Lightheadedness, Paresthesia (tingling or pricking sensation)', 'Angistat 2.5 Capsule TR, Vasovin - XL 2.5 Capsule, Angispan - TR 2.5mg Capsule', FALSE),
('Alkof Cofgel  Tablet', 'RESPIRATORY', NULL, ' Dry cough', 'Nausea, Diarrhea, Stomach pain, Indigestion, Upset stomach, Vomiting, Bloating, Dizziness, Headache, Rash, Hives, Sweating, Sleepiness', 'Cofcad DL Tablet, Mericof Tablet, Coughrest Tablet', FALSE),
('Azithral 250Mg Dt Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', '3A 250mg Tablet DT, Elzee 250mg Tablet DT, Azilide 250mg Tablet DT, Azix 250mg Tablet DT, Azbact 250mg Tablet DT', FALSE),
('Alzolam 0.25Mg Tablet', 'NEURO CNS', 'Benzodiazepines', 'Treatment of Anxiety, Treatment of Panic disorder', 'Lightheadedness, Drowsiness', 'Alltop 0.25mg Tablet, Alprasafe 0.25mg Tablet, Nindra 0.25mg Tablet, Alora 0.25mg Tablet, Exal 0.25mg Tablet', TRUE),
('Advent 625 Tablet', 'ANTI INFECTIVES', NULL, 'Treatment of Bacterial infections', 'Vomiting, Nausea, Diarrhea', 'Penciclav 500 mg/125 mg Tablet, Moxikind-CV 625 Tablet, Moxiforce-CV 625 Tablet, Fightox 625 Tablet, Novamox CV 625mg Tablet', FALSE),
('Alsita M 50Mg/500Mg Tablet', 'ANTI DIABETIC', NULL, 'Treatment of Type 2 diabetes mellitus', 'Hypoglycemia (low blood glucose level), Nausea, Vomiting, Diarrhea, Decreased appetite, Abdominal bloating, Upper respiratory tract infection', 'Istamet 50mg/500mg Tablet, Sitanorm M 50mg/500mg Tablet, Sitara-M IR 50/500 Tablet, Sitaglyn M IR 50/500 Tablet, Sitenali M 50mg/500mg Tablet', FALSE),
('Axogurd-Sr Tablet', 'NEURO CNS', NULL, 'Treatment of Neuropathic pain', 'Dizziness, Sleepiness, Tiredness, Uncoordinated body movements', 'Mahagaba-M OD Tablet SR, Nervijen-P SR Tablet, Axinerve-P Tablet SR, Gabasafe Plus  SR 75 Tablet, Revlin M Tablet SR', FALSE),
('Azoflox Uti Tablet', 'ANTI INFECTIVES', NULL, 'Treatment of Urinary tract infections (UTIs)', 'Nausea, Vomiting, Stomach pain, Dizziness, Headache', 'Uribolt-O Tablet, Urisort O 200mg/200mg Tablet, Contixate O 200mg/200mg Tablet, Flavrow-O Tablet, Incio-FX Tablet', FALSE),
('Azulix 2 Mf Tablet Pr', 'ANTI DIABETIC', NULL, 'Treatment of Type 2 diabetes mellitus', 'Hypoglycemia (low blood glucose level), Headache, Nausea, Diarrhea, Flatulence', 'Glimiprex MF 2/500 Tablet PR, Euglim-M 2 Tablet PR, Glimestar-M 2 Tablet PR, Metride 2 Tablet PR, Geminor M 2 Tablet PR', FALSE),
('Amaryl Mv 2Mg Tablet Sr', 'ANTI DIABETIC', NULL, 'Treatment of Type 2 diabetes mellitus', 'Nausea, Diarrhea, Abdominal pain, Hypoglycemia (low blood glucose level)', 'Voglimet-Gm Tablet SR, Starvog GM 2 Tablet SR, Metsmall GV 2 Tablet SR, Voglibite-GM 2 Tablet SR, Glyciphage-VG2 Tablet SR', FALSE),
('Azulix 1 Mf Tablet Pr', 'ANTI DIABETIC', NULL, 'Treatment of Type 2 diabetes mellitus', 'Hypoglycemia (low blood glucose level), Headache, Nausea, Diarrhea, Flatulence', 'Glimestar-M 1 Tablet PR, Metride 1 Tablet PR, Diapride M1 Tablet PR, Glycomet-GP 1 Tablet PR, Geminor M 1 Tablet PR', FALSE),
('Aten 25 Tablet', 'CARDIAC', 'Beta blocker- Cardioselective', 'Treatment of Hypertension (high blood pressure), Treatment of Angina (heart-related chest pain), Treatment of Arrhythmia, Prevention of Heart attack, Prevention of Migraine', 'Cold extremities, Fatigue, Slow heart rate, Nausea, Diarrhea, Dizziness', 'Ziblok 25 Tablet, Stanol 25mg Tablet, Lonol 25mg Tablet, Temin 25mg Tablet, Hipres 25 Tablet', FALSE),
('Azibact 500 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Zithrocare 500mg Tablet, Azax 500 Tablet, Zady 500 Tablet, Cazithro 500mg Tablet, Trulimax 500mg Tablet', FALSE),
('Amlopres Tl Tablet', 'CARDIAC', NULL, 'Treatment of Hypertension (high blood pressure)', 'Sleepiness, Ankle swelling, Headache, Flushing (sense of warmth in the face, ears, neck and trunk), Dizziness, Tiredness, Palpitations, Upset stomach, Increased potassium level in blood', 'Newtel-AM Tablet, Telmikind-AM Tablet, Tytan-AM Tablet, Telvas-AM Tablet, Telmital-A Tablet', FALSE),
('Ambrolite Syrup', 'RESPIRATORY', 'Mucolytics', 'Treatment of Respiratory tract disorders associated with viscid mucus', 'Vomiting, Nausea, Upset stomach', 'Ambril Syrup, Respolite Syrup, Ambrolene Syrup, Revibrox Plus 30mg/5ml Syrup, Cofnil AM 30mg Syrup', FALSE),
('Actapro Tablet', 'GASTRO INTESTINAL', 'Anticholinesterase-Prokinetic agent ', 'Treatment of Functional dyspepsia', 'Headache, Diarrhea', 'Acosat 100mg Tablet, Dycotiam Tablet, Tocamide Tablet, Acogut Tablet, Acotrust  Tablet', FALSE),
('Aztor 20 Tablet', 'CARDIAC', 'HMG CoA inhibitors (statins)', ' High cholesterol, Prevention of Heart attack', 'Dyspepsia, Abdominal pain, Indigestion, Diarrhea, Joint pain, Nasopharyngitis (inflammation of the throat and nasal passages), Nausea, Pain in extremities, Urinary tract infection, Abnormal liver function tests', 'Atchol 20 Tablet, Lipikind 20 Tablet, Atorace 20 Tablet, Zivast 20 Tablet, Lipvas 20 Tablet', FALSE),
('Alkof Syrup', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Nausea, Diarrhea, Bloating, Indigestion, Vomiting, Stomach pain, Sweating, Dizziness, Headache, Skin rash, Hives, Tremors, Increased heart rate', 'Nanokof Syrup, Chupp LS Syrup, Lecof Junior Syrup, Agikuff Syrup, Libitus Plus Syrup', FALSE),
('Atorfit Cv 10 Capsule', 'CARDIAC', NULL, ' Heart attack prevention and high cholesterol', 'Stomach pain, Diarrhea, Indigestion, Constipation, Headache, Dizziness, Muscle pain, Weakness, Increased glucose level in blood, Increased liver enzymes', 'Lipikind CV 10mg/75mg Capsule, Atchol CV Capsule, Astin CV 10 Capsule, Avas CV 10 Capsule, Lipitab CV 10mg/75mg Capsule', FALSE),
('Acnesol Gel', 'ANTI INFECTIVES', 'Lincosamides', 'Treatment of Bacterial infections', 'Application site reactions (burning, irritation, itching and redness), Skin rash, Stomach pain, Nausea, Vomiting, Diarrhea', 'Acneclin Gel, Clinof Gel, Clincitop Gel, Aclind Gel, Clindamycin Phosphate Gel', FALSE),
('Amtas 5 Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain)', 'Headache, Fatigue, Nausea, Abdominal pain, Sleepiness', 'Amset 5mg Tablet, Amlip 5 Tablet, Avacard 5mg Tablet, Amcard 5 Tablet, Amlong Tablet', FALSE),
('Alrgee 120Mg Tablet', 'RESPIRATORY', 'H1 Antihistaminics (second Generation)', 'Treatment of Sneezing and runny nose due to allergies, Treatment of Allergic conditions', 'Headache, Drowsiness, Dizziness, Nausea', 'Lcfex Tablet, Etofex 120mg Tablet, Nexofex 120mg Tablet, Fexise 120mg Tablet, Histafree 120 Tablet', FALSE),
('Avil 50Mg Tablet', 'RESPIRATORY', 'H1 Antihistaminics (First Generation)', 'Treatment of Allergic conditions', 'Sleepiness, Dryness in mouth', 'Eralet 50mg Tablet', FALSE),
('Arip Mt 5 Tablet', 'NEURO CNS', 'Atypical Antipsychotics', ' Schizophrenia,  Mania', 'Akathisia (inability to stay still), Anxiety, Blurred vision, Constipation, Dizziness, Fatigue, Headache, Increased saliva production, Indigestion, Insomnia (difficulty in sleeping), Nausea, Parkinsonism, Restlessness, Sleepiness, Tremors, Vomiting', 'Aritab 5mg Tablet, Arip 5mg Tablet, Aripiren 5mg Tablet, Ripramat 5 Tablet, Nulet 5 Tablet', FALSE),
('Alivher Tablet', 'SEX STIMULANTS REJUVENATORS', 'Phosphodiesterase-V inhibitors', 'Treatment of Erectile dysfunction', 'Flushing (sense of warmth in the face, ears, neck and trunk), Headache, Stiffness, Nosebleeds, Blurred vision, Indigestion, Muscle pain, Upset stomach, Rash', 'Silagra 25 Tablet, Optithik 25mg Tablet, Shefill Tablet, Ethic 25mg Tablet, Endowal-S Tablet', FALSE),
('Apdrops Lp  Eye Drop Bak Free', 'OPHTHAL OTOLOGICALS', NULL, 'Treatment of Eye infection with inflammation', 'Eye irritation, Eye discomfort', 'Lotesol-M Eye Drop, Mostika-LP Eye Drop, Moxicule-LP Eye Drop, Kitmox-LD  Opthalmic Suspension, Moxitak LP Eye Drop', FALSE),
('Amrox-Ls Syrup', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Nausea, Vomiting, Diarrhea, Upset stomach, Stomach pain, Allergic reaction, Dizziness, Headache, Rash, Hives, Tremors, Palpitations, Muscle cramp, Increased heart rate', 'Acticuf Expectorant, Pulmorest LS Expectorant, Coriminic LS Syrup, Pulmorest LS Expectorant Sugar Free, Dilo-LS Syrup', FALSE),
('Altonil 3Mg Tablet', 'OTHERS', 'Melatonin agonist', 'Treatment of Insomnia, Treatment of Jet lag', 'Headache, Drowsiness', 'Somelin 3mg Tablet, Melokalm Tablet, Mtonin 3mg Tablet, Meladate Tablet, Melanew 3mg Tablet', FALSE),
('Allercet Cold Tablet', 'RESPIRATORY', NULL, 'Treatment of Common cold', 'Vomiting, Dryness in mouth, Headache, Sleepiness, Fatigue, Constipation, Diarrhea', 'Okacet Total 5 mg/10 mg/500 mg Tablet, Vinkold Tablet, Levorhine Cold 5mg/10mg/500mg Tablet, Cezarest-D Tablet, Phenicold Tablet', FALSE),
('Atorlip 10 Tablet', 'CARDIAC', 'HMG CoA inhibitors (statins)', ' High cholesterol, Prevention of Heart attack', 'Dyspepsia, Abdominal pain, Indigestion, Diarrhea, Joint pain, Nasopharyngitis (inflammation of the throat and nasal passages), Nausea, Pain in extremities, Urinary tract infection, Abnormal liver function tests', 'Atorast 10mg Tablet, Zivast 10 Tablet, Storvas 10 Tablet, Tonact 10 Tablet, CAAT 10 Tablet', FALSE),
('Admenta 10 Tablet', 'NEURO CNS', 'NMDA inhibitors- Alzheimer''s disease', ' Alzheimer''s disease', 'Dizziness, Headache, Confusion, Sleepiness, Diarrhea, Abnormal liver function tests, Balance disorder (loss of balance), Breathlessness, Pulmonary hypertension (high blood pressure), Hypersensitivity', 'Mentra 10mg Tablet, Admitine 10mg Tablet, Memantal 10mg Tablet, Lemix 10mg Tablet, Menata 10 Tablet', FALSE),
('Amox 500Mg Capsule', 'ANTI INFECTIVES', 'Cell wall active agent -Extended spectrum Penicillin', 'Treatment of Bacterial infections', 'Rash, Vomiting, Allergic reaction, Nausea, Diarrhea', 'Tormoxin 500mg Capsule, Cipmox 500 Capsule, Tidoxyl 500mg Capsule, Actimox 500mg Capsule, SB Mox 500mg Capsule', FALSE),
('Azee 250 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Azicip 250 Tablet, Azikem 250mg Tablet, Fitzee 250 Tablet, Azi Q 250mg Tablet, Azax 250 Tablet', FALSE),
('Asthalin Respirator Solution', 'RESPIRATORY', 'Short acting β2-agonists', 'Treatment of Chronic obstructive pulmonary disease (COPD)', 'Tachycardia, Tremors, Headache, Palpitations, Increased heart rate, Muscle cramp', 'Derihaler 5mg Solution, Salbair Resp 5mg Solution', FALSE),
('Add Tears Lubricant Eye Drop', 'OPHTHAL', 'Tear substitues', 'Treatment of Dry eyes', 'Eye irritation, Burning eyes, Eye discomfort, Eye itching, Eye pain', 'Wat-R Eye Drop, Just Tears Eye Drop, Takfresh Eye Drop, Misty Eye Drop, Relub Eye Drop', FALSE),
('Almox 250 Capsule', 'ANTI INFECTIVES', 'Cell wall active agent -Extended spectrum Penicillin', 'Treatment of Bacterial infections', 'Rash, Vomiting, Allergic reaction, Nausea, Diarrhea', 'Amoxipen 250mg Capsule, Hipen A 250mg Capsule, Moxipal 250mg Capsule, Amoxil 250mg Capsule, Moxikem 250mg Capsule', FALSE),
('Aztor Asp 75 Capsule', 'CARDIAC', NULL, 'Treatment of Prevention of heart attack and stroke', 'Abdominal pain, Constipation, Flatulence, Increased liver enzymes, Hepatitis (viral infection of liver), Reye''s syndrome like symptoms', 'Liponorm-Asp Capsule, Zivast ASP 10 Capsule, Atchol-ASP Capsule, Lipicure-AS 75 Capsule, Atorlip-ASP 10 Capsule', FALSE),
('Alkacip Syrup', 'UROLOGY', 'Uricosuric agent-gout', 'Treatment of Gout, Treatment of Kidney stone', 'Stomach pain, Tiredness, Diarrhea, Nausea, Vomiting, Frequent urge to urinate', 'Alkapil Syrup, Q Citra 1.53gm/5ml Syrup, Oneston 1.53gm/5ml Syrup, Urogard Urogard-SF Syrup Sugar Free, Citrolac 1.53gm Syrup', FALSE),
('Arbitel-Trio 50 Tablet Er', 'CARDIAC', NULL, ' Hypertension (high blood pressure)', 'Nausea, Taste change, Constipation, Diarrhea, Headache, Dizziness, Weakness, Ankle swelling, Flushing (sense of warmth in the face, ears, neck and trunk), Edema (swelling), Increased potassium level in blood, Slow heart rate, Numbness of extremity, Cold extremities, Decreased blood pressure', 'Telmik-Trio 50 Tablet ER, Teldawn LNB 10mg/50mg/40mg Tablet ER, Metolar Trio 50 Tablet ER, Cetanil-TM 50 Tablet ER, Telma LNB 10mg/50mg/40mg Tablet ER', FALSE),
('Acivir 200 Dt Tablet', 'ANTI INFECTIVES', 'Antiviral (Non-HIV) drugs', ' Herpes Simplex Virus Infections,  Chickenpox,  Herpes labialis,  Shingles,  Genital herpes infection', 'Headache, Dizziness, Vomiting, Nausea, Fatigue, Fever, Stomach pain, Diarrhea, Skin rash, Photophobia', 'Okavir 200mg Tablet DT, Acicet 200mg Tablet DT, Zoylex DT Tablet, Acloriv 200mg Tablet DT, Acipox 200mg Tablet DT', FALSE),
('Augmentin Es Oral Suspension', 'ANTI INFECTIVES', NULL, 'Treatment of Bacterial infections', 'Vomiting, Nausea, Diarrhea', NULL, FALSE),
('Amrolstar Cream', 'DERMA', 'Antifungal Others', ' Fungal nail infections', 'Blisters on skin, Nail disorder, Skin irritation, Skin rash, Erythema (skin redness)', 'Amrosys Cream, Amrfy XL 0.25% Cream, Amrosys Cream, Amrobest Cream, Amtris Cream', FALSE),
('Adalene Nanogel Gel', 'DERMA', NULL, 'Treatment of Acne', 'Skin peeling, Erythema (skin redness), Itching, Dry skin, Burning sensation at the site of application', 'Alight Plus Gel 15gm for Acne Treatment, Nayzit Gel, Cutiwel Gel, Nioclean AD Gel, Acnesol A Nano Gel', FALSE),
('Apigat 2.5 Tablet', 'BLOOD RELATED', 'Oral Factor Xa Inhibitors', 'Treatment and prevention of Blood clots', 'Anemia (low number of red blood cells), Blood in urine, Bruise, Nausea, Nosebleeds, Hematoma', 'Cadiquis 2.5mg Tablet, Apixapil 2.5mg Tablet, Apiquis 2.5 Tablet, Prepixa 2.5 Tablet, Apixagress 2.5mg Tablet', FALSE),
('Aeromont-B Tablet', 'RESPIRATORY', NULL, 'Treatment of Allergic conditions', 'Limited data available', 'Drownil M Tablet, Bilatis M 20mg/10mg Tablet, Maxstine M 20mg/10mg Tablet, Bilkwik M Tablet, Bilajoy-M Tablet', FALSE),
('Amlopres 5 Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain)', 'Headache, Fatigue, Nausea, Abdominal pain, Sleepiness', 'Amset 5mg Tablet, Amlip 5 Tablet, Avacard 5mg Tablet, Amcard 5 Tablet, Amlong Tablet', FALSE),
('Abevia-N Tablet', 'RESPIRATORY', NULL, 'Treatment of Chronic obstructive pulmonary disease (COPD)', 'Vomiting, Heartburn, Stomach pain, Upset stomach, Rash, Hives, Itching, Breathing problems, Nasal inflammation, Increased white blood cell count', 'Oxydex Tablet, Amucoe Nac Tablet, Aphyren-N Tablet, Asmasafe-N Tablet, Effenac AB Tablet', FALSE),
('Acamprol Tablet', 'NEURO CNS', 'Alcohol deaddiction', ' Alcohol addiction', 'Diarrhea, Abdominal pain, Nausea, Vomiting, Decreased libido, Itching, Flatulence, Impotence', 'Alcocel 333mg Tablet, Duacam 333mg Tablet, Acmacal 333mg Tablet, Sanprol 333mg Tablet, Acmanet 333mg Tablet', FALSE),
('Ancool  Oral Suspension Sugar Free', 'GASTRO INTESTINAL', NULL, ' Acidity,  Heartburn,  Stomach ulcers', 'Diarrhea, Constipation, Allergic reaction', NULL, FALSE),
('Atormac Cv10 Capsule', 'CARDIAC', NULL, ' Heart attack prevention and high cholesterol', 'Stomach pain, Diarrhea, Indigestion, Constipation, Headache, Dizziness, Muscle pain, Weakness, Increased glucose level in blood, Increased liver enzymes', 'Lipikind CV 10mg/75mg Capsule, Starclop-AV 10 Capsule, Atchol CV Capsule, Astin CV 10 Capsule, Avas CV 10 Capsule', FALSE),
('Apdrops Pd Eye Drop', 'OPHTHAL', NULL, 'Treatment of Bacterial infections', 'Eye irritation, Eye discomfort, Blurred vision', 'Stemox PD Eye Drop, 4 Quin PD Eye Drop, Tagamox MF Eye Drop, Chhezmox Eye Drop, Selmox P Eye Drop', FALSE),
('Amnurite  10 Tablet Sr', 'NEURO CNS', NULL, ' Neuropathic pain', 'Constipation, Difficulty in urination, Weight gain, Dryness in mouth, Orthostatic hypotension (sudden lowering of blood pressure on standing), Drowsiness, Blurred vision, Increased heart rate', 'Micobal-A Tablet SR, Amnuring 10 Tablet SR', FALSE),
('Atonide Gel', 'DERMA', 'Glucocorticoids', ' Skin conditions with inflammation & itching', 'Application site reactions (burning, irritation, itching and redness), Rash', 'Proceroid D Gel, Dadgel 0.05% Gel', FALSE),
('Amlong-A Tablet', 'CARDIAC', NULL, 'Treatment of Hypertension (high blood pressure)', 'Sleepiness, Headache, Ankle swelling, Flushing (sense of warmth in the face, ears, neck and trunk), Slow heart rate, Palpitations, Nausea, Edema (swelling), Constipation, Tiredness, Cold extremities', 'Biopress AM Tablet, Lupidip-A Tablet, Amlip AT Tablet, Amlovas-AT Tablet, Amdepin-AT Tablet', FALSE),
('Acivir 500 Infusion', 'ANTI INFECTIVES', 'Antiviral (Non-HIV) drugs', ' Herpes Simplex Virus Infections,  Chickenpox,  Shingles,  Herpes labialis,  Genital herpes infection', 'Vomiting, Nausea, Injection site reaction, Increased liver enzymes', 'Torvir 500 Infusion, Vircilon 500 Infusion', FALSE),
('Af-K Lotion', 'DERMA', NULL, 'Treatment of Fungal skin infections, Treatment of Dandruff', 'Application site reactions (burning, irritation, itching and redness)', 'Ketostar Anti Dandruff Lotion, Konaz ZP Lotion, Nuforce Anti Dandruff Lotion, Dencross Scalp Lotion, Odicon- K Lotion', FALSE),
('Amoxyclav 375 Tablet', 'ANTI INFECTIVES', NULL, 'Treatment of Bacterial infections', 'Vomiting, Nausea, Diarrhea', 'Moxiforce-CV 375 Tablet, Moxikind-CV 375 Tablet, Flemiclav 375 Tablet, Erox CV 250mg/125mg Tablet, Mega-CV 375 Tablet', FALSE),
('Abd 400Mg Tablet', 'ANTI INFECTIVES', 'Antiprotozoal agents', 'Treatment of Parasitic infections', 'Vomiting, Dizziness, Increased liver enzymes, Nausea, Loss of appetite', 'Olworm 400mg Tablet, Zeebee Tablet, Zybend Tablet, Albekem 400mg Tablet, Sezole 400mg Tablet', FALSE),
('Amlong 2.5 Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain)', 'Headache, Fatigue, Nausea, Abdominal pain, Sleepiness', 'Amvasc 2.5mg Tablet, Ampine 2.5mg Tablet, Amcard 2.5 Tablet, Amlokind 2.5 Tablet, Amlip 2.5 Tablet', FALSE),
('Alburel 20Gm Solution For Infusion', 'BLOOD RELATED', 'Colloids (Plasma substitutes)', ' Short term fluid replacement after trauma', 'Vomiting, Flushing (sense of warmth in the face, ears, neck and trunk), Fever, Nausea, Chills, Hives, Slow heart rate', 'Albudac 20% Injection, Albudac 20% Injection, Albutas 20% Injection, Alburen 20% Solution for Infusion, Albuprime Injection', FALSE),
('Anacin Tablet', 'PAIN ANALGESICS', NULL, 'Treatment of Headache', 'Insomnia (difficulty in sleeping), Nervousness, Irritation, Restlessness', 'Action 50mg/500mg Tablet, Stopache Tablet, Parcaff 50mg/500mg Tablet', FALSE),
('Azithro 250Mg Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Azicip 250 Tablet, Azikem 250mg Tablet, Fitzee 250 Tablet, Azi Q 250mg Tablet, Azax 250 Tablet', FALSE),
('Azimax 500 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Zithrocare 500mg Tablet, Azax 500 Tablet, Zady 500 Tablet, Trulimax 500mg Tablet, Azifast 500 Tablet', FALSE),
('Amlosafe-At Tablet', 'CARDIAC', NULL, 'Treatment of Hypertension (high blood pressure)', 'Sleepiness, Headache, Ankle swelling, Flushing (sense of warmth in the face, ears, neck and trunk), Slow heart rate, Palpitations, Nausea, Edema (swelling), Constipation, Tiredness, Cold extremities', 'Biopress AM Tablet, Lupidip-A Tablet, Amlip AT Tablet, Amlovas-AT Tablet, Amdepin-AT Tablet', FALSE),
('Air 180 Tablet', 'RESPIRATORY', 'H1 Antihistaminics (second Generation)', 'Treatment of Sneezing and runny nose due to allergies, Treatment of Allergic conditions', 'Headache, Drowsiness, Dizziness, Nausea', 'Lcfex 180 Tablet, Fexofen 180mg Tablet, Histafree 180 Tablet, Fexert 180mg Tablet, Fexolife 180 Tablet', FALSE),
('Adilip 135 Tablet Dr', 'CARDIAC', 'PPAR alpha agonists (Fibrate)', ' High cholesterol', 'Abdominal pain, Nausea, Vomiting, Diarrhea, Flatulence, Increased liver enzymes, Increased creatine phosphokinase (CPK) level in blood, Inflammation of the nose, Back pain, Headache', NULL, FALSE),
('Apdrops Eye Drop', 'OPHTHAL', 'Quinolones/ Fluroquinolones', 'Treatment of Bacterial eye infections', 'Eye discomfort, Dry eye, Burning sensation in eye', 'Moxiford Eye Drop, Imf Eye Drop, Mosi Eye Drop, Moxiblu Eye Drop, Occumox Eye Drop', FALSE),
('Amlosafe 5 Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain)', 'Headache, Fatigue, Nausea, Abdominal pain, Sleepiness', 'Amset 5mg Tablet, Amlip 5 Tablet, Avacard 5mg Tablet, Amcard 5 Tablet, Amlong Tablet', FALSE),
('Apigat 5 Tablet', 'BLOOD RELATED', 'Oral Factor Xa Inhibitors', 'Treatment and prevention of Blood clots', 'Anemia (low number of red blood cells), Blood in urine, Bruise, Nausea, Nosebleeds, Hematoma', 'Cadiquis 5mg Tablet, Apixator 5 Tablet, Apiban 5mg Tablet, Apiquis 5 Tablet, Pixaflo 5 Tablet', FALSE),
('Amlogard 5Mg Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain)', 'Headache, Fatigue, Nausea, Abdominal pain, Sleepiness', 'Amset 5mg Tablet, Amlip 5 Tablet, Avacard 5mg Tablet, Amcard 5 Tablet, Amlong Tablet', FALSE),
('Amaryl Mv 1Mg Tablet Sr', 'ANTI DIABETIC', NULL, 'Treatment of Type 2 diabetes mellitus', 'Nausea, Diarrhea, Abdominal pain, Hypoglycemia (low blood glucose level)', 'Starvog GM 1 Tablet SR, Voglibite-GM 1 Tablet SR, Glyciphage-VG1 Tablet SR, Trimegavog 1 Tablet SR, Glimisave MV 1 Tablet SR', FALSE),
('Azee 500 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Zithrocare 500mg Tablet, Azax 500 Tablet, Zady 500 Tablet, Cazithro 500mg Tablet, Trulimax 500mg Tablet', FALSE),
('Alergin L Tablet', 'RESPIRATORY', 'H1 Antihistaminics (second Generation)', 'Treatment of Allergic conditions', 'Sleepiness, Fatigue, Dryness in mouth, Headache, Vomiting, Nasopharyngitis (inflammation of the throat and nasal passages)', 'L Dio 1 Tablet, Lecope Tablet, LCZ Tablet, 1-AL Tablet, L Hist Tablet', FALSE),
('Aciloc Injection', 'GASTRO INTESTINAL', 'H2 Receptor Blocker', 'Treatment of Gastroesophageal reflux disease (Acid reflux), Treatment of Peptic ulcer disease', 'Headache, Diarrhea, Gastrointestinal disturbance', 'Ozotac 25mg Injection, Nicotac 25mg Injection, Aztec 25mg Injection, Lantac 25mg Injection, Monoloc 25mg Injection', FALSE),
('Alex P Syrup', 'RESPIRATORY', NULL, ' Common cold', 'Nausea, Headache, Tachycardia, Palpitations, Dizziness, Fear, Anxiety, Restlessness, Tremors, Weakness, Discomfort when urinating, Insomnia (difficulty in sleeping), Hallucination, Convulsion', 'Adlemef P Syrup, Loract D Syrup, Zovicold Syrup, Kolq-C Plus Syrup, Zylep C Syrup', FALSE),
('Azr Tablet', 'ANTI NEOPLASTICS', 'Immunosuppressant- Purine analogs', ' Prevention of organ rejection in transplant patients, Treatment of Rheumatoid arthritis', 'Decreased white blood cell count, Increased bleeding tendency, Nausea, Infection, Loss of appetite', 'Transimune 50mg Tablet, Azap 50 Tablet, Zesoris-AZ 50mg Tablet, Autorin 50mg Tablet, Azawan Tablet', FALSE),
('Angicam-Beta Tablet', 'CARDIAC', NULL, 'Treatment of Hypertension (high blood pressure)', 'Sleepiness, Headache, Ankle swelling, Flushing (sense of warmth in the face, ears, neck and trunk), Slow heart rate, Palpitations, Nausea, Edema (swelling), Constipation, Tiredness, Cold extremities', 'Biopress AM Tablet, Lupidip-A Tablet, Amlip AT Tablet, Amlovas-AT Tablet, Amdepin-AT Tablet', FALSE),
('Amicobal 10Mg/1500Mcg Tablet', 'NEURO CNS', NULL, ' Neuropathic pain', 'Constipation, Difficulty in urination, Weight gain, Dryness in mouth, Orthostatic hypotension (sudden lowering of blood pressure on standing), Drowsiness, Blurred vision, Increased heart rate', 'Tryptobal Tablet, Mecotrip 10mg/1500mcg Tablet, Joycobal AT 10mg/1500mcg Tablet, Triptorain-MC 10 Tablet', FALSE),
('Actibile 300 Tablet', 'GASTRO INTESTINAL', 'Hepatoprotectives', 'Treatment of Primary biliary cirrhosis, Treatment of Gallbladder stones', 'Abdominal pain, Diarrhea, Hair loss, Itching, Nausea, Rash', 'Ursocad 300 Tablet, Fortibile 300 Tablet, Urdiogem 300 Tablet, Sorbidiol 300 Tablet, Ursomax 300 Tablet', FALSE),
('Ambrolite Levo Syrup', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Nausea, Vomiting, Diarrhea, Upset stomach, Stomach pain, Allergic reaction, Dizziness, Headache, Rash, Hives, Tremors, Palpitations, Muscle cramp, Increased heart rate', 'Solvin LS Syrup, Ambrodil-LX Syrup, Zerotuss XP Syrup, Capex LS Syrup, Broxum LS Syrup', FALSE),
('Amaryl M Forte 2Mg Tablet Pr', 'ANTI DIABETIC', NULL, 'Treatment of Type 2 diabetes mellitus', 'Hypoglycemia (low blood glucose level), Headache, Nausea, Diarrhea, Flatulence', 'Glimiprex MF Forte 2 Tablet PR, Glimestar-M2 Forte Tablet PR, Geminor M2 Forte Tablet PR, Glimisave M2 Forte Tablet PR, Glimisave Max Forte 2 Tablet PR', FALSE),
('Acivir Cream', 'DERMA', 'Antiviral (Non-HIV) drugs', ' Herpes labialis', 'Application site reactions (burning, irritation, itching and redness)', 'Setuvir Cream, Herpesafe Cream, Zoster Cream, Zovistar Cream, Aciherpin Cream', FALSE),
('Azicip 250 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Azikem 250mg Tablet, Fitzee 250 Tablet, Azi Q 250mg Tablet, Azax 250 Tablet, Zerox 250 Tablet', FALSE),
('Algesia Cr 200Mg/20Mg Capsule', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Flatulence, Indigestion, Diarrhea, Constipation', 'Dolostat R 200mg/20mg Capsule, Zelofenac RZ 200mg/20mg Capsule, Anzifen RB 200mg/20mg Capsule, Segonac R 200mg/20mg Capsule, Acriwel R 200mg/20mg Capsule', FALSE),
('Ascoril Expectorant', 'RESPIRATORY', NULL, ' Cough', 'Nausea, Vomiting, Diarrhea, Stomach pain, Indigestion, Bloating, Dizziness, Headache, Sweating, Rash, Hives, Muscle cramp, Tremors, Increased heart rate, Palpitations', 'Brorex Plus Expectorant', FALSE),
('Atorva 80 Tablet', 'CARDIAC', 'HMG CoA inhibitors (statins)', ' High cholesterol, Prevention of Heart attack', 'Dyspepsia, Abdominal pain, Indigestion, Diarrhea, Joint pain, Nasopharyngitis (inflammation of the throat and nasal passages), Nausea, Pain in extremities, Urinary tract infection, Abnormal liver function tests', 'Atorsave 80 Tablet, Jubicad 80mg Tablet, Statix 80mg Tablet, Dispitor 80mg Tablet, Lipisafe 80mg Tablet', FALSE),
('Acitrom 4 Tablet', 'CARDIAC', 'Vitamin K antagonists', 'Treatment and prevention of Blood clots', 'Hemorrhage', 'Nicoz 4mg Tablet, Acimalone 4 Tablet, Nistrom 4mg Tablet, Acethromb 4mg Tablet, Cenorol 4mg Tablet', FALSE),
('Alsita 100Mg Tablet', 'ANTI DIABETIC', 'DPP-4 inhibitors', 'Treatment of Type 2 diabetes mellitus', 'Nasopharyngitis (inflammation of the throat and nasal passages), Headache, Hypoglycemia (low blood glucose level), Conjunctivitis, Cough, Vomiting, Diarrhea', 'Sitabite 100mg Tablet, Sita OD 100mg Tablet, Sitanorm 100mg Tablet, Suitglip 100 Tablet, Istavel 100mg Tablet', FALSE),
('Amnurite  5 Mg/1500 Mcg Tablet', 'NEURO CNS', NULL, ' Neuropathic pain', 'Constipation, Difficulty in urination, Weight gain, Dryness in mouth, Orthostatic hypotension (sudden lowering of blood pressure on standing), Drowsiness, Blurred vision, Increased heart rate', 'Amitop M 5mg/1500mcg Tablet, Amitop M 5 Tablet', FALSE),
('Airz Capsule', 'RESPIRATORY', 'Anticholinergic - Anaesthesia', ' Chronic obstructive pulmonary disease (COPD),  General Anaesthesia,  Peptic ulcer disease', 'Runny nose, Sore throat, Upper respiratory tract infection', NULL, FALSE),
('Asomex 5 Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain), Prevention of Heart attack, Prevention of Stroke', 'Ankle swelling, Dizziness, Fatigue, Flushing (sense of warmth in the face, ears, neck and trunk), Headache, Palpitations, Abdominal pain, Muscle cramp, Nausea, Sleepiness, Visual disturbance, Dyspepsia, Breathlessness, Change in bowel habits', 'S-Amcard 5 Tablet, Amlovas S 5mg Tablet, S-Amleod 5 Tablet, Esamlovin 5mg Tablet, S-Amlode 5mg Tablet', FALSE),
('Axcer  90Mg Tablet', 'BLOOD RELATED', 'P2Y12 inhibitors (ADP receptor)', ' Prevention of heart attack and stroke', 'Bleeding, Breathlessness', 'Tikacad 90 Tablet, Brigrel Tablet, Xygrel 90 Tablet, Ticastro 90 Tablet, Ticavic 90 Tablet', FALSE),
('Anaspas Tablet', 'GASTRO INTESTINAL', NULL, ' Abdominal cramp', 'Nausea, Vomiting, Heartburn, Stomach pain, Indigestion, Loss of appetite, Diarrhea', 'Dicloran Spas Tablet, NEOFORTAN D TABLET, Avapar Tablet, Spasmonorm Tablet', FALSE),
('Ascabiol Emulsion', 'DERMA', NULL, ' Scabies', 'Application site reactions (burning, irritation, itching and redness), Dry skin', 'Gamanom Emulsion, Hexab Emulsion', FALSE),
('Addwize 10Mg Tablet', 'NEURO CNS', 'Sympthatomimmetics-ADHD', ' Attention deficit hyperactivity disorder (ADHD)', 'Headache, Insomnia (difficulty in sleeping), Abdominal pain, Nervousness', 'Meth OD 10mg Tablet, Inspiral 10mg Tablet, Ritazral Hynidate 10mg Tablet, Mdet 10mg Tablet', TRUE),
('Ascoril Plus Expectorant', 'RESPIRATORY', NULL, 'Treatment of Cough', 'Nausea, Indigestion, Bloating, Vomiting, Diarrhea, Stomach pain, Dizziness, Headache, Sweating, Skin rash, Hives, Tremors, Increased heart rate, Palpitations', 'Megaril Expectorant, Pulmo Rest S Expectorant, Respidac TBG Expectorant, Pedicute-A Expectorant, Sudin-EX Expectorant', FALSE),
('Amlong 10 Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain)', 'Headache, Fatigue, Nausea, Abdominal pain, Sleepiness', 'Aginal 10mg Tablet, Amodep 10mg Tablet, Lupidip 10mg Tablet, Amlokind 10mg Tablet, Amcard 10 Tablet', FALSE),
('Abd Plus Tablet', 'ANTI INFECTIVES', NULL, 'Treatment of Worm infections', 'Nausea, Vomiting, Diarrhea, Loss of appetite, Increased liver enzymes, Itching, Dizziness, Swelling of lymph nodes', 'Revzole Plus 6mg/400mg Tablet, Wellbend Plus 6mg/400mg Tablet, Cezole Plus 6mg/400mg Tablet, Al Won Plus 6mg/400mg Tablet, Wormtix 6mg/400mg Tablet', FALSE),
('Allercet-M Tablet', 'RESPIRATORY', NULL, 'Treatment of Sneezing and runny nose due to allergies, Treatment of Hay fever, Treatment of Allergic skin conditions', 'Nausea, Diarrhea, Dryness in mouth, Fatigue, Headache, Skin rash, Sleepiness, Vomiting', 'Montina-L Tablet, Lecope-M Tablet, Monticope Tablet, Levocet M Tablet, Ronycold-M Tablet', FALSE);

INSERT INTO medicines (name, therapeutic_class, action_class, uses, side_effects, substitutes, habit_forming) VALUES
('Augpen -Ds Suspension', 'ANTI INFECTIVES', NULL, 'Treatment of Resistant Tuberculosis (TB), Treatment of Bacterial infections', 'Nausea, Vomiting, Abdominal pain, Diarrhea, Allergy, Skin rash', 'Moxclav BD DS 457mg Suspension, Zoxil CV 400mg/5ml/57mg/5ml Suspension, Rzcv Forte Suspension, Princiclav Suspension, Addclav Forte Suspension', FALSE),
('Althrocin Liquid', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Pertussis, Treatment of Diphtheria, Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea, Allergy', 'Erocyn 125mg Oral Suspension', FALSE),
('Atocor 10 Tablet', 'CARDIAC', 'HMG CoA inhibitors (statins)', ' High cholesterol, Prevention of Heart attack', 'Dyspepsia, Abdominal pain, Indigestion, Diarrhea, Joint pain, Nasopharyngitis (inflammation of the throat and nasal passages), Nausea, Pain in extremities, Urinary tract infection, Abnormal liver function tests', 'Atorast 10mg Tablet, Zivast 10 Tablet, Storvas 10 Tablet, Tonact 10 Tablet, Atorlip 10 Tablet', FALSE),
('Augpen 625 Bid Tablet', 'ANTI INFECTIVES', NULL, 'Treatment of Bacterial infections', 'Vomiting, Nausea, Diarrhea', 'Penciclav 500 mg/125 mg Tablet, Moxikind-CV 625 Tablet, Moxiforce-CV 625 Tablet, Fightox 625 Tablet, Novamox CV 625mg Tablet', FALSE),
('Atchol-F Tablet', 'CARDIAC', NULL, 'Treatment of High cholesterol, Prevention of Heart attack', 'Nausea, Stomach pain, Constipation, Flatulence, Headache, Muscle pain, Increased liver enzymes, Increased glucose level in blood', 'Ozovas-F  Tablet, Orvas-FT Tablet, Lipikind-F Tablet, Zivast-F Tablet, Mactor F Tablet', FALSE),
('Alensol-D Tablet', 'PAIN ANALGESICS', NULL, ' Osteoporosis', 'Headache, Musculoskeletal (bone, muscle or joint) pain, Back pain, Indigestion, Diarrhea, Heartburn', 'Fosabest Tablet, Goldcal Alen 70mg/5600IU Tablet, Forjet Plus Tablet, Devbone D 70mg/5600IU Tablet, Indibon-D70 Tablet', FALSE),
('Arbitel-Trio 25 Tablet Er', 'CARDIAC', NULL, ' Hypertension (high blood pressure)', 'Nausea, Taste change, Constipation, Diarrhea, Headache, Dizziness, Weakness, Ankle swelling, Flushing (sense of warmth in the face, ears, neck and trunk), Edema (swelling), Increased potassium level in blood, Slow heart rate, Numbness of extremity, Cold extremities, Decreased blood pressure', 'Teldawn LNB 10mg/25mg/40mg Tablet ER, Cardexa 10mg/25mg/40mg Tablet ER, Metolar Trio 25 Tablet ER, Telma LNB 10mg/25mg/40mg Tablet ER, Met XL Trio 25 Tablet', FALSE),
('Acivir Eye Ointment', 'OPHTHAL', 'Antiviral (Non-HIV) drugs', 'Treatment of Eye infections by Herpes simplex virus', 'Eye redness, Stinging sensation', 'Zovirax Eye Ointment, Yavir Eye Ointment, Virinox Eye Ointment, Eyevir Eye Ointment, L Vir 3% Eye Ointment', FALSE),
('Aceclo Tablet', 'PAIN ANALGESICS', 'NSAID''s- Non-Selective COX 1&2 Inhibitors (acetic acid)', ' Pain relief', 'Vomiting, Stomach pain/epigastric pain, Nausea, Indigestion, Diarrhea, Heartburn, Loss of appetite', 'Topnac 100mg Tablet, Topflam 100mg Tablet, Acicloflex 100mg Tablet, Acenal 100mg Tablet, Safronac 100mg Tablet', FALSE),
('Actrapid 100 Iu/Ml Flexpen', 'ANTI DIABETIC', 'Human insulin-  short acting', ' Diabetes', 'Hypoglycemia (low blood glucose level), Weight gain, Edema (swelling), Injection site reactions (pain, swelling, redness)', 'Wosulin-R DispoPen, Lupisulin R 100IU/ml Cartridge, Insuman Rapid 100IU/ml Solution for Injection, Actrapid HM 100IU/ml Penfill, Actrapid 100IU/ml Solution for Injection', FALSE),
('Amitone 25Mg Tablet', 'NEURO CNS', 'Tricyclic antidepressants', 'Treatment of Depression,  Neuropathic pain, Treatment of Migraine', 'Constipation, Dryness in mouth, Orthostatic hypotension (sudden lowering of blood pressure on standing), Weight gain, Aggressive behavior, Nasal congestion (stuffy nose), Sleepiness, Dizziness, Headache, Decreased libido, Nausea, Fatigue, Confusion, Tremors, Speech disorder, Palpitations, Taste change, Paresthesia (tingling or pricking sensation), Abnormality of voluntary movements, Loss of accommodation, Atrioventricular block, Micturition disorders, Erectile dysfunction, Abnormal ECG, Decreased sodium level in blood', 'Amidep 25mg Tablet, Amitril 25mg Tablet, Amitar 25mg Tablet, Trilin 25mg Tablet, Latilin 25mg Tablet', FALSE),
('Anafortan Syrup', 'GASTRO INTESTINAL', NULL, 'Treatment of Abdominal pain', 'Dryness in mouth, Constipation, Blurred vision, Increased heart rate', NULL, FALSE),
('Acera-D Capsule Sr', 'GASTRO INTESTINAL', NULL, 'Treatment of Gastroesophageal reflux disease (Acid reflux), Treatment of Peptic ulcer disease', 'Diarrhea, Stomach pain, Dryness in mouth, Headache, Dizziness, Flatulence, Weakness, Flu-like symptoms', 'Pepcia-D Capsule SR, Rabega D 30mg/20mg Capsule SR, Rabekind-DSR Capsule, Rzole DSR Capsule, Rabezol DSR  Capsule', FALSE),
('Aerodil Sf Expectorant', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Excessive salivation, Fatigue, Paresthesia (tingling or pricking sensation), Stomach discomfort, Arrhythmia (irregular heartbeats), Nausea, Vomiting, Diarrhea, Dizziness, Headache, Rash, Tremors, Increased heart rate, Indigestion, Bloating, Upper abdominal pain, Urticaria, Itching, Sweating, Changes in serum aminotransferase levels', 'Asphyllin Expectorant, Tudex AM Expectorant, Zyrex Expectorant, Tusbex Expectorant, X Par A Expectorant', FALSE),
('Aculip H 12.5 Mg/5 Mg Tablet', 'NEURO CNS', NULL, 'Treatment of Depression', 'Constipation, Difficulty in urination, Weight gain, Confusion, Orthostatic hypotension (sudden lowering of blood pressure on standing), Tiredness, Blurred vision, Dryness in mouth, Increased heart rate, Uncoordinated body movements, Depression, Memory impairment', 'Trixide-H Tablet, Emotrip 12.5 mg/5 mg Tablet, Aculip H 12.5mg/5mg Tablet, Trixide 12.5 mg/5 mg Tablet, Kimitrip 12.5mg/5mg Tablet', TRUE),
('Aztolet  20 Tablet', 'CARDIAC', NULL, ' Heart attack prevention and high cholesterol', 'Stomach pain, Diarrhea, Indigestion, Constipation, Headache, Dizziness, Muscle pain, Weakness, Increased glucose level in blood, Increased liver enzymes', 'Asitor C 20mg/75mg Tablet, Clopica AV 20mg/75mg Tablet, Clopigard CV 20mg/75mg Tablet, Genericart Atorvastatin+Clopidogrel 20mg/75mg Tablet, Levitor CV 20mg/75mg Tablet', FALSE),
('Amlopin 5 Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain)', 'Headache, Fatigue, Nausea, Abdominal pain, Sleepiness', 'Amset 5mg Tablet, Amlip 5 Tablet, Avacard 5mg Tablet, Amcard 5 Tablet, Amlong Tablet', FALSE),
('Arimidex 1Mg Tablet', 'ANTI NEOPLASTICS', 'Aromatase inhibitor', ' Breast cancer', 'Hot flashes, Nausea, Osteoporosis, Skin rash, Weakness', 'Aromita Tablet, Femistra Tablet, Anastronat 1mg Tablet, Anastronat 1mg Tablet, Femitraz Tablet', FALSE),
('Alzil-M 5 Tablet', 'NEURO CNS', NULL, ' Alzheimer''s disease', 'Nausea, Vomiting, Loss of appetite, Diarrhea, Headache, Dizziness, Bleeding under the skin', 'DavaIndia Donepezil+Memantine 5mg/5mg Tablet, Denjil-Plus Tablet, Depzil Plus 5mg/5mg Tablet, Larentine D 5mg/5mg Tablet, Talimem 5 Tablet', FALSE),
('Acuvert Tablet', 'GASTRO INTESTINAL', 'Dopamine (D2) receptor antagonist- Prochlorperazine', 'Treatment of Vertigo, Treatment of Nausea, Treatment of Vomiting, Treatment of Migraine, Treatment of Short term anxiety', 'Drowsiness, Orthostatic hypotension (sudden lowering of blood pressure on standing)', 'Protil 5mg Tablet, Vestil 5mg Tablet, Nurotil 5mg Tablet, Nausetil 5mg Tablet, Navtil 5mg Tablet', FALSE),
('Alciflox 500Mg Tablet', 'GASTRO INTESTINAL', 'Quinolones/ Fluroquinolones', 'Treatment of Bacterial infections', 'Headache, Dizziness, Gastrointestinal disorder, Joint pain, Urticaria', 'Wocipflo 500mg Tablet, Strox 500mg Tablet, Ciprodac 500 Tablet, Cifran OD 500mg Tablet, Ciprowin 500mg Tablet', FALSE),
('Azax 250 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Azicip 250 Tablet, Azikem 250mg Tablet, Fitzee 250 Tablet, Azi Q 250mg Tablet, Zerox 250 Tablet', FALSE),
('Aceclo Spas Tablet', 'GASTRO INTESTINAL', NULL, 'Treatment of Abdominal pain', 'Diarrhea, Nausea, Vomiting, Dryness in mouth, Dizziness, Vertigo, Insomnia (difficulty in sleeping), Hypotension (low blood pressure), Fast heart rate, Sweating, Constipation, Indigestion, Abdominal pain, Increased liver enzymes', 'Spastone-RM Tablet, Albiflam D 80mg/100mg Tablet, Ricnac DV 80mg/100mg Tablet, Fenalin D 80mg/100mg Tablet, Derot A 80mg/100mg Tablet', FALSE),
('Asthakind-Ls Drop', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Nausea, Vomiting, Diarrhea, Upset stomach, Stomach pain, Allergic reaction, Dizziness, Headache, Rash, Hives, Tremors, Palpitations, Muscle cramp, Increased heart rate', NULL, FALSE),
('Ascabiol Emulsion', 'DERMA', NULL, ' Scabies', 'Application site reactions (burning, irritation, itching and redness), Dry skin', 'Gamanom Emulsion, Hexab Emulsion', FALSE),
('Alphadol 0.25Mcg Capsule', 'VITAMINS MINERALS NUTRIENTS', 'Vitamins', 'Treatment of Vitamin D deficiency', 'Rash, Itching, Abdominal pain, Increased calcium level in blood, Increased calcium in urine, Increased phosphate level in blood', 'Vitalpha Soft Gelatin Capsule, Alphadol-C Soft Gelatin Capsule', FALSE),
('Alex Cough Lozenges Sugar Free', 'RESPIRATORY', 'Cough suppressants', ' Dry cough', 'Sleepiness, Dizziness, Confusion, Nausea', 'CHERICOF 5MG LOZENGES, Tossex D 5mg Lozenges', FALSE),
('Arip Mt 10 Tablet', 'NEURO CNS', 'Atypical Antipsychotics', ' Schizophrenia,  Mania', 'Akathisia (inability to stay still), Anxiety, Blurred vision, Constipation, Dizziness, Fatigue, Headache, Increased saliva production, Indigestion, Insomnia (difficulty in sleeping), Nausea, Parkinsonism, Restlessness, Sleepiness, Tremors, Vomiting', 'Apiz 10mg Tablet, Aripiren 10mg Tablet, Ripramat 10 Tablet, Rizotal 10mg Tablet, Ariday 10 Tablet', FALSE),
('Anabel Liquid Gel', 'STOMATOLOGICALS', NULL, 'Treatment of Mouth ulcers', 'No common side effects seen', 'Ulsore Gel, Ulcerfree Gel, Mugel Freshora Gel, Orogard SG Gel, Mosiba Gel', FALSE),
('Aricep 5 Tablet', 'NEURO CNS', 'Cholinesterase inhibitors - Alzheimer''s disease', ' Alzheimer''s disease', 'Nausea, Diarrhea, Insomnia (difficulty in sleeping), Vomiting, Muscle cramp, Fatigue, Weight loss', 'DavaIndia Donepezil 5mg Tablet, Demenza 5mg Tablet, Dnp 5mg Tablet, Gigapezil 5mg Tablet, Depzil 5mg Tablet', FALSE),
('Amlosafe-At Tablet', 'CARDIAC', NULL, 'Treatment of Hypertension (high blood pressure)', 'Sleepiness, Headache, Ankle swelling, Flushing (sense of warmth in the face, ears, neck and trunk), Slow heart rate, Palpitations, Nausea, Edema (swelling), Constipation, Tiredness, Cold extremities', 'Biopress AM Tablet, Lupidip-A Tablet, Amlip AT Tablet, Amlovas-AT Tablet, Amdepin-AT Tablet', FALSE),
('Aceclo Sr Tablet', 'PAIN ANALGESICS', 'NSAID''s- Non-Selective COX 1&2 Inhibitors (acetic acid)', ' Pain relief', 'Dizziness, Indigestion, Nausea, Abdominal pain, Increased liver enzymes', 'Algic 200mg Tablet SR, Topnac 200mg Tablet SR, Kindac 200mg Tablet SR, Ultranac 200mg Tablet SR, Bignac 200mg Tablet SR', FALSE),
('Azopt Opthalmic Suspension', 'OPHTHAL', 'Carbonic anhydrase inhibitor', ' Glaucoma,  Ocular hypertension', 'Blurred vision, Bitter taste', 'Brinzemic Eye Drop, Bridic 1% Eye Drop, Brinzodoc 1% Eye Drop', FALSE),
('Amitop 10 Tablet', 'NEURO CNS', 'Tricyclic antidepressants', 'Treatment of Depression,  Neuropathic pain, Treatment of Migraine', 'Constipation, Dryness in mouth, Orthostatic hypotension (sudden lowering of blood pressure on standing), Weight gain, Aggressive behavior, Nasal congestion (stuffy nose), Sleepiness, Dizziness, Headache, Decreased libido, Nausea, Fatigue, Confusion, Tremors, Speech disorder, Palpitations, Taste change, Paresthesia (tingling or pricking sensation), Abnormality of voluntary movements, Loss of accommodation, Atrioventricular block, Micturition disorders, Erectile dysfunction, Abnormal ECG, Decreased sodium level in blood', 'Triptop 10mg Tablet, Relidep 10mg Tablet, Amitone 10mg Tablet, Tryp 10mg Tablet, Amitril 10mg Tablet', FALSE),
('Ambulax M Tablet', 'NEURO CNS', NULL, ' Anxiety disorder', 'Confusion, Drowsiness, Memory impairment, Slow heart rate, Tiredness, Uncoordinated body movements, Nightmares, Cold extremities', 'Anzal Plus -H 0.25mg/10mg Tablet, Azox P 0.25mg/10mg Tablet, Tensyn AZ M 0.25 mg/10 mg Tablet, Biozolam Plus 0.25 mg/10 mg Tablet, Zepro 0.25mg/10mg Tablet', TRUE),
('Alcipro 500Mg Tablet', 'GASTRO INTESTINAL', 'Quinolones/ Fluroquinolones', 'Treatment of Bacterial infections', 'Headache, Dizziness, Gastrointestinal disorder, Joint pain, Urticaria', 'Wocipflo 500mg Tablet, Strox 500mg Tablet, Ciprodac 500 Tablet, Alciflox 500mg Tablet, Cifran OD 500mg Tablet', FALSE),
('Assurans Tablet', 'SEX STIMULANTS REJUVENATORS', 'Phosphodiesterase-V inhibitors', 'Treatment of Erectile dysfunction', 'Flushing (sense of warmth in the face, ears, neck and trunk), Headache, Stiffness, Nosebleeds, Blurred vision, Indigestion, Muscle pain, Upset stomach, Rash', 'Sildaflow 20mg Tablet, Pulmoday 20mg Tablet, PAH 20 Tablet, Esylnafil 20mg Tablet, Penegra Pah Tablet', FALSE),
('Augpen Lb 625 Tablet', 'ANTI INFECTIVES', NULL, ' Bacterial infections', 'Nausea, Diarrhea, Vomiting, Flatulence, Rash, Allergic reaction', 'Nishclav 625 LB Tablet, Rzcv LB 500mg/125mg Tablet, Nexclav LB 500mg/125mg Tablet, Moxcid-LB 625 Tablet, Moxylik CV 500mg/125mg Tablet', FALSE),
('Alkaliser Syrup', 'UROLOGY', 'Uricosuric agent-gout', 'Treatment of Gout, Treatment of Kidney stone', 'Stomach pain, Tiredness, Diarrhea, Nausea, Vomiting, Frequent urge to urinate', 'Alkapen Syrup, Alkatrol Syrup, Uriflame Syrup, Acitrol Syrup, Intalka Syrup', FALSE),
('Aquaviron 40Mg Capsule', 'SEX STIMULANTS REJUVENATORS', 'Androgens', 'Treatment of Male hypogonadism', 'Diarrhea, Stomach discomfort, Increased sweating, Injection site reactions (pain, swelling, redness), Acne, Voice change, Breast enlargement in male', 'Testoki 40mg Capsule, Nuvir 40mg Capsule, Andriol 40mg Capsule, Testonova 40mg Capsule, Androsar 40mg Capsule', FALSE),
('Angiwell 2.6Mg Tablet', 'CARDIAC', 'NO Donors', 'Treatment of Angina (heart-related chest pain)', 'Blurred vision, Decreased blood pressure, Dizziness, Headache, Increased heart rate, Lightheadedness, Paresthesia (tingling or pricking sensation)', 'Glyin 2.6mg Tablet, Corcont 2.6mg Tablet, Nitrobid 2.6mg Tablet, Iskem GTN 2.6mg Tablet, Nitrospan 2.6mg Tablet', FALSE),
('Anaflam Th  4  Tablet', 'PAIN ANALGESICS', NULL, 'Treatment of Muscular pain', 'Nausea, Vomiting, Heartburn, Stomach pain, Diarrhea, Loss of appetite, Dryness in mouth', 'Thioford AP Tablet, Bakwel-AP Tablet, Fense TH Tablet, Thio-Seradic Tablet, Triactin 4 Tablet', FALSE),
('Alzil 5 Tablet', 'NEURO CNS', 'Cholinesterase inhibitors - Alzheimer''s disease', ' Alzheimer''s disease', 'Nausea, Diarrhea, Insomnia (difficulty in sleeping), Vomiting, Muscle cramp, Fatigue, Weight loss', 'DavaIndia Donepezil 5mg Tablet, Demenza 5mg Tablet, Dnp 5mg Tablet, Gigapezil 5mg Tablet, Depzil 5mg Tablet', FALSE),
('Amlo 5Mg Tablet', 'CARDIAC', 'Calcium channel blockers- Dihydropyridines (DHP)', 'Treatment of Hypertension (high blood pressure), Prevention of Angina (heart-related chest pain)', 'Headache, Fatigue, Nausea, Abdominal pain, Sleepiness', 'Amset 5mg Tablet, Amlip 5 Tablet, Avacard 5mg Tablet, Amcard 5 Tablet, Amlong Tablet', FALSE),
('Asthalin Plus Expectorant', 'RESPIRATORY', NULL, 'Treatment of Cough with mucus', 'Nausea, Vomiting, Diarrhea, Upset stomach, Stomach pain, Allergic reaction, Dizziness, Headache, Rash, Hives, Tremors, Palpitations, Muscle cramp, Increased heart rate', 'Bronkolyte Levo PD Syrup, Nakuf LS Syrup, Cleartuss LS Syrup, Chericof-LS Junior Syrup, Ventiphylline LS Junior Syrup', FALSE),
('Ascabiol Emulsion', 'DERMA', NULL, ' Scabies', 'Application site reactions (burning, irritation, itching and redness), Dry skin', 'Gamanom Emulsion, Hexab Emulsion', FALSE),
('Amitone Plus Tablet', 'NEURO CNS', NULL, 'Treatment of Depression', 'Constipation, Difficulty in urination, Weight gain, Confusion, Orthostatic hypotension (sudden lowering of blood pressure on standing), Tiredness, Blurred vision, Dryness in mouth, Increased heart rate, Uncoordinated body movements, Depression, Memory impairment', 'Trixide-H Tablet, Emotrip 12.5 mg/5 mg Tablet, Aculip H 12.5mg/5mg Tablet, Trixide 12.5 mg/5 mg Tablet, Kimitrip 12.5mg/5mg Tablet', TRUE),
('Akt 2 Tablet', 'ANTI INFECTIVES', NULL, 'Treatment of Tuberculosis (TB)', 'Dark colored urine, Rash, Vomiting, Jaundice, Fever, Increased liver enzymes, Nausea, Peripheral neuropathy (tingling and numbness of feet and hand)', 'Rizide 450 mg/300 mg Tablet, Rifact Kid 450mg/300mg Tablet, Wokex 450mg/300mg Tablet, Coxwin ZH 450 mg/300 mg Tablet, Rifanex 450mg/300mg Tablet', FALSE),
('Alex Plus Paediatric Oral Drops', 'RESPIRATORY', NULL, 'Treatment of Common cold', 'Vomiting, Headache, Restlessness, Anxiety, Dizziness, Tremors, Pale skin, High blood pressure, Seizure, Cerebral hemorrhage, Palpitations, Paresthesia (tingling or pricking sensation), Abdominal pain, Allergic reaction, Decreased appetite, Blurred vision, Dry nose, Dry throat, Excitement, Rash', 'Monkuff Oral Drops, Coldsoft Oral Drops, Zukamin Oral Drops, Coldest Oral Drops, Avnac Oral Drops', FALSE),
('Antacid Tablet', 'GASTRO INTESTINAL', NULL, ' Acidity,  Stomach ulcers,  Bloating', 'Constipation, Diarrhea', 'Riogel S Tablet', FALSE),
('Apresol Tablet', 'CARDIAC', 'Potassium channel opener', ' Hypertension (high blood pressure), Treatment of Heart failure', 'Diarrhea, Headache, Increased heart rate, Loss of appetite, Nausea, Palpitations, Vomiting', 'Aprilife 25mg Tablet, Nepresol 25mg Tablet', FALSE),
('Atchol 40 Tablet', 'CARDIAC', 'HMG CoA inhibitors (statins)', ' High cholesterol, Prevention of Heart attack', 'Dyspepsia, Abdominal pain, Indigestion, Diarrhea, Joint pain, Nasopharyngitis (inflammation of the throat and nasal passages), Nausea, Pain in extremities, Urinary tract infection, Abnormal liver function tests', 'Atorless 40mg Tablet, Lipikind 40 Tablet, Mactor 40 Tablet, Atorsave 40 Tablet, Atorvee 40mg Tablet', FALSE),
('Amlong-H Tablet', 'CARDIAC', NULL, ' Hypertension (high blood pressure)', 'Glucose intolerance, Sleepiness, Ankle swelling, Headache, Flushing (sense of warmth in the face, ears, neck and trunk), Tiredness, Palpitations, Nausea, Increased blood uric acid, Decreased potassium level in blood, Altered blood lipid level', 'Amoline H 5mg/12.5mg Tablet, Amvio H 5 mg/12.5 mg Tablet, L Core 5 mg/12.5 mg Tablet, Amlokind-H Tablet, AMLOCAD-H 5MG/12.5MG TABLET', FALSE),
('Airz-Ff Capsule', 'RESPIRATORY', NULL, ' General Anaesthesia,  Peptic ulcer disease', 'Runny nose, Sore throat, Upper respiratory tract infection', NULL, FALSE),
('Arflur 3D Tablet', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Vomiting, Stomach pain, Indigestion, Heartburn, Loss of appetite, Diarrhea', 'Octace Plus Tablet, Anzifen SP Tablet, Mitigate SP Tablet, Petace S 100mg/500mg/15mg Tablet, Kace S 100mg/500mg/15mg Tablet', FALSE),
('Azmarda 200Mg Tablet', 'CARDIAC', NULL, 'Treatment of Heart failure', 'Dizziness, Increased potassium level in blood, Fatigue, Hypotension (low blood pressure)', 'Sacutan 200 Tablet, Sacumada 200 Tablet, Arnicor 200 Tablet, Sacurise 200 Tablet, Arney 200 Tablet', FALSE),
('Amixide 10Mg Tablet', 'NEURO CNS', NULL, 'Treatment of Depression', 'Constipation, Difficulty in urination, Weight gain, Confusion, Orthostatic hypotension (sudden lowering of blood pressure on standing), Tiredness, Blurred vision, Dryness in mouth, Increased heart rate, Uncoordinated body movements, Depression, Memory impairment', 'Trixide 25 mg/10 mg Tablet, Trixide-H 25mg/10mg Tablet, Mytrip Plus Tablet, Amize Forte 25 mg/10 mg Tablet, Amitone Forte 25 mg/10 mg Tablet', TRUE),
('Avomine 25Mg Tablet Md', 'GASTRO INTESTINAL', 'H1 Antihistaminics (First Generation)', 'Treatment of Nausea, Treatment of Vomiting, Treatment of Allergic conditions, Treatment of Motion sickness', 'Unusual production of breast milk in women and men', 'Mexiphen -MD Tablet', FALSE),
('Arpizol 2Mg Tablet', 'NEURO CNS', 'Atypical Antipsychotics', ' Schizophrenia,  Mania', 'Akathisia (inability to stay still), Anxiety, Blurred vision, Constipation, Dizziness, Fatigue, Headache, Increased saliva production, Indigestion, Insomnia (difficulty in sleeping), Nausea, Parkinsonism, Restlessness, Sleepiness, Tremors, Vomiting', 'Asprito 2 Tablet, Aripaso 2mg Tablet, Arip MT 2 Tablet, Apz 2mg Tablet', FALSE),
('Ascodex Cough Syrup', 'RESPIRATORY', NULL, ' Cough', 'Nausea, Indigestion, Bloating, Upset stomach, Diarrhea, Dizziness, Headache, Sweating, Allergic reaction', 'Vistadex Syrup, Aldrex Syrup, Imcuf DMR Syrup, Oldex Syrup, Ascodex DX Syrup', FALSE),
('Aerocort Forte Rotacap', 'RESPIRATORY', NULL, ' Asthma', 'Hoarseness of voice, Headache, Dizziness, Pharyngitis, Vomiting, Bronchitis (inflammation of the airways), Dryness in mouth, Cough, Application site irritation, Nausea, Gastrointestinal motility disorder, Thrush, Throat irritation', NULL, FALSE),
('Af 200 Tablet', 'ANTI INFECTIVES', 'Fungal ergosterol synthesis inhibitor', 'Treatment of Fungal infections', 'Headache, Nausea, Stomach pain', 'Falcon 200mg Tablet, Flow 200mg Tablet, Eselcon 200mg Tablet, Fole 200mg Tablet, Nixican 200 Tablet', FALSE),
('Aquasurge  Eye Drop', 'OPHTHAL', 'Tear substitues', 'Treatment of Dry eyes', 'Eye irritation, Burning eyes, Eye discomfort, Eye itching, Eye pain', 'Wat-R Eye Drop, Just Tears Eye Drop, Takfresh Eye Drop, Misty Eye Drop, Relub Eye Drop', FALSE),
('Atorva Asp 75 Capsule', 'CARDIAC', NULL, 'Treatment of Prevention of heart attack and stroke', 'Abdominal pain, Constipation, Flatulence, Increased liver enzymes, Hepatitis (viral infection of liver), Reye''s syndrome like symptoms', 'Liponorm-Asp Capsule, Zivast ASP 10 Capsule, Atchol-ASP Capsule, Lipicure-AS 75 Capsule, Atorlip-ASP 10 Capsule', FALSE),
('Azivent 500 Tablet', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Zithrocare 500mg Tablet, Azax 500 Tablet, Zady 500 Tablet, Trulimax 500mg Tablet, Azifast 500 Tablet', FALSE),
('Azithral Eye Ointment', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Burning eyes, Vomiting, Nausea, Abdominal pain, Diarrhea', 'Ayzeecon Eye Ointment, Azqure 1% Eye Ointment, Himycin Eye Ointment, Azocin 1% Eye Ointment, Estocin Eye Ointment', FALSE),
('Adtrol Xt Tablet', 'VITAMINS MINERALS NUTRIENTS', NULL, ' Nutritional deficiencies', 'Dryness in mouth, Nausea, Constipation, Abdominal pain, Headache', 'Lumiacal-XT Tablet, Lumiacal-XT Tablet', FALSE),
('Aqualube Eye Drop', 'OPHTHAL', 'Tear substitues', 'Treatment of Dry eyes', 'Eye irritation, Burning eyes, Eye discomfort, Eye itching, Eye pain', 'Wat-R Eye Drop, Just Tears Eye Drop, Takfresh Eye Drop, Misty Eye Drop, Relub Eye Drop', FALSE),
('Antisnake Venom Injection', 'VACCINES', NULL, ' Snake Bite', 'Headache, Nausea, Vomiting, Diarrhea, Stomach pain, Chills, Muscle pain', 'Snake Antivenin Injection, V Asv Injection, Snake Venom Antiserum Injection', FALSE),
('Acrotac 25Mg Capsule', 'DERMA', 'Retinoids- Second generation', ' Psoriasis', 'Dryness in mouth, Skin peeling, Itching, Hair loss, Dry skin, Lip inflammation, Dry eye, Inflammation of the nose', 'Bdace 25mg Capsule, Sentrane 25mg Capsule, Glacitret 25mg Capsule, Acitrin 25mg Capsule, Acitkon 25mg Capsule', FALSE),
('Azathioprine 50Mg Tablet', 'ANTI NEOPLASTICS', 'Immunosuppressant- Purine analogs', ' Prevention of organ rejection in transplant patients, Treatment of Rheumatoid arthritis', 'Decreased white blood cell count, Increased bleeding tendency, Nausea, Infection, Loss of appetite', 'Transimune 50mg Tablet, Azap 50 Tablet, Zesoris-AZ 50mg Tablet, Autorin 50mg Tablet, Azawan Tablet', FALSE),
('Amrolstar Nail Lacquer', 'DERMA', 'Antifungal Others', ' Fungal nail infections', 'Blisters on skin, Nail disorder, Skin irritation, Skin rash, Erythema (skin redness)', 'AM Laqer Nail Lacquer, Amrolmac Nail Lacquer, Fungicros Nail Lacquer, Loceryl Nail Lacquer', FALSE),
('Allercet-M Syrup', 'RESPIRATORY', NULL, 'Treatment of Sneezing and runny nose due to allergies, Treatment of Hay fever, Treatment of Allergic skin conditions', 'Rash, Nausea, Diarrhea, Dryness in mouth, Fatigue, Headache, Skin rash, Sleepiness, Vomiting', 'Montina-L Syrup, 1-AL M Syrup, Montemac-L Syrup, Lasma LC kid Syrup, Romilast L Syrup', FALSE),
('Atchol 10 Tablet', 'CARDIAC', 'HMG CoA inhibitors (statins)', ' High cholesterol, Prevention of Heart attack', 'Dyspepsia, Abdominal pain, Indigestion, Diarrhea, Joint pain, Nasopharyngitis (inflammation of the throat and nasal passages), Nausea, Pain in extremities, Urinary tract infection, Abnormal liver function tests', 'Atorast 10mg Tablet, Zivast 10 Tablet, Storvas 10 Tablet, Tonact 10 Tablet, Atorlip 10 Tablet', FALSE),
('Alphagan Z Ophthalmic Solution', 'OPHTHAL', NULL, 'Treatment of Glaucoma', 'Blurred vision, Drowsiness, Headache, Dryness in mouth, Conjunctivitis, Conjunctival hyperemia, Eye itching, Burning sensation, Follicular conjunctivitis, Allergic reaction in eye, Eyelid inflammation, Photophobia, Corneal erosion, Dry eye, Visual disorder, Dizziness, Taste change, Upper respiratory tract infection, Conjunctival blanching, Gastrointestinal discomfort, Fatigue, Stinging sensation', 'Brimopress-LS Eye Drops, Cibrim Z Eye Drops', FALSE),
('Acutret 10 Capsule', 'DERMA', 'Retinoids- First generation', 'Treatment of Acne', 'Dry skin, Increased liver enzymes, Rash', 'Trato 10mg Soft Gelatin Capsule, Isoden 10mg Soft Gelatin Capsule, Adclin 10mg Soft Gelatin Capsule, Isoway 10 Soft Gelatin Capsule, Mavtron 10mg Soft Gelatin Capsule', FALSE),
('Acnedap Gel', 'ANTI INFECTIVES', 'Anti leprotic', ' Acne', 'Oily skin, Skin peeling, Dry skin, Erythema (skin redness)', 'Acnesone Gel, Acnewar Gel, Pustulex Gel', FALSE),
('Amoxycillin 125Mg Oral Suspension', 'ANTI INFECTIVES', 'Cell wall active agent -Extended spectrum Penicillin', 'Treatment of Peptic ulcer disease, Treatment of Bacterial infections', 'Allergy, Rash, Vomiting, Allergic reaction, Nausea, Diarrhea', 'SYMOXYL ORAL SUSPENSION, Zymox Premix 125mg Oral Suspension, Moxvid Dry Syrup, Opimox Dry Syrup, Novamox Oral Suspension', FALSE),
('Advanced Lcf Kid Expectorant', 'RESPIRATORY', NULL, ' Cough', 'Nausea, Diarrhea, Vomiting, Dizziness, Headache, Rash, Tremors, Increased heart rate, Upper abdominal pain, Urticaria, Itching, Sweating, Changes in serum aminotransferase levels, Bloating, Indigestion', 'T Kuff Syrup, Kofide Syrup, C C Gesic Plus Syrup, Wifi-S Syrup Sugar Free, Respicure Syrup', FALSE),
('Amitryn 10 Tablet', 'NEURO CNS', 'Tricyclic antidepressants', 'Treatment of Depression,  Neuropathic pain, Treatment of Migraine', 'Constipation, Dryness in mouth, Orthostatic hypotension (sudden lowering of blood pressure on standing), Weight gain, Aggressive behavior, Nasal congestion (stuffy nose), Sleepiness, Dizziness, Headache, Decreased libido, Nausea, Fatigue, Confusion, Tremors, Speech disorder, Palpitations, Taste change, Paresthesia (tingling or pricking sensation), Abnormality of voluntary movements, Loss of accommodation, Atrioventricular block, Micturition disorders, Erectile dysfunction, Abnormal ECG, Decreased sodium level in blood', 'Relidep 10mg Tablet, Amitone 10mg Tablet, Tryp 10mg Tablet, Amitril 10mg Tablet, Odep 10mg Tablet', FALSE),
('Amtas-At Tablet', 'CARDIAC', NULL, 'Treatment of Hypertension (high blood pressure)', 'Sleepiness, Headache, Ankle swelling, Flushing (sense of warmth in the face, ears, neck and trunk), Slow heart rate, Palpitations, Nausea, Edema (swelling), Constipation, Tiredness, Cold extremities', 'Biopress AM Tablet, Lupidip-A Tablet, Amlip AT Tablet, Amlovas-AT Tablet, Amdepin-AT Tablet', FALSE),
('Accentrix Solution For Injection', 'OPHTHAL', 'Vascular endothelial growth factor (VEGF) inhibitor for AMD', ' Diabetic eye disease,  Wet age-related macular degeneration,  Macular edema due to retinal vein occlusion', 'Conjunctival hemorrhage, Eye pain, Eye floaters, Increased intraocular pressure, Eye inflammation', NULL, FALSE),
('Arpizol 10 Tablet', 'NEURO CNS', 'Atypical Antipsychotics', ' Schizophrenia,  Mania', 'Akathisia (inability to stay still), Anxiety, Blurred vision, Constipation, Dizziness, Fatigue, Headache, Increased saliva production, Indigestion, Insomnia (difficulty in sleeping), Nausea, Parkinsonism, Restlessness, Sleepiness, Tremors, Vomiting', 'Aripiren 10mg Tablet, Ripramat 10 Tablet, Rizotal 10mg Tablet, Arip MT 10 Tablet, Ariday 10 Tablet', FALSE),
('Alkasol Oral Solution', 'UROLOGY', 'Uricosuric agent-gout', 'Treatment of Gout, Treatment of Kidney stone', 'Stomach pain, Tiredness, Diarrhea, Nausea, Vomiting, Frequent urge to urinate', 'Uridol Oral Solution', FALSE),
('Aldactone 100 Tablet', 'CARDIAC', 'Potassium- sparing Diuretics', ' Hypertension (high blood pressure),  Edema,  Low potassium,  Heart failure', 'Nausea, Vomiting, Leg cramps, Dizziness, Drowsiness, Confusion, Breast enlargement in male, Increased creatinine level in blood', 'Lactone 100mg Tablet, SPILACTONE 100 MG TABLET, Silectone 100 Tablet, Edeflow 100 Tablet, Cglactone 100mg Tablet', FALSE),
('Aztogold 20 Capsule', 'CARDIAC', NULL, 'Prevention of Heart attack', 'Increased bleeding tendency, Abdominal pain, Indigestion, Bruise, Nosebleeds, Gastrointestinal bleeding, Diarrhea', 'Avas Gold 75mg/20mg/75mg Capsule, Lipitab Gold 20 Capsule, Atorfit CV Gold 20 Capsule, Lipikind-Plus 20 Capsule, Atorva Gold 20 Capsule', FALSE),
('Addna Tablet', 'RESPIRATORY', 'Crystalloids', ' Short term fluid replacement after trauma', 'Nausea, Vomiting, Stomach pain, Peripheral edema', 'Acusalt 1gm Tablet', FALSE),
('Amtas-M 50 Tablet Pr', 'CARDIAC', NULL, 'Treatment of Hypertension (high blood pressure)', 'Nausea, Slow heart rate, Abdominal pain, Dizziness, Fatigue, Sleepiness, Ankle swelling, Constipation, Edema (swelling), Flushing (sense of warmth in the face, ears, neck and trunk), Palpitations, Headache, Vomiting, Visual disturbance, Orthostatic hypotension (sudden lowering of blood pressure on standing), Breathlessness, Muscle cramp', 'Gudpres-AM 50 Tablet PR, Protol-AM Tablet PR, Amlodac M Tablet PR, Amlopin-M Tablet PR, Amlovas XM  5/50 Tablet PR', FALSE),
('Akilos-P Tablet', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Vomiting, Stomach pain/epigastric pain, Loss of appetite, Heartburn, Diarrhea', 'Xtra P 100 mg/500 mg Tablet, Jetace 100 mg/500 mg Tablet, Acebloc P 100 mg/500 mg Tablet, Icobit P 100 mg/500 mg Tablet, Aclomp P 100 mg/500 mg Tablet', FALSE),
('Avas Cv 10 Capsule', 'CARDIAC', NULL, ' Heart attack prevention and high cholesterol', 'Stomach pain, Diarrhea, Indigestion, Constipation, Headache, Dizziness, Muscle pain, Weakness, Increased glucose level in blood, Increased liver enzymes', 'Lipikind CV 10mg/75mg Capsule, Starclop-AV 10 Capsule, Atchol CV Capsule, Astin CV 10 Capsule, Lipitab CV 10mg/75mg Capsule', FALSE),
('Actilyse 50Mg Injection', 'CARDIAC', 'Plasminogen Activators- Thrombolytics', 'Treatment of Heart attack, Treatment of Ischemic stroke, Treatment of Pulmonary embolism', 'Bleeding, Nausea, Vomiting, Confusion', NULL, FALSE),
('Acceclowoc-Sp Tablet', 'PAIN ANALGESICS', NULL, ' Pain relief', 'Nausea, Vomiting, Stomach pain, Indigestion, Heartburn, Loss of appetite, Diarrhea', 'Asozen SR Plus 100mg/325mg/10mg Tablet, Accept-SP Tablet, Combifenac SP 100mg/325mg/10mg Tablet, Aceloflam SP Tablet, Parofen-S Tablet', FALSE),
('Amodep At Tablet', 'CARDIAC', NULL, 'Treatment of Hypertension (high blood pressure)', 'Sleepiness, Headache, Ankle swelling, Flushing (sense of warmth in the face, ears, neck and trunk), Slow heart rate, Palpitations, Nausea, Edema (swelling), Constipation, Tiredness, Cold extremities', 'Biopress AM Tablet, Lupidip-A Tablet, Amlip AT Tablet, Amlovas-AT Tablet, Amdepin-AT Tablet', FALSE),
('Amlopres At 25 Tablet', 'CARDIAC', NULL, 'Treatment of Hypertension (high blood pressure)', 'Sleepiness, Headache, Ankle swelling, Flushing (sense of warmth in the face, ears, neck and trunk), Slow heart rate, Palpitations, Nausea, Edema (swelling), Constipation, Tiredness, Cold extremities', 'Betacard-AM 5mg/25mg Tablet, DavaIndia Amlodipine+Atenolol 5mg/25mg Tablet, Numlo-AT 5mg/25mg Tablet, Amlokos AT 5mg/25mg Tablet, Dipinol 5 mg/25 mg Tablet', FALSE),
('Acular Ls Ophthalmic Solution', 'OPHTHAL', 'NSAID''s- Non-Selective COX 1&2 Inhibitors (acetic acid)', ' Post-operative eye pain and inflammation', 'Burning sensation, Stinging sensation', 'Ketsenz Eye Drop, Ketorocin-LS Eye Drop, Ketsenz LS Eye Drop', FALSE),
('Anxipan Capsule', 'NEURO CNS', NULL, ' Acidity,  Heartburn,  Anxiety', 'Nausea, Diarrhea, Constipation, Stomach pain, Flatulence, Weight gain, Sedation, Difficulty in urination, Orthostatic hypotension (sudden lowering of blood pressure on standing), Blurred vision, Slow heart rate', NULL, FALSE),
('Advent 91.4Mg Drops Tangy Orange', 'ANTI INFECTIVES', NULL, 'Treatment of Resistant Tuberculosis (TB), Treatment of Bacterial infections', 'Nausea, Vomiting, Abdominal pain, Diarrhea, Allergy, Skin rash', 'Slox Oral Drops, Doloxy CV Oral Drops, Clavmox Oral Drops, Garclav Oral Drops, Senclav Oral Drops', FALSE),
('Azee Xl 200Mg Dry Syrup Peppermint', 'ANTI INFECTIVES', 'Macrolides', 'Treatment of Bacterial infections', 'Vomiting, Nausea, Abdominal pain, Diarrhea', 'Azitru 200mg/5ml Dry Syrup, Zithromin 200mg Dry Syrup, Azenas 200mg/5ml Dry Syrup, Aziclub 200mg Dry Syrup, Azithron 200mg Dry Syrup', FALSE),
('Abevia 100 Capsule', 'RESPIRATORY', 'Theophylline & its derivatives', ' Chronic obstructive pulmonary disease (COPD)', 'Nausea, Headache, Vomiting, Upset stomach, Restlessness', 'Broncocet ACB Capsule, Broncofil 100mg Capsule, Bronet 100mg Capsule, Axeldox 100 Capsule, Ambrodil-XP Capsule', FALSE),
('Alex Oral Drops Orange', 'RESPIRATORY', NULL, 'Treatment of Common cold', 'Vomiting, Headache, Restlessness, Anxiety, Dizziness, Tremors, Pale skin, High blood pressure, Seizure, Cerebral hemorrhage, Palpitations, Paresthesia (tingling or pricking sensation), Abdominal pain, Allergic reaction, Decreased appetite, Blurred vision, Dry nose, Dry throat, Excitement, Rash', 'Tricold Oral Drops, Cinaryl-AF Oral Drops, Alerfri AF Oral Drops, Entimin Oral Drops, Joecold Oral Drops', FALSE);
INSERT INTO scans (id, user_id, product_name, image_path, extracted_text, ocr_method, ai_analysis, safety_status, safety_score, processing_ms, status, created_at) VALUES
(1, 3, 'Instant noodles', 'uploads/demo_1.jpg', 'INGREDIENTS: Mayonnaise, Lemon pepper seasoning, Herbs', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 3 ingredients

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 96, 7043, 'COMPLETED', '2026-09-29 09:00:00'),
(2, 4, 'Potato chips', 'uploads/demo_2.jpg', 'INGREDIENTS: Seaweed, Basmati rice, Basil', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 3 ingredients

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 98, 5639, 'COMPLETED', '2026-11-02 05:00:00'),
(3, 5, 'Orange juice', 'uploads/demo_3.jpg', 'INGREDIENTS: Gelatin, Sausage, Ham', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 3 ingredients

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 86, 8130, 'COMPLETED', '2026-10-09 04:00:00'),
(4, 2, 'Chocolate cookies', 'uploads/demo_4.jpg', 'INGREDIENTS: Seaweed, Pasta, Milk, Cucumbers', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 4 ingredients
• Possible allergens: Pasta, Milk

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 70, 2337, 'COMPLETED', '2026-09-28 02:00:00'),
(5, 3, 'Instant noodles', 'uploads/demo_5.jpg', 'INGREDIENTS: Chicken breast, Pepper, Pav bread, Maple syrup, Black beans, Taco seasoning', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 6 ingredients
• Possible allergens: Pav bread

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 85, 2145, 'COMPLETED', '2026-09-17 00:00:00'),
(6, 4, 'Potato chips', 'uploads/demo_6.jpg', 'INGREDIENTS: Phyllo dough, Flour, Buttermilk, Blueberries, Icing', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 5 ingredients
• Possible allergens: Phyllo dough, Flour, Buttermilk

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 55, 8598, 'COMPLETED', '2026-11-10 05:00:00'),
(7, 1, 'Instant noodles', 'uploads/demo_7.jpg', 'INGREDIENTS: Milk, Sushi rice, Pineapple, Curry powder, Poppy seeds, Pecans', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 6 ingredients
• Possible allergens: Milk, Pecans

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 70, 7249, 'COMPLETED', '2026-10-04 04:00:00'),
(8, 2, 'Instant noodles', 'uploads/demo_8.jpg', 'INGREDIENTS: Egg, Tartrazine (E102), Lemon pepper seasoning, Curry powder, Tamarind, Potatoes, Masala spices', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 7 ingredients
• High-risk ingredients: Tartrazine (E102)
• Possible allergens: Egg

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 51, 8404, 'COMPLETED', '2026-10-03 02:00:00'),
(9, 3, 'Chocolate cookies', 'uploads/demo_9.jpg', 'INGREDIENTS: Basmati rice, Oats, Rice, Marshmallows', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 4 ingredients
• Possible allergens: Oats

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 86, 8679, 'COMPLETED', '2026-11-01 18:00:00'),
(10, 4, 'Fruit yogurt', 'uploads/demo_10.jpg', 'INGREDIENTS: Vinaigrette, Ratatouille vegetables, Syrup, Cream', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 4 ingredients
• Possible allergens: Cream

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 80, 7602, 'COMPLETED', '2026-11-07 05:00:00'),
(11, 5, 'Potato chips', 'uploads/demo_11.jpg', 'INGREDIENTS: Mango, Shawarma seasoning, Red onion, Phyllo dough, Ham, Corn starch, Wheat flour', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 7 ingredients
• Possible allergens: Phyllo dough, Wheat flour

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 61, 8554, 'COMPLETED', '2026-11-10 11:00:00'),
(12, 2, 'Instant noodles', 'uploads/demo_12.jpg', 'INGREDIENTS: Curry leaves, Seaweed, Burger bun, Pumpkin', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 4 ingredients

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 88, 5834, 'COMPLETED', '2026-10-07 22:00:00'),
(13, 3, 'Cheese crackers', 'uploads/demo_13.jpg', 'INGREDIENTS: Artificial flavoring, Cilantro, Sodium benzoate, Marinara sauce, Pasta, Chutney, Mozzarella', 'nemotron_vl', 'SAFETY STATUS: UNSAFE

SAFETY ASSESSMENT:
• Contains 7 ingredients
• High-risk ingredients: Sodium benzoate
• Possible allergens: Pasta, Mozzarella

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'UNSAFE', 33, 1526, 'FAILED', '2026-11-04 22:00:00'),
(14, 1, 'Cheese crackers', 'uploads/demo_14.jpg', 'INGREDIENTS: Enchilada sauce, Watermelon, Chocolate, Mushroom, Gelatin, Cucumber, Portobello mushrooms', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 7 ingredients

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 95, 1504, 'COMPLETED', '2026-10-11 20:00:00'),
(15, 5, 'Orange juice', 'uploads/demo_15.jpg', 'INGREDIENTS: Vanilla extract, Baking powder, Chutney, Phyllo dough, Noodles', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 5 ingredients
• Possible allergens: Phyllo dough, Noodles

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 69, 8692, 'COMPLETED', '2026-11-12 05:00:00'),
(16, 2, 'Orange juice', 'uploads/demo_16.jpg', 'INGREDIENTS: Cardamom syrup, Turmeric, Buttermilk', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 3 ingredients
• Possible allergens: Buttermilk

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 84, 5393, 'COMPLETED', '2026-11-06 15:00:00'),
(17, 3, 'Potato chips', 'uploads/demo_17.jpg', 'INGREDIENTS: Maple syrup, High fructose corn syrup, Seaweed, Greek yogurt', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 4 ingredients
• High-risk ingredients: High fructose corn syrup
• Possible allergens: Greek yogurt

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 52, 4768, 'COMPLETED', '2026-10-01 03:00:00'),
(18, 4, 'Fruit yogurt', 'uploads/demo_18.jpg', 'INGREDIENTS: Yogurt, Sugar, Cocoa, Lemon zest, Honey, Burger bun', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 6 ingredients
• Possible allergens: Yogurt

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 78, 6037, 'COMPLETED', '2026-11-13 18:00:00'),
(19, 5, 'Diet cola', 'uploads/demo_19.jpg', 'INGREDIENTS: Ham, Apples, Butternut squash, Brussels sprouts, Kashmiri red chili, Butter, Basmati rice', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 7 ingredients
• Possible allergens: Butternut squash, Butter

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 66, 3449, 'COMPLETED', '2026-11-10 20:00:00'),
(20, 2, 'Cheese crackers', 'uploads/demo_20.jpg', 'INGREDIENTS: Grilled chicken, BHA (E320), Coffee, Tofu, Lemon juice, Rose water', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 6 ingredients
• High-risk ingredients: BHA (E320)
• Possible allergens: Tofu

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 52, 6898, 'COMPLETED', '2026-11-09 09:00:00'),
(21, 1, 'Hot dog sausages', 'uploads/demo_21.jpg', 'INGREDIENTS: Seaweed, Salmon, Teriyaki sauce, Breadcrumbs, Chicken broth', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 5 ingredients
• Possible allergens: Salmon, Breadcrumbs

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 75, 4279, 'COMPLETED', '2026-10-20 13:00:00'),
(22, 4, 'Instant noodles', 'uploads/demo_22.jpg', 'INGREDIENTS: Flour, Fish fillets, Sodium benzoate, Spinach', 'nemotron_vl', 'SAFETY STATUS: UNSAFE

SAFETY ASSESSMENT:
• Contains 4 ingredients
• High-risk ingredients: Sodium benzoate
• Possible allergens: Flour, Fish fillets

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'UNSAFE', 42, 3781, 'COMPLETED', '2026-10-19 07:00:00'),
(23, 5, 'Granola bar', 'uploads/demo_23.jpg', 'INGREDIENTS: Caesar dressing, Soybeans, Chicken broth, Bread', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 4 ingredients
• Possible allergens: Soybeans, Bread

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 76, 2862, 'COMPLETED', '2026-11-10 05:00:00'),
(24, 2, 'Hot dog sausages', 'uploads/demo_24.jpg', 'INGREDIENTS: Tortillas, Grilled chicken, Rice, Brussels sprouts, Curry spices, Potatoes', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 6 ingredients

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 100, 7923, 'COMPLETED', '2026-10-22 04:00:00'),
(25, 3, 'Granola bar', 'uploads/demo_25.jpg', 'INGREDIENTS: Seaweed, Tzatziki sauce, Cucumbers, Fish fillets, Mozzarella cheese', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 5 ingredients
• Possible allergens: Fish fillets, Mozzarella cheese

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 70, 7527, 'COMPLETED', '2026-11-11 18:00:00'),
(26, 4, 'Potato chips', 'uploads/demo_26.jpg', 'INGREDIENTS: Nuts, Brown sugar, Bread', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 3 ingredients
• Possible allergens: Nuts, Bread

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 61, 2789, 'FAILED', '2026-10-13 20:00:00'),
(27, 5, 'Chocolate cookies', 'uploads/demo_27.jpg', 'INGREDIENTS: Caramel, Fish, Buttermilk, Butter, Ladyfingers, Rice vinegar, Cocoa', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 7 ingredients
• Possible allergens: Fish, Buttermilk, Butter

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 57, 1825, 'COMPLETED', '2026-10-08 17:00:00'),
(28, 1, 'Orange juice', 'uploads/demo_28.jpg', 'INGREDIENTS: Sausage, Zucchini, Oats', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 3 ingredients
• Possible allergens: Oats

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 80, 7367, 'COMPLETED', '2026-11-01 15:00:00'),
(29, 3, 'Fruit yogurt', 'uploads/demo_29.jpg', 'INGREDIENTS: Maple syrup, Ratatouille vegetables, Coffee, Mushrooms', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 4 ingredients

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 86, 1576, 'COMPLETED', '2026-10-26 10:00:00'),
(30, 4, 'Granola bar', 'uploads/demo_30.jpg', 'INGREDIENTS: Chicken wings, Cabbage, Potassium bromate, Grilled chicken, Watermelon, Maple syrup, Coffee', 'nemotron_vl', 'SAFETY STATUS: SAFE

SAFETY ASSESSMENT:
• Contains 7 ingredients
• High-risk ingredients: Potassium bromate

RECOMMENDATIONS:
• Check the label against your allergies
• Consume in moderation', 'SAFE', 59, 8702, 'COMPLETED', '2026-09-20 10:00:00');
INSERT INTO scan_ingredients (scan_id, ingredient_id) VALUES
(1, 141),
(1, 126),
(1, 115),
(2, 217),
(2, 17),
(2, 16),
(3, 102),
(3, 215),
(3, 113),
(4, 217),
(4, 175),
(4, 143),
(4, 80),
(5, 50),
(5, 184),
(5, 177),
(5, 136),
(5, 23),
(5, 236),
(6, 186),
(6, 99),
(6, 36),
(6, 24),
(6, 117),
(7, 143),
(7, 233),
(7, 187),
(7, 84),
(7, 190),
(7, 182),
(8, 88),
(8, 274),
(8, 126),
(8, 84),
(8, 237),
(8, 195),
(8, 139),
(9, 17),
(9, 162),
(9, 206),
(9, 138),
(10, 256),
(10, 203),
(10, 235),
(10, 74),
(11, 135),
(11, 220),
(11, 205),
(11, 186),
(11, 113),
(11, 71),
(11, 261),
(12, 82),
(12, 217),
(12, 33),
(12, 198),
(13, 6),
(13, 59),
(13, 275),
(13, 137),
(13, 175),
(13, 58),
(13, 151),
(14, 92),
(14, 260),
(14, 55),
(14, 153),
(14, 102),
(14, 79),
(14, 192),
(15, 251),
(15, 10),
(15, 58),
(15, 186),
(15, 158),
(16, 44),
(16, 249),
(16, 36),
(17, 136),
(17, 271),
(17, 217),
(17, 109),
(18, 265),
(18, 232),
(18, 62),
(18, 127),
(18, 116),
(18, 33),
(19, 113),
(19, 4),
(19, 37),
(19, 31),
(19, 118),
(19, 35),
(19, 17),
(20, 110),
(20, 277),
(20, 68),
(20, 243),
(20, 125),
(20, 209),
(21, 217),
(21, 211),
(21, 240),
(21, 28),
(21, 51),
(22, 99),
(22, 98),
(22, 275),
(22, 230),
(23, 39),
(23, 227),
(23, 51),
(23, 26),
(24, 247),
(24, 110),
(24, 206),
(24, 31),
(24, 85),
(24, 195),
(25, 217),
(25, 250),
(25, 80),
(25, 98),
(25, 152),
(26, 161),
(26, 30),
(26, 26),
(27, 42),
(27, 96),
(27, 36),
(27, 35),
(27, 121),
(27, 207),
(27, 62),
(28, 215),
(28, 268),
(28, 162),
(29, 136),
(29, 203),
(29, 68),
(29, 154),
(30, 52),
(30, 38),
(30, 276),
(30, 110),
(30, 260),
(30, 136),
(30, 68);

SET FOREIGN_KEY_CHECKS = 1;
