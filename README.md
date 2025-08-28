# Library Management System

## Description
This project is a **Library Management System** implemented using **MySQL**.  
It allows management of books, authors, members, and loan records in a relational database.  
The database handles:

- Book information and genres  
- Author details  
- Member registration  
- Loan tracking of books borrowed by members  

The system demonstrates **proper database normalization**, including:

- 1:1, 1:M, and M:N relationships  
- Primary keys, foreign keys, UNIQUE and NOT NULL constraints  

---

## Database Structure

### Tables

1. **Members** – Stores library member information  
2. **Genres** – Stores book genres  
3. **Authors** – Stores author information  
4. **Books** – Stores book details and links to genres  
5. **BookAuthors** – Junction table for many-to-many relationship between books and authors  
6. **Loans** – Tracks which member borrowed which book and loan dates  

---

## Setup Instructions

1. **Clone the repository**:

```bash
git clone <repository_url>
cd <repository_folder>

---ERD (Entity-Relationship Diagram)

The database relationships are visualized in the ERD below:

Relationship summary:

Books → Genres (1:M)

Books ↔ Authors (M:N via BookAuthors)

Loans → Members (M:1)

Loans → Books (M:1)