##### STUDENT HOUSING MANAGEMENT SYSTEM - README



This is a management system project for student accommodation built using MYSQL and JAVA. The system manages all data for student , buildings, rooms and the rental contracts.



The database schema consists of four core tables:



* **Student** consist of the student information(name, contact details

 , course and the budget.



* **Building** consists of information about the residential buildings.
* **Room** tracks room details, availability and rent
* **Contract** links students to rooms with rental agreements



##### HOW TO RUN THE JAVA APPLICATION



Prerequisites



* Java 8+ installed
* MYSQL running locally (SHMS\_db database created)
* IntelliJ(Maven project)
* MySQL JDBC driver dependency in pom.xml



<dependency>

    <groupId>com.mysql</groupId>

    <artifactId>mysql-connector-j</artifactId>

    <version>9.3.0</version>

</dependency>



##### STEPS



* Open the Maven project in IntelliJ.
* MySQL database and sample data must be loaded
* Run Main.java to start the console
* Use the menu on-screen to interact with the system





##### Tested Queries and Validation



In MySQL Workbench, the following SQL queries were written and tested.



1. **List students in a specific building** (Done using JOINS between Student, Contract, Room and Building)
2. **Show available rooms** (Done by setting availability to 1 and checking rooms that match)
3. **Contracts which expire within 30 day**s(used CURDATE() + INTERVAL 3O DAY to filter contracts)
4. **Average rent per building**(GROUP BY +AVG tested per building ID)
5. **Students over budget** (Comparison between Room.rent and Student.max\_budget)
6. **Waitlisted Students**(used NOT IN to list students with no room assigned).



Each .sql was executed in Workbench to confirm the result and is saved in its own file.



##### Reflection



I faced challenges primarily with managing the foreign keys whilst making sure I have the right associations between my tables more specifically inserting new contracts, There was little input validation which caused my program to crash when ID's weren't retrieved by the database. To resolve this , I had to review my database schema, checking where the data exists before inserting data.



My understanding of relational database has improved as a result of writing complex JOIN queries. Practical abilities in database and application integration were strengthened by implementing the java JDBC connection and managing user input via the console interface.



The project made me aware of the value of testing throughout, as executing queries in my SQL Workbench before implementing java helped detected issues early.



This project has been a valuable experience in terms of Database design, SQL query formulation and Java application development.












