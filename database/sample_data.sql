INSERT INTO Customers VALUES
(1,'Alice Johnson','alice@mail.com','2023-01-12','9123456780','123 Elm St'),
(2,'Bob Smith','bob@mail.com','2023-02-19','9123456781','456 Oak St');

INSERT INTO Restaurants VALUES
(1,'Tasty Treats','Italian','Downtown','2022-12-01'),
(2,'Curry Corner','Indian','Uptown','2022-11-15');

INSERT INTO MenuItems VALUES
(1,1,'Margherita Pizza','Pizza',8.99,1),
(2,1,'Pasta Alfredo','Pasta',9.99,1),
(3,2,'Chicken Curry','Curry',7.99,1);

INSERT INTO Drivers VALUES
(1,'Dave Driver','9123400001','available','Downtown'),
(2,'Eva Rider','9123400002','busy','Uptown');

INSERT INTO Orders VALUES
(1,1,1,'2023-08-12 12:30:00','delivered',18.98),
(2,2,2,'2023-08-12 13:05:00','picked_up',7.99);

INSERT INTO OrderItems VALUES
(1,1,1,1,8.99),
(2,1,2,1,9.99),
(3,2,3,1,7.99);

INSERT INTO OrderAssignments VALUES
(1,1,1,'2023-08-12 12:35:00','2023-08-12 12:40:00','2023-08-12 12:55:00','delivered'),
(2,2,2,'2023-08-12 13:10:00','2023-08-12 13:15:00',NULL,'en_route');

INSERT INTO Feedback VALUES
(1,1,1,5,'Great service!','2023-08-12 13:30:00');
