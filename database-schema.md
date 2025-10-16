# Udemy Courses Database Schema

## Entity Relationship Diagram (Mermaid.js)

```mermaid
erDiagram
    instructors ||--o{ courses : teaches
    
    instructors {
        instructor_id SERIAL PK
        name VARCHAR
        total_students INTEGER
        bio TEXT
        created_at TIMESTAMP
    }
    
    courses {
        course_id SERIAL PK
        title VARCHAR
        description TEXT
        image_url VARCHAR
        instructor_id INTEGER FK
        rating DECIMAL
        total_reviews INTEGER
        total_hours DECIMAL
        total_lectures INTEGER
        level VARCHAR
        current_price DECIMAL
        original_price DECIMAL
        is_bestseller BOOLEAN
        created_at TIMESTAMP
    }
```

## Relationship Description

- **One-to-Many**: One instructor can teach multiple courses
- **Foreign Key**: `courses.instructor_id` references `instructors.instructor_id`

## Sample Data Overview

### Instructors (7 records)
- Yash Thakker
- Scott Duffy (1,000,000+ Students)
- Tracey Barron
- DFA Course Academy
- Gopaluni Sai Karthik
- Anton Voroniuk
- Start-Tech Academy

### Courses (7 records)
All courses are related to **Google NotebookLM** and AI-powered research tools.

**Price Range:**
- Current: ₫279,000
- Original: ₫399,000 - ₫909,000

**Levels:**
- Beginner: 2 courses
- All Levels: 5 courses

**Bestseller:** 1 course

---

## Alternative Mermaid Diagram (Class Diagram Style)

```mermaid
classDiagram
    class instructors {
        +SERIAL instructor_id
        +VARCHAR name
        +INTEGER total_students
        +TEXT bio
        +TIMESTAMP created_at
    }
    
    class courses {
        +SERIAL course_id
        +VARCHAR title
        +TEXT description
        +VARCHAR image_url
        +INTEGER instructor_id
        +DECIMAL rating
        +INTEGER total_reviews
        +DECIMAL total_hours
        +INTEGER total_lectures
        +VARCHAR level
        +DECIMAL current_price
        +DECIMAL original_price
        +BOOLEAN is_bestseller
        +TIMESTAMP created_at
    }
    
    instructors "1" --> "0..*" courses : teaches
```

---

## Usage in Markdown/Documentation

Copy the mermaid code blocks above and paste them into:
- GitHub README.md
- GitLab documentation
- Notion pages
- Any markdown editor that supports Mermaid.js

The diagrams will render automatically!
