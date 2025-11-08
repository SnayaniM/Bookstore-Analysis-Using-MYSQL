create database Bookstore;
use books;
CREATE TABLE books (
    Book_ID INT,
    Book_Name VARCHAR(100),
    Publisher VARCHAR(100),
    ISBN VARCHAR(20),
    Edition VARCHAR(10),
    Number_of_pages INT,
    Sales INT,
    City VARCHAR(100),
    Price DECIMAL(10, 2)
);
-- Explanation:


-- Table Name: The table created is named books.
-- Columns: Book_ID: An integer type column to uniquely identify each book.
-- Book_Name: A VARCHAR type column to store the name of the book.
-- Publisher: A VARCHAR type column to store the name of the publisher.
-- ISBN: A VARCHAR type column to store the International Standard Book Number of the book.
-- Edition: A VARCHAR type column to store the edition of the book.
-- Number_of_pages: An integer type column to store the number of pages in the book.
-- Sales: An integer type column to store the number of sales of the book.
-- City: A VARCHAR type column to store the city where the bookstore is located or where the book is being sold.
-- Price: A DECIMAL type column to store the price of the book.
-- Data Types: Various data types such as INT, VARCHAR, and DECIMAL are used to define the columns to appropriately store different types of data.
-- Constraints: There are no constraints specified in this table definition, such as primary keys, foreign keys, or unique constraints.
-- Purpose: This table is designed to store information about books, including their attributes such as name, publisher, ISBN, edition, number of pages, sales, city, and price. It serves as a structured repository of book-related data for further analysis and management within the context of a bookstore chain or similar business.

   
describe books;

INSERT INTO books (Book_ID, Book_Name, Publisher, ISBN, Edition, Number_of_pages, Sales, City, Price)
VALUES
    (1, 'To Kill a Mockingbird', 'Harper Lee', '978-0061120084', '1st', 336, 1000, 'New York', 15.99),
    (2, '1984', 'George Orwell', '978-0451524935', '1st', 328, 800, 'Los Angeles', 12.50),
    (3, 'The Great Gatsby', 'F. Scott Fitzgerald', '978-0743273565', '1st', 180, 1200, 'Chicago', 10.00),
    (4, 'Pride and Prejudice', 'Jane Austen', '978-0141439518', '1st', 279, 950, 'Houston', 9.99),
    (5, 'Harry Potter and the Sorcerer''s Stone', 'J.K. Rowling', '978-0590353427', '1st', 320, 1500, 'Boston', 18.99),
    (6, 'The Catcher in the Rye', 'J.D. Salinger', '978-0316769488', '1st', 224, 1100, 'San Francisco', 14.75),
    (7, 'Lord of the Rings', 'J.R.R. Tolkien', '978-0618645619', '1st', 1178, 700, 'Seattle', 22.99),
    (8, 'The Alchemist', 'Paulo Coelho', '978-0061122415', '1st', 208, 1300, 'Miami', 11.25);
    
-- Explanation:  


-- INSERT INTO Statement: The SQL statement begins with INSERT INTO books, indicating that data will be inserted into the books table.
-- Values: The VALUES keyword is used to specify the values to be inserted into the table. Each set of parentheses represents a row of data to be inserted into the table.
-- Data Values: For each row, the values provided correspond to the columns defined in the books table. The values are provided in the same order as the columns are defined in the table.
-- Data Consistency: The provided data values are consistent with the data types defined for each column in the books table. For example, integers are provided for the Book_ID, Number_of_pages, and Sales columns, and decimal numbers are provided for the Price column.
-- Data Completeness: Each row of data includes values for all columns defined in the books table, ensuring that no columns are left null unless they allow null values according to the table definition.  
  
  -- Query 1:
  
SELECT * FROM books
WHERE Price = (SELECT MAX(Price) FROM books);

-- Explanation:  


-- Sorting: The ORDER BY clause sorts the rows of the books table based on the Price column in descending order, placing the most expensive books at the top.
-- Limiting Results: The LIMIT 1 clause ensures that only one row is returned from the sorted result set, effectively retrieving the record of the most expensive book.
-- Retrieval: The SELECT * statement selects all columns from the books table, ensuring that all details of the most expensive book are included in the query result.


-- Query 2:

SELECT b.City, b.Book_Name, b.Sales
FROM books b
WHERE (b.City, b.Sales) IN (
    SELECT City, MAX(Sales)
    FROM books
    GROUP BY City
);

-- Explanation: 


-- Subquery: The inner subquery retrieves the maximum number of sales (MAX(Sales)) for each city by grouping the data based on the City column.
-- Subquery Explanation: The subquery calculates the maximum number of sales for each city using the GROUP BY City clause, resulting in a list of cities along with their corresponding maximum sales.
-- Outer Query: The outer query selects data from the books table (books b), specifying columns City, Book_Name, and Sales.
-- Filtering: The WHERE clause filters rows from the books table where the (City, Sales) tuple matches those found in the subquery's result set. This ensures that only the rows corresponding to the most popular books in each city are included in the final result.
-- Result: The final result set consists of the city name (City), the name of the most popular book (Book_Name), and the corresponding number of sales (Sales) for each city.


-- Query 3:

SELECT * FROM books
WHERE Sales = (SELECT MAX(Sales) FROM books);

-- Explanation: 


-- Subquery: The inner subquery (SELECT MAX(Sales) FROM books) retrieves the maximum number of sales from the Sales column in the books table.
-- Filtering: The WHERE clause filters rows from the books table based on the condition Sales = (SELECT MAX(Sales) FROM books). This condition selects rows where the number of sales (Sales) is equal to the maximum number of sales found in the subquery, effectively identifying the most bought book.
-- Result: The final result set consists of the row(s) from the books table that correspond to the most bought book(s), displaying all details of the book(s) with the maximum number of sales.

-- Query 4:

SELECT * FROM books
WHERE Sales = (SELECT MIN(Sales) FROM books);


-- Explanation:


-- Subquery: The inner subquery (SELECT MIN(Sales) FROM books) retrieves the minimum number of sales from the Sales column in the books table.
-- Filtering: The WHERE clause filters rows from the books table based on the condition Sales = (SELECT MIN(Sales) FROM books). This condition selects rows where the number of sales (Sales) is equal to the minimum number of sales found in the subquery, effectively identifying the book(s) with the least number of sales.
-- Result: The final result set consists of the row(s) from the books table that correspond to the least preferred book(s) by the readers, displaying all details of the book(s) with the minimum number of sales.