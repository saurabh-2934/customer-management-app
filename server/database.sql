-- CREATE TABLE customers (
--     id INTEGER PRIMARY KEY AUTOINCREMENT,
--     first_name TEXT NOT NULL,
--     last_name TEXT NOT NULL,
--     phone_number TEXT NOT NULL UNIQUE
-- );

-- PRAGMA foreign_keys = ON;

-- CREATE TABLE addresses (
--     id INTEGER PRIMARY KEY AUTOINCREMENT,
--     customer_id INTEGER,
--     address_details TEXT NOT NULL,
--     city TEXT NOT NULL,
--     state TEXT NOT NULL,
--     pin_code TEXT NOT NULL,
--     FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE
-- );

-- PRAGMA TABLE_INFO(customers);

-- INSERT INTO
--     customers(first_name, last_name, phone_number)
-- VALUES
--     ('Saurabh', 'Ayush', '9334379889'),
--     ('Paras', 'Sonu', '7654907414'),
--     ('Akash', 'Sinha', '9934245243');

-- INSERT INTO
--     addresses(customer_id, address_details, city, state, pin_code)
-- VALUES
--     (1, 'Ketaki', 'Deo', 'Bihar', '824216'),
--     (2, 'Hajipur', 'Madanpur', 'Bihar', '824134'),
--     (3, 'Kusha', 'Madanpur', 'Bihar', '823244'),
--     (1, 'Belsara', 'Deo', 'Bihar', '824202');


-- SELECT * FROM addresses;

-- DELETE FROM customers
-- WHERE
--     id = 10;
-- INSERT INTO customers (first_name, last_name, phone_number) VALUES
-- ('Aarav', 'Sharma', '9000000001'),
-- ('Vivaan', 'Verma', '9000000002'),
-- ('Aditya', 'Singh', '9000000003'),
-- ('Vihaan', 'Mehta', '9000000004'),
-- ('Arjun', 'Gupta', '9000000005'),
-- ('Sai', 'Kumar', '9000000006'),
-- ('Reyansh', 'Patel', '9000000007'),
-- ('Krishna', 'Reddy', '9000000008'),
-- ('Ishaan', 'Yadav', '9000000009'),
-- ('Rohan', 'Mishra', '9000000010'),
-- ('Kunal', 'Saxena', '9000000011'),
-- ('Ananya', 'Sharma', '9000000012'),
-- ('Diya', 'Verma', '9000000013'),
-- ('Ira', 'Singh', '9000000014'),
-- ('Myra', 'Mehta', '9000000015'),
-- ('Aadhya', 'Gupta', '9000000016'),
-- ('Kiara', 'Kumar', '9000000017'),
-- ('Sara', 'Patel', '9000000018'),
-- ('Ishita', 'Reddy', '9000000019'),
-- ('Pari', 'Yadav', '9000000020'),
-- ('Saanvi', 'Mishra', '9000000021'),
-- ('Avni', 'Saxena', '9000000022'),
-- ('Riya', 'Sharma', '9000000023'),
-- ('Aarohi', 'Verma', '9000000024'),
-- ('Prisha', 'Singh', '9000000025'),
-- ('Meera', 'Mehta', '9000000026'),
-- ('Navya', 'Gupta', '9000000027'),
-- ('Anvi', 'Kumar', '9000000028'),
-- ('Shruti', 'Patel', '9000000029'),
-- ('Tara', 'Reddy', '9000000030'),
-- ('Kabir', 'Yadav', '9000000031'),
-- ('Aryan', 'Mishra', '9000000032'),
-- ('Dev', 'Saxena', '9000000033'),
-- ('Om', 'Sharma', '9000000034'),
-- ('Atharv', 'Verma', '9000000035'),
-- ('Advik', 'Singh', '9000000036'),
-- ('Yuvan', 'Mehta', '9000000037'),
-- ('Rudra', 'Gupta', '9000000038'),
-- ('Darsh', 'Kumar', '9000000039'),
-- ('Shaurya', 'Patel', '9000000040'),
-- ('Arnav', 'Reddy', '9000000041'),
-- ('Lakshya', 'Yadav', '9000000042'),
-- ('Manav', 'Mishra', '9000000043'),
-- ('Raghav', 'Saxena', '9000000044'),
-- ('Nikhil', 'Sharma', '9000000045'),
-- ('Harsh', 'Verma', '9000000046'),
-- ('Siddharth', 'Singh', '9000000047'),
-- ('Mihir', 'Mehta', '9000000048'),
-- ('Jay', 'Gupta', '9000000049'),
-- ('Vikram', 'Kumar', '9000000050'),
-- ('Raj', 'Patel', '9000000051'),
-- ('Samar', 'Reddy', '9000000052'),
-- ('Yash', 'Yadav', '9000000053'),
-- ('Nitin', 'Mishra', '9000000054'),
-- ('Chetan', 'Saxena', '9000000055'),
-- ('Ajay', 'Sharma', '9000000056'),
-- ('Manoj', 'Verma', '9000000057'),
-- ('Deepak', 'Singh', '9000000058'),
-- ('Rakesh', 'Mehta', '9000000059'),
-- ('Vijay', 'Gupta', '9000000060'),
-- ('Pankaj', 'Kumar', '9000000061'),
-- ('Ravi', 'Patel', '9000000062'),
-- ('Suresh', 'Reddy', '9000000063'),
-- ('Naresh', 'Yadav', '9000000064'),
-- ('Mahesh', 'Mishra', '9000000065'),
-- ('Sunil', 'Saxena', '9000000066'),
-- ('Amit', 'Sharma', '9000000067'),
-- ('Sumit', 'Verma', '9000000068'),
-- ('Vikas', 'Singh', '9000000069'),
-- ('Rajesh', 'Mehta', '9000000070'),
-- ('Ashok', 'Gupta', '9000000071'),
-- ('Alok', 'Kumar', '9000000072'),
-- ('Anil', 'Patel', '9000000073'),
-- ('Dinesh', 'Reddy', '9000000074'),
-- ('Kishore', 'Yadav', '9000000075'),
-- ('Gaurav', 'Mishra', '9000000076'),
-- ('Hemant', 'Saxena', '9000000077'),
-- ('Sanjay', 'Sharma', '9000000078'),
-- ('Naveen', 'Verma', '9000000079'),
-- ('Rajiv', 'Singh', '9000000080'),
-- ('Balaji', 'Mehta', '9000000081'),
-- ('Mohan', 'Gupta', '9000000082'),
-- ('Keshav', 'Kumar', '9000000083'),
-- ('Shiv', 'Patel', '9000000084'),
-- ('Hari', 'Reddy', '9000000085'),
-- ('Anup', 'Yadav', '9000000086'),
-- ('Tejas', 'Mishra', '9000000087'),
-- ('Chirag', 'Saxena', '9000000088'),
-- ('Akhil', 'Sharma', '9000000089'),
-- ('Lalit', 'Verma', '9000000090'),
-- ('Rupesh', 'Singh', '9000000091'),
-- ('Sharad', 'Mehta', '9000000092'),
-- ('Vinay', 'Gupta', '9000000093'),
-- ('Kartik', 'Kumar', '9000000094'),
-- ('Aniket', 'Patel', '9000000095'),
-- ('Harshit', 'Reddy', '9000000096'),
-- ('Yuvraj', 'Yadav', '9000000097'),
-- ('Arvind', 'Mishra', '9000000098'),
-- ('Shashank', 'Saxena', '9000000099'),
-- ('Ramesh', 'Sharma', '9000000100');

-- Insert addresses for customers 14 to 113
-- INSERT INTO addresses (customer_id, address_details, city, state, pin_code) VALUES
-- (14, '123 MG Road, Apt 4B', 'Mumbai', 'Maharashtra', '400001'),
-- (14, '45 Marine Drive, 2nd Floor', 'Mumbai', 'Maharashtra', '400002'),

-- (15, '12 Park Street', 'Kolkata', 'West Bengal', '700016'),
-- (15, '9 Camac Street, Flat 301', 'Kolkata', 'West Bengal', '700017'),
-- (15, '88 Salt Lake Sector 1', 'Kolkata', 'West Bengal', '700064'),

-- (16, '56 Brigade Road', 'Bengaluru', 'Karnataka', '560001'),
-- (16, '77 MG Road', 'Bengaluru', 'Karnataka', '560002'),

-- (17, '101 Charminar Street', 'Hyderabad', 'Telangana', '500002'),
-- (17, '88 Banjara Hills Road 2', 'Hyderabad', 'Telangana', '500034'),

-- (18, '12 Connaught Place', 'New Delhi', 'Delhi', '110001'),
-- (18, '45 Lajpat Nagar', 'New Delhi', 'Delhi', '110024'),
-- (18, '88 Karol Bagh', 'New Delhi', 'Delhi', '110005'),

-- (19, '77 Law Garden Road', 'Ahmedabad', 'Gujarat', '380009'),
-- (19, '11 CG Road', 'Ahmedabad', 'Gujarat', '380006'),

-- (20, '55 FC Road', 'Pune', 'Maharashtra', '411004'),
-- (20, '99 JM Road', 'Pune', 'Maharashtra', '411005'),

-- (21, '33 Mount Road', 'Chennai', 'Tamil Nadu', '600002'),
-- (21, '22 T Nagar Street', 'Chennai', 'Tamil Nadu', '600017'),

-- (22, '44 Civil Lines', 'Jaipur', 'Rajasthan', '302006'),
-- (22, '67 MI Road', 'Jaipur', 'Rajasthan', '302001'),

-- (23, '100 MG Road', 'Indore', 'Madhya Pradesh', '452001'),
-- (23, '88 Rajwada Chowk', 'Indore', 'Madhya Pradesh', '452002'),
-- (23, '12 Vijay Nagar', 'Indore', 'Madhya Pradesh', '452010'),

-- (24, '56 VIP Road', 'Surat', 'Gujarat', '395003'),
-- (24, '22 Adajan', 'Surat', 'Gujarat', '395009'),

-- (25, '10 Marine Lines', 'Mumbai', 'Maharashtra', '400020'),
-- (25, '90 Andheri West', 'Mumbai', 'Maharashtra', '400053');
