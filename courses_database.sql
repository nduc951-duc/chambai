-- ================================================
-- UDEMY COURSES DATABASE SCHEMA (SIMPLIFIED)
-- ================================================

-- Drop tables if exists (for fresh start)
DROP TABLE IF EXISTS courses CASCADE;
DROP TABLE IF EXISTS instructors CASCADE;

-- ================================================
-- TABLE: instructors
-- ================================================
CREATE TABLE instructors (
    instructor_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    total_students INTEGER,
    bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================================================
-- TABLE: courses
-- ================================================
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    description TEXT NOT NULL,
    image_url VARCHAR(1000),
    instructor_id INTEGER REFERENCES instructors(instructor_id),
    rating DECIMAL(2,1),
    total_reviews INTEGER DEFAULT 0,
    total_hours DECIMAL(4,1) NOT NULL,
    total_lectures INTEGER NOT NULL,
    level VARCHAR(50),
    current_price DECIMAL(10,2) NOT NULL,
    original_price DECIMAL(10,2) NOT NULL,
    is_bestseller BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ================================================
-- INSERT INSTRUCTORS DATA
-- ================================================
INSERT INTO instructors (name, total_students, bio) VALUES
('Yash Thakker', NULL, 'Expert in AI-powered research and document analysis'),
('Scott Duffy', 1000000, 'Renowned instructor with over 1 million students worldwide'),
('Tracey Barron', NULL, 'Specialist in artificial intelligence and content creation'),
('DFA Course Academy', NULL, 'Professional course creation academy'),
('Gopaluni Sai Karthik', NULL, 'Google NotebookLM and AI tools expert'),
('Anton Voroniuk', NULL, 'Productivity and AI research specialist'),
('Start-Tech Academy', NULL, 'Leading technology education platform');

-- ================================================
-- INSERT COURSES DATA
-- ================================================
INSERT INTO courses (
    title, 
    description, 
    image_url, 
    instructor_id,
    rating, 
    total_reviews, 
    total_hours, 
    total_lectures, 
    level, 
    current_price, 
    original_price,
    is_bestseller
) VALUES
-- Course 1
(
    'Complete Google NotebookLM Course 2025: Beginner to Pro',
    'Unlock AI-Powered Research: Practical Guide to Document Analysis & Insights',
    'https://images.unsplash.com/photo-1677442136019-21780ecad995?w=400&h=300&fit=crop',
    1,
    4.7,
    337,
    1.0,
    11,
    'All Levels',
    279000,
    399000,
    FALSE
),
-- Course 2
(
    'NotebookLM : Generative AI Interacting with Your Own Data',
    'NotebookLM is an interactive AI playground for data analysis and machine learning from the Google Gemini team',
    'https://images.unsplash.com/photo-1485827404703-89b55fcc595e?w=400&h=300&fit=crop',
    2,
    4.3,
    337,
    1.0,
    15,
    'Beginner',
    279000,
    399000,
    TRUE
),
-- Course 3
(
    'Google NotebookLM: Complete Beginners Guide',
    'Use artificial intelligence to conduct research and create content',
    'https://images.unsplash.com/photo-1523961131990-5ea7c61b2107?w=400&h=300&fit=crop',
    3,
    4.4,
    273,
    0.5,
    6,
    'Beginner',
    279000,
    399000,
    FALSE
),
-- Course 4
(
    'NotebookLM Masterclass: Transform Your Learning with AI',
    'Learn NotebookLM From Start To Finish, Use AI To Create Podcasts, Analyze Documents, Manage Notes Easily with NotebookLM',
    'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=400&h=300&fit=crop',
    4,
    4.1,
    166,
    7.0,
    62,
    'All Levels',
    279000,
    909000,
    FALSE
),
-- Course 5
(
    'Mastering Google NotebookLM: An AI-Powered Research Tool',
    'Unlock the Power of AI for Smarter Research, Content Creation, and Productivity with Google NotebookLM',
    'https://images.unsplash.com/photo-1552664730-d307ca884978?w=400&h=300&fit=crop',
    5,
    4.1,
    134,
    1.0,
    11,
    'All Levels',
    279000,
    399000,
    FALSE
),
-- Course 6
(
    'NotebookLM Mastery: Organize, Analyze, and Optimize with AI',
    'Master AI-Powered Research and Productivity with NotebookLM for Smarter Workflows and Better Insights',
    'https://images.unsplash.com/photo-1531482615713-2afd69097998?w=400&h=300&fit=crop',
    6,
    4.4,
    120,
    3.5,
    36,
    'All Levels',
    279000,
    699000,
    FALSE
),
-- Course 7
(
    'Google NotebookLM',
    'Master Google NotebookLM: AI-Powered Research, Productivity Enhancement & Real-World Applications',
    'https://images.unsplash.com/photo-1522071820081-009f0129c71c?w=400&h=300&fit=crop',
    7,
    4.5,
    104,
    1.0,
    12,
    'All Levels',
    279000,
    399000,
    FALSE
);

-- ================================================
-- VERIFICATION QUERIES
-- ================================================

-- Show all courses with instructors
SELECT 
    c.course_id,
    c.title,
    i.name as instructor,
    c.rating,
    c.total_reviews,
    c.total_hours,
    c.total_lectures,
    c.level,
    c.current_price,
    c.original_price,
    c.is_bestseller
FROM courses c
LEFT JOIN instructors i ON c.instructor_id = i.instructor_id
ORDER BY c.course_id;

-- Show all instructors with course count
SELECT 
    i.instructor_id,
    i.name,
    i.total_students,
    COUNT(c.course_id) as total_courses
FROM instructors i
LEFT JOIN courses c ON i.instructor_id = c.instructor_id
GROUP BY i.instructor_id, i.name, i.total_students
ORDER BY total_courses DESC;

-- ================================================
-- END OF SCRIPT
-- ================================================
