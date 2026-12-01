# Database Setup: Chinook

This project uses the **Chinook sample database** with MySQL.

## 1. Requirements
- MySQL Server
- MySQL Workbench
- The Chinook database script or a MySQL-compatible Chinook database backup

## 2. Obtain the Chinook database
Download the Chinook sample database from its official GitHub repository:

https://github.com/lerocha/chinook-database

Choose the MySQL version of the database script/backup from the repository. The exact file format available may vary by repository release.

## 3. Import into MySQL Workbench
1. Start MySQL Workbench and connect to your local MySQL Server.
2. If you downloaded a `.sql` script, open it in Workbench using **File → Open SQL Script**.
3. Execute the script to create and populate the Chinook database.
4. Refresh the **Schemas** panel.
5. Confirm that the `Chinook` schema is visible and contains tables such as `Customer`, `Invoice`, `InvoiceLine`, `Artist`, `Album`, `Track`, and `Genre`.

If you downloaded a database backup in a different format, use the corresponding Workbench import/restore option or follow the instructions provided with that download.

## 4. Verify the database
Run the following statements in a new SQL tab:

```sql
SHOW DATABASES;
USE Chinook;
SHOW TABLES;
SELECT * FROM Customer LIMIT 5;
```

The `USE Chinook;` statement should succeed, and the table list should include the tables required by the project.

## 5. Run this project's queries
1. Open the relevant project `.sql` file in MySQL Workbench.
2. Check that the first `USE Chinook;` statement is present.
3. Execute the script (or execute queries individually).
4. Review the result grids and compare them with the business questions in that project's README.

## Troubleshooting
- **Unknown database 'Chinook':** The database script may not have been imported, or the schema may have a different name. Import it and confirm the schema name.
- **Table does not exist:** Confirm that the complete Chinook script was executed successfully and that the correct schema is selected.
- **Access/connection error:** Confirm that MySQL Server is running and that the Workbench connection uses valid credentials.

## Important
Both SQL projects in this portfolio use the Chinook database. You only need to import the database once, then you can run both project scripts against it.
