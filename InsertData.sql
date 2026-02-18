USE Project2SQL;
GO

-- University
INSERT INTO University VALUES
(1, 'AAAAAA University', 'Private', 'A', 'Mumbai, Maharashtra, India'),
(2, 'BBBBBB University', 'Public', 'B', 'Delhi, India'),
(3, 'CCCCCC University', 'Private', 'A', 'Bangalore, Karnataka, India');

-- College
INSERT INTO College VALUES
(1, 'AAAAAA Engineering College', 'Engineering', 'Mumbai, Maharashtra', 1),
(2, 'AAAAAA Science College', 'Science', 'Mumbai, Maharashtra', 1),
(3, 'BBBBBB Arts College', 'Arts', 'Delhi', 2),
(4, 'BBBBBB Commerce College', 'Commerce', 'Delhi', 2),
(5, 'CCCCCC Technology College', 'Engineering', 'Bangalore, Karnataka', 3);

-- Department
INSERT INTO Department VALUES
(1, 'Computer Science', 10, 'Dr. Rajesh Kumar', 1),
(2, 'Mechanical Engineering', 8, 'Dr. Priya Singh', 1),
(3, 'Physics', 6, 'Dr. Anil Mehta', 2),
(4, 'History', 5, 'Dr. Sunita Sharma', 3),
(5, 'Commerce', 7, 'Dr. Rohit Verma', 4),
(6, 'Electronics', 8, 'Dr. Kavita Nair', 5);

-- Professor
INSERT INTO Professor VALUES
(1, 'Dr. Rajesh Kumar', 'Mumbai', 50, 75000, 1),
(2, 'Dr. Priya Singh', 'Mumbai', 45, 60000, 2),
(3, 'Dr. Anil Mehta', 'Mumbai', 48, 55000, 3),
(4, 'Dr. Sunita Sharma', 'Delhi', 52, 50000, 4),
(5, 'Dr. Rohit Verma', 'Delhi', 49, 65000, 5),
(6, 'Dr. Kavita Nair', 'Bangalore', 47, 70000, 6);

-- Student
INSERT INTO Student VALUES
(1, 'Amit Sharma', 'Mumbai', 21, 88.5, 885, 'First', 1),
(2, 'Neha Singh', 'Mumbai', 22, 92.0, 920, 'First', 1),
(3, 'Rahul Verma', 'Mumbai', 23, 75.0, 750, 'Second', 2),
(4, 'Priya Patel', 'Mumbai', 22, 65.0, 650, 'Third', 2),
(5, 'Ankit Gupta', 'Delhi', 21, 80.0, 800, 'First', 3),
(6, 'Sanya Mehta', 'Delhi', 22, 70.0, 700, 'Second', 3),
(7, 'Rohit Sharma', 'Delhi', 23, 55.0, 550, 'Third', 4),
(8, 'Kavya Nair', 'Bangalore', 22, 95.0, 950, 'First', 6),
(9, 'Manish Kumar', 'Bangalore', 21, 85.0, 850, 'First', 6),
(10, 'Siddharth Joshi', 'Bangalore', 22, 78.0, 780, 'Second', 5);
GO
