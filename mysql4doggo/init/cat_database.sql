-- Cat Database with Expanded Quizzes and Questions
-- Core tables with reduced breed data but comprehensive quiz content

-- Create tables
CREATE TABLE cat_breed (
  breed_id INT NOT NULL AUTO_INCREMENT,
  breed_name VARCHAR(100) NOT NULL,
  origin VARCHAR(100),
  life_expectancy VARCHAR(50),
  PRIMARY KEY (breed_id)
);

CREATE TABLE health_issue (
  issue_id INT NOT NULL AUTO_INCREMENT,
  issue_name VARCHAR(100) NOT NULL,
  description TEXT,
  symptoms TEXT,
  PRIMARY KEY (issue_id)
);

CREATE TABLE cat_tendency (
  tendency_id INT NOT NULL AUTO_INCREMENT,
  tendency_name VARCHAR(100) NOT NULL,
  description TEXT,
  PRIMARY KEY (tendency_id)
);

CREATE TABLE breed_health_issue (
  breed_id INT NOT NULL,
  issue_id INT NOT NULL,
  prevalence FLOAT NOT NULL,
  PRIMARY KEY (breed_id, issue_id),
  FOREIGN KEY (breed_id) REFERENCES cat_breed(breed_id) ON DELETE CASCADE,
  FOREIGN KEY (issue_id) REFERENCES health_issue(issue_id) ON DELETE CASCADE
);

CREATE TABLE breed_tendency (
  breed_id INT NOT NULL,
  tendency_id INT NOT NULL,
  intensity INT NOT NULL,
  PRIMARY KEY (breed_id, tendency_id),
  FOREIGN KEY (breed_id) REFERENCES cat_breed(breed_id) ON DELETE CASCADE,
  FOREIGN KEY (tendency_id) REFERENCES cat_tendency(tendency_id) ON DELETE CASCADE
);

CREATE TABLE care_information (
  care_id INT NOT NULL AUTO_INCREMENT,
  breed_id INT NOT NULL,
  grooming_needs TEXT,
  diet_recommendations TEXT,
  PRIMARY KEY (care_id),
  FOREIGN KEY (breed_id) REFERENCES cat_breed(breed_id) ON DELETE CASCADE
);

CREATE TABLE quiz (
  quiz_id INT NOT NULL AUTO_INCREMENT,
  quiz_name VARCHAR(100) NOT NULL,
  description TEXT,
  difficulty_level VARCHAR(50),
  PRIMARY KEY (quiz_id)
);

CREATE TABLE question (
  question_id INT NOT NULL AUTO_INCREMENT,
  quiz_id INT NOT NULL,
  question_text TEXT NOT NULL,
  question_type VARCHAR(50),
  PRIMARY KEY (question_id),
  FOREIGN KEY (quiz_id) REFERENCES quiz(quiz_id) ON DELETE CASCADE
);

CREATE TABLE answer (
  answer_id INT NOT NULL AUTO_INCREMENT,
  question_id INT NOT NULL,
  answer_text TEXT NOT NULL,
  is_correct TINYINT(1) NOT NULL,
  PRIMARY KEY (answer_id),
  FOREIGN KEY (question_id) REFERENCES question(question_id) ON DELETE CASCADE
);

CREATE TABLE quiz_result (
  result_id INT NOT NULL AUTO_INCREMENT,
  quiz_id INT NOT NULL,
  score FLOAT NOT NULL,
  date_completed DATETIME NOT NULL,
  PRIMARY KEY (result_id),
  FOREIGN KEY (quiz_id) REFERENCES quiz(quiz_id) ON DELETE CASCADE
);

-- Insert sample data (reduced breeds but complete quiz data)
-- Cat Breeds
INSERT INTO cat_breed (breed_name, origin, life_expectancy) VALUES
('Siamese', 'Thailand', '12-15 years'),
('Maine Coon', 'United States', '12-15 years'),
('Persian', 'Persia/Iran', '12-17 years'),
('Ragdoll', 'United States', '12-17 years'),
('Bengal', 'United States', '12-16 years'),
('Scottish Fold', 'Scotland', '11-14 years'),
('Sphynx', 'Canada', '8-14 years');

-- Health Issues
INSERT INTO health_issue (issue_name, description, symptoms) VALUES
('Feline Asthma', 'Respiratory condition affecting cats', 'Wheezing, coughing, difficulty breathing'),
('Dental Disease', 'Periodontal disease affecting teeth and gums', 'Bad breath, difficulty eating, tooth loss'),
('Kidney Disease', 'Chronic kidney disease common in older cats', 'Increased thirst, weight loss, lethargy'),
('Obesity', 'Excess body weight causing health issues', 'Weight gain, difficulty moving, lethargy'),
('Heart Disease', 'Various cardiovascular conditions', 'Lethargy, difficulty breathing, coughing'),
('Hyperthyroidism', 'Overproduction of thyroid hormones', 'Weight loss, increased appetite, hyperactivity, vomiting'),
('Arthritis', 'Inflammation of joints causing pain', 'Limping, difficulty jumping, reduced activity, stiffness');

-- Cat Tendencies
INSERT INTO cat_tendency (tendency_name, description) VALUES
('Playful', 'Enjoys interactive play and toys'),
('Vocal', 'Tends to meow and vocalize frequently'),
('Affectionate', 'Seeks human attention and enjoys cuddling'),
('Independent', 'Prefers personal space and autonomy'),
('Active', 'High energy level and requires exercise'),
('Intelligent', 'Quick to learn and problem-solve'),
('Social', 'Friendly with strangers and other pets');

-- Breed Health Issues
INSERT INTO breed_health_issue (breed_id, issue_id, prevalence) VALUES
(1, 1, 0.15),
(1, 3, 0.10),
(2, 3, 0.15),
(3, 1, 0.18),
(3, 2, 0.25),
(4, 5, 0.08),
(5, 4, 0.20),
(6, 5, 0.14),
(6, 7, 0.25),
(7, 4, 0.12);

-- Breed Tendencies
INSERT INTO breed_tendency (breed_id, tendency_id, intensity) VALUES
(1, 2, 5),
(1, 3, 4),
(2, 1, 4),
(3, 4, 4),
(4, 3, 5),
(5, 5, 5),
(6, 3, 5),
(7, 5, 5);

-- Care Information
INSERT INTO care_information (breed_id, grooming_needs, diet_recommendations) VALUES
(1, 'Weekly brushing', 'Balanced diet with high-quality protein'),
(2, 'Regular brushing to prevent matting', 'High-protein diet with taurine supplements'),
(3, 'Daily brushing and regular baths', 'Portion-controlled diet to prevent obesity'),
(4, 'Twice weekly brushing', 'Balanced diet with attention to kidney health'),
(5, 'Weekly brushing', 'High-protein diet with adequate exercise'),
(6, 'Weekly brushing, special attention to ear cleaning', 'Controlled diet to maintain joint health'),
(7, 'Weekly bathing and skin moisturizing', 'Balanced diet with adequate calories');

-- Quiz
INSERT INTO quiz (quiz_name, description, difficulty_level) VALUES
('Cat Breed Basics', 'Test your knowledge about different cat breeds', 'Beginner'),
('Feline Health', 'Quiz about common cat health issues', 'Intermediate'),
('Cat Care Essentials', 'Test your knowledge about proper cat care', 'Beginner'),
('Cat Behavior Expert', 'Advanced quiz on feline behavior and psychology', 'Advanced'),
('Cat Nutrition Basics', 'Learn about proper feline nutrition and dietary needs', 'Beginner');

-- Questions for Quiz 1: Cat Breed Basics
INSERT INTO question (quiz_id, question_text, question_type) VALUES
(1, 'Which cat breed originated from Thailand?', 'multiple_choice'),
(1, 'Which cat breed is known for its large size and tufted ears?', 'multiple_choice'),
(1, 'What is the typical life expectancy of a Ragdoll cat?', 'multiple_choice'),
(1, 'Which breed is characterized by folded ears?', 'multiple_choice'),
(1, 'Which cat breed has a hairless appearance?', 'multiple_choice');

-- Answers for Quiz 1 Questions
INSERT INTO answer (question_id, answer_text, is_correct) VALUES
(1, 'Siamese', 1),
(1, 'Persian', 0),
(1, 'Maine Coon', 0),
(1, 'Bengal', 0),
(2, 'Maine Coon', 1),
(2, 'Bengal', 0),
(2, 'Siamese', 0),
(2, 'Persian', 0),
(3, '12-17 years', 1),
(3, '8-10 years', 0),
(3, '18-20 years', 0),
(3, '7-9 years', 0),
(4, 'Scottish Fold', 1),
(4, 'Siamese', 0),
(4, 'Bengal', 0),
(4, 'Sphynx', 0),
(5, 'Sphynx', 1),
(5, 'Bengal', 0),
(5, 'Ragdoll', 0),
(5, 'Persian', 0);

-- Questions for Quiz 2: Feline Health
INSERT INTO question (quiz_id, question_text, question_type) VALUES
(2, 'Which health issue is particularly common in Persian cats?', 'multiple_choice'),
(2, 'What are symptoms of Feline Asthma?', 'multiple_choice'),
(2, 'Which cat breed has a higher prevalence of heart disease?', 'multiple_choice'),
(2, 'Which health condition is characterized by overproduction of thyroid hormones?', 'multiple_choice'),
(2, 'What are common symptoms of arthritis in cats?', 'multiple_choice');

-- Answers for Quiz 2 Questions
INSERT INTO answer (question_id, answer_text, is_correct) VALUES
(6, 'Dental Disease', 1),
(6, 'Kidney Disease', 0),
(6, 'Heart Disease', 0),
(6, 'Obesity', 0),
(7, 'Wheezing, coughing, difficulty breathing', 1),
(7, 'Increased thirst and urination', 0),
(7, 'Weight gain and lethargy', 0),
(7, 'Bad breath, difficulty eating', 0),
(8, 'Scottish Fold', 1),
(8, 'Siamese', 0),
(8, 'Maine Coon', 0),
(8, 'Persian', 0),
(9, 'Hyperthyroidism', 1),
(9, 'Dental Disease', 0),
(9, 'Kidney Disease', 0),
(9, 'Feline Asthma', 0),
(10, 'Limping, difficulty jumping, reduced activity', 1),
(10, 'Coughing and wheezing', 0),
(10, 'Weight gain and increased appetite', 0),
(10, 'Bad breath and tooth loss', 0);

-- Questions for Quiz 3: Cat Care Essentials
INSERT INTO question (quiz_id, question_text, question_type) VALUES
(3, 'How often should Siamese cats be brushed?', 'multiple_choice'),
(3, 'What type of diet is recommended for Bengal cats?', 'multiple_choice'),
(3, 'Which cat breed requires special attention to ear cleaning?', 'multiple_choice'),
(3, 'What is an important aspect of caring for a Sphynx cat?', 'multiple_choice'),
(3, 'Which diet recommendation is appropriate for Persian cats?', 'multiple_choice');

-- Answers for Quiz 3 Questions
INSERT INTO answer (question_id, answer_text, is_correct) VALUES
(11, 'Weekly', 1),
(11, 'Daily', 0),
(11, 'Monthly', 0),
(11, 'Never - they groom themselves', 0),
(12, 'High-protein diet with adequate exercise', 1),
(12, 'Low-protein diet with limited exercise', 0),
(12, 'Carbohydrate-rich diet', 0),
(12, 'Vegetarian diet', 0),
(13, 'Scottish Fold', 1),
(13, 'Siamese', 0),
(13, 'Maine Coon', 0),
(13, 'Bengal', 0),
(14, 'Weekly bathing and skin moisturizing', 1),
(14, 'Specialized hairball treatments', 0),
(14, 'Limited exposure to sunlight', 0),
(14, 'Cold weather protection only', 0),
(15, 'Portion-controlled diet to prevent obesity', 1),
(15, 'Unlimited access to food', 0),
(15, 'High carbohydrate diet', 0),
(15, 'Dairy-rich diet', 0);

-- Questions for Quiz 4: Cat Behavior Expert
INSERT INTO question (quiz_id, question_text, question_type) VALUES
(4, 'Which cat breed is known for being highly vocal?', 'multiple_choice'),
(4, 'What behavior tendency is rated highest in Bengal cats?', 'multiple_choice'),
(4, 'Which tendency description matches "Seeks human attention and enjoys cuddling"?', 'multiple_choice'),
(4, 'Which cat breed scores highly on affection?', 'multiple_choice'),
(4, 'Which behavior tendency is characterized by "Quick to learn and problem-solve"?', 'multiple_choice');

-- Answers for Quiz 4 Questions
INSERT INTO answer (question_id, answer_text, is_correct) VALUES
(16, 'Siamese', 1),
(16, 'Scottish Fold', 0),
(16, 'Maine Coon', 0),
(16, 'Persian', 0),
(17, 'Active', 1),
(17, 'Independent', 0),
(17, 'Vocal', 0),
(17, 'Playful', 0),
(18, 'Affectionate', 1),
(18, 'Social', 0), 
(18, 'Playful', 0),
(18, 'Intelligent', 0),
(19, 'Ragdoll', 1),
(19, 'Bengal', 0),
(19, 'Sphynx', 0),
(19, 'Maine Coon', 0),
(20, 'Intelligent', 1),
(20, 'Active', 0),
(20, 'Social', 0),
(20, 'Vocal', 0);

-- Questions for Quiz 5: Cat Nutrition Basics
INSERT INTO question (quiz_id, question_text, question_type) VALUES
(5, 'What diet is recommended for Maine Coon cats?', 'multiple_choice'),
(5, 'Which dietary approach is important for Ragdoll cats?', 'multiple_choice'),
(5, 'What nutritional consideration is important for older cats?', 'multiple_choice'),
(5, 'What type of diet is recommended for active breeds like Bengal?', 'multiple_choice'),
(5, 'Which of these is NOT recommended in cat nutrition?', 'multiple_choice');

-- Answers for Quiz 5 Questions
INSERT INTO answer (question_id, answer_text, is_correct) VALUES
(21, 'High-protein diet with taurine supplements', 1),
(21, 'Low-protein diet with fiber supplements', 0),
(21, 'Grain-based diet with limited protein', 0),
(21, 'Dairy-rich diet with calcium supplements', 0),
(22, 'Balanced diet with attention to kidney health', 1),
(22, 'High-carbohydrate diet with limited protein', 0),
(22, 'Unlimited food throughout the day', 0),
(22, 'Low-calorie diet regardless of activity', 0),
(23, 'Controlled portions to prevent obesity', 1),
(23, 'Unlimited access to food', 0),
(23, 'Increased carbohydrate intake', 0),
(23, 'Reduced water consumption', 0),
(24, 'High-protein diet with plenty of exercise', 1),
(24, 'Low-calorie diet with limited protein', 0),
(24, 'Carbohydrate-focused diet', 0),
(24, 'Fat-restricted diet with minimal protein', 0),
(25, 'Dairy-rich diet', 1),
(25, 'High-quality protein sources', 0),
(25, 'Adequate hydration', 0),
(25, 'Portion control', 0);

-- Sample Quiz Results
INSERT INTO quiz_result (quiz_id, score, date_completed) VALUES
(1, 80, '2025-04-10 14:23:00'),
(2, 60, '2025-04-10 15:45:15'),
(3, 100, '2025-04-11 09:30:42');