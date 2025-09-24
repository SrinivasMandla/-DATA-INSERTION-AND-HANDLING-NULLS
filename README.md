# -DATA-INSERTION-AND-HANDLING-NULLS
using SQL
This task focuses on practicing data manipulation operations—specifically inserting, updating, and deleting records in a relational database. By completing it, I strengthened my understanding of how to populate a database with realistic sample data while keeping it clean, consistent, and easy to maintain.

I used DB Fiddle and SQLiteStudio as my primary tools. DB Fiddle allowed me to quickly test and share SQL code online, while SQLiteStudio gave a user-friendly desktop interface to visually inspect tables and verify results. Both tools helped me experiment with different data-handling strategies without worrying about server setup.

The core of this task involved writing INSERT statements to add rows, while carefully handling missing values. I used NULL for truly unknown data and defined DEFAULT values in the schema for columns where a sensible fallback (like a default status or timestamp) made sense. This distinction ensures that queries can differentiate between “intentionally blank” and “not provided” data.

To maintain data integrity over time, I practiced using UPDATE and DELETE statements with proper WHERE conditions. This prevents accidental changes to the entire table and enforces consistency. For example, I updated specific records when new information became available and deleted test entries once they were no longer needed.

The final deliverable is an SQL file (task2_data_manipulation.sql) containing all the required statements: multiple INSERT commands to populate tables, UPDATE queries to modify existing rows, and DELETE statements to remove records selectively. Running this script on the schema created in Task 1 results in a fully populated and well-maintained database, ready for further analysis or application development
