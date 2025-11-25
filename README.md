# plsql-library-demo tracker

A deliberately PL/SQL example that demonstrates three features:

- Custom **RECORD** type  
- **Associative array** (collection indexed by PLS_INTEGER)  
- Realistic use of **GOTO** statements (yes, really!)

### Why this example?
This one is about a library sending gentle (or not-so-gentle) overdue reminders.  
It’s immediately understandable, and can be used to clearly understand the three features.

### How to run
Copy `library_overdue.sql` into SQL*Plus, SQL Developer, Oracle APEX SQL Workshop, or any tool that supports `DBMS_OUTPUT`, then execute it.

```sql
SET SERVEROUTPUT ON
@library_overdue.sql
