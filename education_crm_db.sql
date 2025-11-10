-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: education_crm_db
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `created_date` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'2025-11-02','superadmin@gmail.com','Super  Admin','Anisha@123','ADMIN'),(2,'2025-11-02','anisha@gmail.com','Anisha','anisha@123','ADMIN');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course`
--

DROP TABLE IF EXISTS `course`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course` (
  `id` int NOT NULL AUTO_INCREMENT,
  `description` varchar(255) DEFAULT NULL,
  `discounted_price` varchar(255) DEFAULT NULL,
  `img_url` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `original_price` varchar(255) DEFAULT NULL,
  `updated_on` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course`
--

LOCK TABLES `course` WRITE;
/*!40000 ALTER TABLE `course` DISABLE KEYS */;
INSERT INTO `course` VALUES (2,'Master OOP, Collections & Streams','6500','/images/advanced_java.png','Advanced Java','8000','Last updated 1 hour ago'),(3,'Enterprise Java concepts: Servlets, JSP','7500','/images/java_ee.png','Java EE Essentials','9000','Last updated 2 hours ago'),(4,'Core Spring: DI, AOP, Beans','8500','/images/spring_framework.png','Spring Framework','10000','Last updated 5 mins ago'),(5,'Build REST APIs & microservices','10000','/images/spring_boot.png','Spring Boot Essentials','12000','Last updated 30 mins ago'),(6,'Database integration & ORM mapping','6000','/images/hibernate_jpa.png','Hibernate & JPA','7000','Last updated 10 mins ago'),(7,'Complete course: Frontend + Backend','12000','/images/fullstack_java.png','Full Stack Java Developer','15000','Last updated 1 day ago'),(8,'Learn threads, synchronization & parallelism','7000','/images/java_threads.png','Java Multithreading & Concurrency','8000','Last updated 20 mins ago'),(9,'Build REST APIs using Spring Boot','7500','/images/restful_java.png','RESTful Web Services in Java','9000','Last updated 2 days ago'),(10,'Learn microservices architecture with Spring','11000','/images/microservices.png','Microservices with Spring Boot','13000','Last updated 15 mins ago');
/*!40000 ALTER TABLE `course` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `id` int NOT NULL AUTO_INCREMENT,
  `city` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `phoneno` varchar(15) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKfopic1oh5oln2khj8eat6ino0` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (2,'Mumbai','priya.sharma@gmail.com','Priya Sharma','9123456789',NULL),(3,'Bangalore','aman.verma@gmail.com','Aman Verma','9988776655',NULL),(4,'Kolkata','sneha.singh@gmail.com','Sneha Singh','9090909090',NULL),(5,'Pune','rahul.mehta@gmail.com','Rahul Mehta','9812345678',NULL),(6,'Chennai','neha.gupta@gmail.com','Neha Gupta','9823456789',NULL),(7,'Lucknow','arjun.yadav@gmail.com','Arjun Yadav','9834567890',NULL),(8,'Ahmedabad','divya.patel@gmail.com','Divya Patel','9845678901',NULL),(9,'Jaipur','sahil.khan@gmail.com','Sahil Khan','9856789012',NULL),(10,'Hyderabad','pooja.rani@gmail.com','Pooja Rani','9867890123',NULL),(11,'Patna','ramesh.sinha@gmail.com','Ramesh Sinha','9878901234',NULL),(12,'Bhubaneswar','anjali.das@gmail.com','Anjali Das','9889012345',NULL),(13,'Surat','karan.malhotra@gmail.com','Karan Malhotra','9890123456',NULL),(14,'Indore','meena.joshi@gmail.com','Meena Joshi','9901234567',NULL),(15,'Nagpur','vikram.rao@gmail.com','Vikram Rao','9912345678',NULL),(16,'Ranchi','anishasingh5666@gmail.com','Anisha kumari','08102881984','Anisha@123'),(18,'Latehar','shrishty123@gmail.com','shrishty pandey',NULL,'Shiru@123'),(19,'Ranchi','ritesh@gmail.com','Ritesh','7004270485','Ritesh@123');
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` date DEFAULT NULL,
  `std_course` varchar(255) DEFAULT NULL,
  `std_email` varchar(255) DEFAULT NULL,
  `std_message` varchar(255) DEFAULT NULL,
  `std_name` varchar(255) DEFAULT NULL,
  `time` time(6) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
INSERT INTO `feedback` VALUES (1,'2025-11-04','Java Full Stack','anishasingh5666@gmail.com','Great learning experience and supportive mentors.','Anisha Kumari','10:00:00.000000',0),(2,'2025-11-04','Java Full Stack','fulkumari@gmail.com','Good platform to improve Java skills.','Ful Kumari','10:10:00.000000',1),(3,'2025-11-04','Java Full Stack','shrishtypandey@gmail.com','The course content is very practical and useful.','Shrishty Pandey','10:20:00.000000',1),(4,'2025-11-04','Java Full Stack','juliisingh666@gmail.com','Trainers explain everything clearly.','Julii Singh','10:30:00.000000',0),(5,'2025-11-04','Java Full Stack','Stepsyliquor7636@gmail.com','Really enjoying the hands-on projects.','Stepsy Liquor','10:40:00.000000',0),(6,'2025-11-04','Java Full Stack','rahul.sharma@gmail.com','The course helped me strengthen my backend skills.','Rahul Sharma','10:50:00.000000',0),(7,'2025-11-04','Java Full Stack','priya.kapoor@gmail.com','Very good explanation and live sessions.','Priya Kapoor','11:00:00.000000',0),(8,'2025-11-04','Java Full Stack','amit.verma@gmail.com','I learned full-stack concepts effectively.','Amit Verma','11:10:00.000000',0),(9,'2025-11-04','Java Full Stack','sneha.patil@gmail.com','The practice assignments were helpful.','Sneha Patil','11:20:00.000000',0),(10,'2025-11-04','Java Full Stack','arjun.iyer@gmail.com','Best course to start full stack development.','Arjun Iyer','11:30:00.000000',0),(11,'2025-11-04','Java Full Stack','ravi.das@gmail.com','Detailed and beginner-friendly content.','Ravi Das','11:40:00.000000',0),(12,'2025-11-04','Java Full Stack','neha.singh@gmail.com','Support team is always available for help.','Neha Singh','11:50:00.000000',0),(13,'2025-11-04','Java Full Stack','vikram.reddy@gmail.com','The course made me confident in Java backend.','Vikram Reddy','12:00:00.000000',0),(14,'2025-11-04','Java Full Stack','meena.patel@gmail.com','Best structured course I have taken.','Meena Patel','12:10:00.000000',0),(15,'2025-11-04','Java Full Stack','anil.yadav@gmail.com','Amazing and clear teaching approach.','Anil Yadav','12:20:00.000000',0),(16,'2025-11-04','Java Full Stack','divya.mishra@gmail.com','Every topic is explained with examples.','Divya Mishra','12:30:00.000000',0),(17,'2025-11-04','Java Full Stack','rohan.desai@gmail.com','Good coverage of both frontend and backend.','Rohan Desai','12:40:00.000000',0),(18,'2025-11-04','Java Full Stack','tanya.jain@gmail.com','Assignments and projects improved my skills.','Tanya Jain','12:50:00.000000',0),(19,'2025-11-04','Java Full Stack','sahil.khan@gmail.com','Great community and interactive sessions.','Sahil Khan','01:00:00.000000',0),(20,'2025-11-04','Java Full Stack','isha.gupta@gmail.com','Well-designed course with practical exposure.','Isha Gupta','01:10:00.000000',0);
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `follow_ups`
--

DROP TABLE IF EXISTS `follow_ups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `follow_ups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `employee_email` varchar(255) NOT NULL,
  `follow_up_date` varchar(255) NOT NULL,
  `phoneno` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKpbpjc3fcq6p6tewc2kwajc8e7` (`phoneno`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `follow_ups`
--

LOCK TABLES `follow_ups` WRITE;
/*!40000 ALTER TABLE `follow_ups` DISABLE KEYS */;
INSERT INTO `follow_ups` VALUES (22,'anishasingh5666@gmail.com','2025-11-01','9798123456'),(23,'anishasingh5666@gmail.com','2025-11-02','9823098765');
/*!40000 ALTER TABLE `follow_ups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inquiry`
--

DROP TABLE IF EXISTS `inquiry`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inquiry` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `customer_name` varchar(255) NOT NULL,
  `status` varchar(255) NOT NULL,
  `call_type` varchar(255) NOT NULL,
  `discussion` varchar(255) NOT NULL,
  `employee_email` varchar(255) NOT NULL,
  `inquery_type` varchar(255) NOT NULL,
  `inquiry_date` datetime(6) NOT NULL,
  `intrested_course` varchar(255) NOT NULL,
  `phoneno` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inquiry`
--

LOCK TABLES `inquiry` WRITE;
/*!40000 ALTER TABLE `inquiry` DISABLE KEYS */;
INSERT INTO `inquiry` VALUES (1,'Anisha kumari','Follow-up','Incoming','Student interested in Java Full Stack course','ritesh@gmail.com','Course Inquiry','2025-11-01 00:00:00.000000','Java Full Stack','08102881984'),(2,'ful kumari','Closed','Outgoing','Already enrolled in Python course','anishasingh5666@gmail.com','Course Inquiry','2025-10-28 00:00:00.000000','Python Full Stack','09575464757'),(3,'shrishty pandey','Pending','Incoming','Requested brochure for Cloud Computing','ritika@gmail.com','General Inquiry','2025-10-30 00:00:00.000000','Cloud Computing','9570234564'),(4,'julii singh','Follow-up','Outgoing','Asked about Java course fees','anishasingh5666@gmail.com','Course Inquiry','2025-10-29 00:00:00.000000','Java Full Stack','08105661984'),(5,'Stepsy liquor','Closed','Incoming','Interested but out of India','ritesh@gmail.com','Abroad Inquiry','2025-10-27 00:00:00.000000','Data Science','08484844495'),(6,'Rahul Sharma','Pending','Outgoing','Wants weekend batch details','anishasingh5666@gmail.com','Course Inquiry','2025-11-01 00:00:00.000000','MERN Stack','9876543210'),(7,'Priya Kapoor','Follow-up','Incoming','Asked for Java + React combo','ritesh@gmail.com','Course Inquiry','2025-10-25 00:00:00.000000','Java Full Stack','9898123456'),(8,'Amit Verma','Closed','Outgoing','Joined Full Stack Development course','ritika@gmail.com','Course Inquiry','2025-10-24 00:00:00.000000','MERN Stack','9765432109'),(9,'Sneha Patil','Pending','Incoming','Wants online class timing info','anishasingh5666@gmail.com','General Inquiry','2025-10-30 00:00:00.000000','Python Full Stack','9823456789'),(10,'Arjun Iyer','Follow-up','Outgoing','Asked for placement details','ritesh@gmail.com','Course Inquiry','2025-10-31 00:00:00.000000','Java Full Stack','9789012345'),(11,'Ravi Das','Closed','Incoming','Not interested currently','ritika@gmail.com','General Inquiry','2025-10-26 00:00:00.000000','MERN Stack','9832012345'),(12,'Neha Singh','Pending','Outgoing','Requested call back next week','anishasingh5666@gmail.com','Follow-up','2025-11-02 00:00:00.000000','Java Full Stack','9912345678'),(13,'Vikram Reddy','Follow-up','Incoming','Interested in placement support details','ritesh@gmail.com','Course Inquiry','2025-10-30 00:00:00.000000','Data Science','9845678901'),(14,'Meena Patel','Closed','Outgoing','Not reachable on provided number','ritika@gmail.com','General Inquiry','2025-10-29 00:00:00.000000','Python Full Stack','9897654321'),(15,'Anil Yadav','Follow-up','Incoming','Wants early morning batch','anishasingh5666@gmail.com','Course Inquiry','2025-11-01 00:00:00.000000','Java Full Stack','9798123456'),(16,'Divya Mishra','Pending','Outgoing','Will confirm by next week','ritesh@gmail.com','Follow-up','2025-10-27 00:00:00.000000','Cloud Computing','9823098765'),(17,'Rohan Desai','Closed','Incoming','Already joined another institute','ritika@gmail.com','Course Inquiry','2025-10-25 00:00:00.000000','Python Full Stack','9812340987'),(18,'Tanya Jain','Follow-up','Outgoing','Asked about internship options','anishasingh5666@gmail.com','Course Inquiry','2025-10-31 00:00:00.000000','MERN Stack','9876012345'),(19,'Sahil Khan','Pending','Incoming','Asked for syllabus details','ritesh@gmail.com','General Inquiry','2025-10-29 00:00:00.000000','Java Full Stack','9801234567'),(20,'Isha Gupta','Closed','Outgoing','Not interested currently','ritika@gmail.com','Course Inquiry','2025-10-28 00:00:00.000000','Cloud Computing','9856789012'),(23,'Isha Gupta','Intrested-(Follow Up)','Inbound Call','she want to join this batch','anishasingh5666@gmail.com','Social_media','2025-11-01 20:50:14.425000','Java EE Essentials','9856789012'),(24,'Anil Yadav','Intrested-(Follow Up)','Inbound Call','He will talk tommorrow','anishasingh5666@gmail.com','call','2025-11-01 21:02:37.630000','Full Stack Java Developer','9798123456'),(25,'Divya Mishra','Intrested-(Follow Up)','Inbound Call','She want python course','anishasingh5666@gmail.com','call','2025-11-01 21:18:53.802000','other','9823098765'),(26,'Isha Gupta','Purchased-(Closed)','Outbound Call','course purchased','anishasingh5666@gmail.com','call','2025-11-01 21:50:05.663000','Java EE Essentials','9856789012');
/*!40000 ALTER TABLE `inquiry` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `course_name` varchar(255) DEFAULT NULL,
  `course_price` varchar(255) DEFAULT NULL,
  `date_of_purchase` varchar(255) DEFAULT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `rzp_payment_id` varchar(255) DEFAULT NULL,
  `user_email` varchar(255) DEFAULT NULL,
  `employee_email` varchar(255) DEFAULT 'Website',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'Microservices with Spring Boot','11000','23/10/2025, 11:23:20 pm','order_RX0ILigbpbUx1Q','pay_RX0I3rsMmtKHj3','anishasingh5666@gmail.com',NULL),(2,'Spring Boot Essentials','10000','23/10/2025, 11:27:41 pm','order_RX0Mvls97eqcub','pay_RX0MbRf9zPxSMu','anishasingh5666@gmail.com',NULL),(3,'Spring Boot Essentials','10000','24/10/2025, 01:40:16 pm','order_RXEta3tiKihmPf','pay_RXEtH8WE68MUJv','anishasingh5666@gmail.com',NULL),(4,'Java EE Essentials','7500','23/10/2025, 11:23:20 pm','952bd954-1f31-4747-b683-bfdce39cd1b9','cash','fulkumari@gmail.com','anishasingh5666@gmail.com'),(5,'Advanced Java','6500','24/10/2025, 01:40:16 pm','order_RZb7UCNhp2GHLR','pay_RZb7AWvZM8nsjM','anishasingh5666@gmail.com',NULL),(6,'Spring Boot Essentials','10000','22/10/2025, 01:40:16 pm','4e6450f2-ad08-4ea0-b359-0e33ed730246','phonepay Transaction','Stepsyliquor7636@gmail.com','ritesh@gmail.com'),(7,'RESTful Web Services in Java','7500','21/10/2025, 01:40:16 pm','4632fa5b-86fe-4641-9a56-2e6903d86843','gpay','fulkumari@gmail.com','ritesh@gmail.com');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `city` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `phoneno` varchar(255) DEFAULT NULL,
  `ban_status` bit(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Ranchi','anishasingh5666@gmail.com','Anisha kumari','Anisha@123','08102881984',_binary '\0'),(2,'latehar','fulkumari@gmail.com','ful kumari','Fulkumari@123','09575464757',_binary '\0'),(3,'Daltonganj','shrishtypandey@gmail.com','shrishty pandey','Shiru@123','9570234564',_binary '\0'),(4,'Ranchi','juliisingh666@gmail.com','julii singh','Juli@123','08105661984',_binary '\0'),(5,'new york','Stepsyliquor7636@gmail.com','Stepsy liquor','Stepsy@123','08484844495',_binary '\0'),(6,'Delhi','rahul.sharma@gmail.com','Rahul Sharma','rahul123','9876543210',_binary '\0'),(7,'Mumbai','priya.kapoor@gmail.com','Priya Kapoor','priya123','9898123456',_binary '\0'),(8,'Bangalore','amit.verma@gmail.com','Amit Verma','amit123','9765432109',_binary '\0'),(9,'Pune','sneha.patil@gmail.com','Sneha Patil','sneha123','9823456789',_binary '\0'),(10,'Chennai','arjun.iyer@gmail.com','Arjun Iyer','arjun123','9789012345',_binary '\0'),(11,'Kolkata','ravi.das@gmail.com','Ravi Das','ravi123','9832012345',_binary '\0'),(12,'Jaipur','neha.singh@gmail.com','Neha Singh','neha123','9912345678',_binary '\0'),(13,'Hyderabad','vikram.reddy@gmail.com','Vikram Reddy','vikram123','9845678901',_binary '\0'),(14,'Ahmedabad','meena.patel@gmail.com','Meena Patel','meena123','9897654321',_binary '\0'),(15,'Lucknow','anil.yadav@gmail.com','Anil Yadav','anil123','9798123456',_binary '\0'),(16,'Bhopal','divya.mishra@gmail.com','Divya Mishra','divya123','9823098765',_binary '\0'),(17,'Surat','rohan.desai@gmail.com','Rohan Desai','rohan123','9812340987',_binary '\0'),(18,'Indore','tanya.jain@gmail.com','Tanya Jain','tanya123','9876012345',_binary '\0'),(19,'Noida','sahil.khan@gmail.com','Sahil Khan','sahil123','9801234567',_binary '\0'),(20,'Chandigarh','isha.gupta@gmail.com','Isha Gupta','isha123','9856789012',_binary '\0');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-10 23:59:01
