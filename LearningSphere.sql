-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: learnsphere_db
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `academic_terms`
--

DROP TABLE IF EXISTS `academic_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `academic_terms` (
  `term_id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `term_code` varchar(20) NOT NULL,
  `term_name` varchar(120) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`term_id`),
  UNIQUE KEY `term_code` (`term_code`),
  CONSTRAINT `chk_term_dates` CHECK ((`end_date` > `start_date`))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `academic_terms`
--

LOCK TABLES `academic_terms` WRITE;
/*!40000 ALTER TABLE `academic_terms` DISABLE KEYS */;
INSERT INTO `academic_terms` VALUES (1,'2026-FALL','Fall 2026','2026-09-01','2026-12-20',1),(2,'2027-SPRING','Spring 2027','2027-01-15','2027-05-15',0);
/*!40000 ALTER TABLE `academic_terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assignment_submissions`
--

DROP TABLE IF EXISTS `assignment_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assignment_submissions` (
  `submission_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `assignment_id` bigint unsigned NOT NULL,
  `student_id` bigint unsigned NOT NULL,
  `attempt_number` smallint unsigned NOT NULL DEFAULT '1',
  `file_uri` varchar(600) NOT NULL,
  `submitted_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `submission_status` enum('SUBMITTED','LATE','GRADED','RETURNED') NOT NULL DEFAULT 'SUBMITTED',
  `score` decimal(7,2) DEFAULT NULL,
  `feedback` text,
  `graded_by` bigint unsigned DEFAULT NULL,
  `graded_at` datetime(3) DEFAULT NULL,
  PRIMARY KEY (`submission_id`),
  UNIQUE KEY `uq_assignment_student_attempt` (`assignment_id`,`student_id`,`attempt_number`),
  KEY `fk_sub_grader` (`graded_by`),
  KEY `idx_sub_assignment_time` (`assignment_id`,`submitted_at`),
  KEY `idx_sub_student_time` (`student_id`,`submitted_at`),
  CONSTRAINT `fk_sub_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`),
  CONSTRAINT `fk_sub_grader` FOREIGN KEY (`graded_by`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_sub_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `chk_submission_score` CHECK (((`score` is null) or (`score` >= 0)))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignment_submissions`
--

LOCK TABLES `assignment_submissions` WRITE;
/*!40000 ALTER TABLE `assignment_submissions` DISABLE KEYS */;
INSERT INTO `assignment_submissions` VALUES (1,1,1,1,'https://submissions.example.edu/2026/relational-design-mishal.pdf','2026-10-09 18:20:00.000','GRADED',92.00,NULL,4,'2026-10-12 10:00:00.000'),(2,1,2,1,'https://submissions.example.edu/2026/relational-design-amina.pdf','2026-10-10 21:15:00.000','GRADED',88.00,NULL,4,'2026-10-12 10:05:00.000'),(3,2,1,1,'https://submissions.example.edu/2026/sql-portfolio-mishal.pdf','2026-11-09 20:00:00.000','SUBMITTED',NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `assignment_submissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assignments`
--

DROP TABLE IF EXISTS `assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assignments` (
  `assignment_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `section_id` bigint unsigned NOT NULL,
  `created_by` bigint unsigned NOT NULL,
  `assignment_title` varchar(180) NOT NULL,
  `instructions` text,
  `max_score` decimal(7,2) NOT NULL,
  `available_from` datetime(3) NOT NULL,
  `due_at` datetime(3) NOT NULL,
  `late_policy` enum('ACCEPT_LATE','NO_LATE') NOT NULL DEFAULT 'NO_LATE',
  `assignment_status` enum('DRAFT','PUBLISHED','CLOSED') NOT NULL DEFAULT 'DRAFT',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`assignment_id`),
  KEY `fk_assign_creator` (`created_by`),
  KEY `idx_assign_section_status_due` (`section_id`,`assignment_status`,`due_at`),
  CONSTRAINT `fk_assign_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_assign_section` FOREIGN KEY (`section_id`) REFERENCES `course_sections` (`section_id`),
  CONSTRAINT `chk_assignment_dates` CHECK ((`due_at` > `available_from`)),
  CONSTRAINT `chk_assignment_score` CHECK ((`max_score` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignments`
--

LOCK TABLES `assignments` WRITE;
/*!40000 ALTER TABLE `assignments` DISABLE KEYS */;
INSERT INTO `assignments` VALUES (1,1,4,'Relational Schema Design','Design and normalize a small university database.',100.00,'2026-09-10 08:00:00.000','2026-10-10 23:59:59.000','ACCEPT_LATE','PUBLISHED','2026-12-12 23:34:23.745'),(2,1,4,'SQL Query Portfolio','Submit SQL queries and a short explanation.',100.00,'2026-10-12 08:00:00.000','2026-11-10 23:59:59.000','NO_LATE','PUBLISHED','2026-12-12 23:34:23.745'),(3,2,4,'Data Structure Analysis','Compare the time complexity of selected structures.',50.00,'2026-09-15 08:00:00.000','2026-10-15 23:59:59.000','ACCEPT_LATE','PUBLISHED','2026-12-12 23:34:23.745');
/*!40000 ALTER TABLE `assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `attendance_records`
--

DROP TABLE IF EXISTS `attendance_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `attendance_records` (
  `attendance_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `meeting_id` bigint unsigned NOT NULL,
  `student_id` bigint unsigned NOT NULL,
  `attendance_date` date NOT NULL,
  `status` enum('PRESENT','ABSENT','LATE','EXCUSED') NOT NULL DEFAULT 'PRESENT',
  `recorded_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`attendance_id`),
  UNIQUE KEY `uq_attendance` (`meeting_id`,`student_id`,`attendance_date`),
  KEY `idx_att_student_date` (`student_id`,`attendance_date`),
  CONSTRAINT `fk_att_meeting` FOREIGN KEY (`meeting_id`) REFERENCES `section_meetings` (`meeting_id`),
  CONSTRAINT `fk_att_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance_records`
--

LOCK TABLES `attendance_records` WRITE;
/*!40000 ALTER TABLE `attendance_records` DISABLE KEYS */;
INSERT INTO `attendance_records` VALUES (1,1,1,'2026-09-07','PRESENT','2026-12-12 23:34:23.700'),(2,1,2,'2026-09-07','PRESENT','2026-12-12 23:34:23.700'),(3,1,3,'2026-09-07','LATE','2026-12-12 23:34:23.700'),(4,2,1,'2026-09-09','PRESENT','2026-12-12 23:34:23.700'),(5,2,2,'2026-09-09','ABSENT','2026-12-12 23:34:23.700');
/*!40000 ALTER TABLE `attendance_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_modules`
--

DROP TABLE IF EXISTS `course_modules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_modules` (
  `module_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `section_id` bigint unsigned NOT NULL,
  `module_title` varchar(160) NOT NULL,
  `module_order` smallint unsigned NOT NULL,
  `published` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`module_id`),
  UNIQUE KEY `uq_section_module_order` (`section_id`,`module_order`),
  KEY `idx_modules_published` (`section_id`,`published`,`module_order`),
  CONSTRAINT `fk_modules_section` FOREIGN KEY (`section_id`) REFERENCES `course_sections` (`section_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_modules`
--

LOCK TABLES `course_modules` WRITE;
/*!40000 ALTER TABLE `course_modules` DISABLE KEYS */;
INSERT INTO `course_modules` VALUES (1,1,'Relational Model and SQL',1,1),(2,1,'Normalization and Functional Dependencies',2,1),(3,1,'Transactions and Concurrency Control',3,1),(4,2,'Linear Data Structures',1,1),(5,3,'Academic Writing Foundations',1,1);
/*!40000 ALTER TABLE `course_modules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_prerequisites`
--

DROP TABLE IF EXISTS `course_prerequisites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_prerequisites` (
  `prerequisite_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `course_id` bigint unsigned NOT NULL,
  `required_course_id` bigint unsigned NOT NULL,
  `minimum_grade_percent` decimal(5,2) NOT NULL DEFAULT '60.00',
  PRIMARY KEY (`prerequisite_id`),
  UNIQUE KEY `uq_course_prereq` (`course_id`,`required_course_id`),
  KEY `fk_prereq_required` (`required_course_id`),
  CONSTRAINT `fk_prereq_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`),
  CONSTRAINT `fk_prereq_required` FOREIGN KEY (`required_course_id`) REFERENCES `courses` (`course_id`),
  CONSTRAINT `chk_prereq_grade` CHECK ((`minimum_grade_percent` between 0 and 100)),
  CONSTRAINT `chk_prereq_not_self` CHECK ((`course_id` <> `required_course_id`))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_prerequisites`
--

LOCK TABLES `course_prerequisites` WRITE;
/*!40000 ALTER TABLE `course_prerequisites` DISABLE KEYS */;
INSERT INTO `course_prerequisites` VALUES (1,1,2,60.00);
/*!40000 ALTER TABLE `course_prerequisites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_sections`
--

DROP TABLE IF EXISTS `course_sections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_sections` (
  `section_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `course_id` bigint unsigned NOT NULL,
  `instructor_id` bigint unsigned NOT NULL,
  `term_code` varchar(20) NOT NULL,
  `section_code` varchar(20) NOT NULL,
  `capacity` int unsigned NOT NULL,
  `enrolled_count` int unsigned NOT NULL DEFAULT '0',
  `section_status` enum('OPEN','CLOSED','COMPLETED') NOT NULL DEFAULT 'OPEN',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`section_id`),
  UNIQUE KEY `uq_course_term_section` (`course_id`,`term_code`,`section_code`),
  KEY `idx_sections_term_status` (`term_code`,`section_status`),
  KEY `idx_sections_instructor_term` (`instructor_id`,`term_code`),
  CONSTRAINT `fk_sections_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`),
  CONSTRAINT `fk_sections_instructor` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `chk_section_capacity` CHECK ((`capacity` > 0)),
  CONSTRAINT `chk_section_enrollment` CHECK ((`enrolled_count` <= `capacity`))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_sections`
--

LOCK TABLES `course_sections` WRITE;
/*!40000 ALTER TABLE `course_sections` DISABLE KEYS */;
INSERT INTO `course_sections` VALUES (1,1,4,'2026-FALL','A',120,3,'OPEN','2026-12-12 23:34:23.646'),(2,2,4,'2026-FALL','A',80,1,'OPEN','2026-12-12 23:34:23.646'),(3,3,5,'2026-FALL','B',100,1,'OPEN','2026-12-12 23:34:23.646');
/*!40000 ALTER TABLE `course_sections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `course_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `course_code` varchar(20) NOT NULL,
  `course_title` varchar(160) NOT NULL,
  `description` text,
  `department_id` smallint unsigned NOT NULL,
  `credit_units` tinyint unsigned NOT NULL,
  `course_status` enum('ACTIVE','ARCHIVED') NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`course_id`),
  UNIQUE KEY `course_code` (`course_code`),
  KEY `idx_courses_department_status` (`department_id`,`course_status`),
  CONSTRAINT `fk_courses_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  CONSTRAINT `chk_course_credits` CHECK ((`credit_units` between 1 and 8))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES (1,'CS301','Database Systems','Relational database design, SQL, transactions and optimization.',1,3,'ACTIVE','2026-12-12 23:34:23.629'),(2,'CS205','Data Structures','Core data structures and algorithmic analysis.',1,3,'ACTIVE','2026-12-12 23:34:23.629'),(3,'ENG110','Academic English','Academic reading, writing and communication.',2,2,'ACTIVE','2026-12-12 23:34:23.629');
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departments`
--

DROP TABLE IF EXISTS `departments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `departments` (
  `department_id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `department_name` varchar(120) NOT NULL,
  `department_code` varchar(15) NOT NULL,
  PRIMARY KEY (`department_id`),
  UNIQUE KEY `department_name` (`department_name`),
  UNIQUE KEY `department_code` (`department_code`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departments`
--

LOCK TABLES `departments` WRITE;
/*!40000 ALTER TABLE `departments` DISABLE KEYS */;
INSERT INTO `departments` VALUES (1,'School of Computer Science','SCS'),(2,'School of Languages','SL');
/*!40000 ALTER TABLE `departments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussion_forums`
--

DROP TABLE IF EXISTS `discussion_forums`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discussion_forums` (
  `forum_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `section_id` bigint unsigned NOT NULL,
  `forum_title` varchar(180) NOT NULL,
  `forum_description` text,
  `created_by` bigint unsigned NOT NULL,
  `is_locked` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`forum_id`),
  KEY `fk_forum_creator` (`created_by`),
  KEY `idx_forum_section` (`section_id`,`created_at`),
  CONSTRAINT `fk_forum_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_forum_section` FOREIGN KEY (`section_id`) REFERENCES `course_sections` (`section_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussion_forums`
--

LOCK TABLES `discussion_forums` WRITE;
/*!40000 ALTER TABLE `discussion_forums` DISABLE KEYS */;
INSERT INTO `discussion_forums` VALUES (1,1,'Week 1: Relational Model Q&A','Ask questions about the relational model.',4,0,'2026-12-12 23:34:23.728'),(2,2,'Data Structures Help','Peer discussion for data structures topics.',4,0,'2026-12-12 23:34:23.728');
/*!40000 ALTER TABLE `discussion_forums` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollments`
--

DROP TABLE IF EXISTS `enrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollments` (
  `enrollment_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `section_id` bigint unsigned NOT NULL,
  `student_id` bigint unsigned NOT NULL,
  `enrollment_status` enum('ENROLLED','DROPPED','COMPLETED') NOT NULL DEFAULT 'ENROLLED',
  `enrolled_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`enrollment_id`),
  UNIQUE KEY `uq_section_student` (`section_id`,`student_id`),
  KEY `idx_enroll_student_status` (`student_id`,`enrollment_status`),
  KEY `idx_enroll_section_status` (`section_id`,`enrollment_status`),
  CONSTRAINT `fk_enroll_section` FOREIGN KEY (`section_id`) REFERENCES `course_sections` (`section_id`),
  CONSTRAINT `fk_enroll_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollments`
--

LOCK TABLES `enrollments` WRITE;
/*!40000 ALTER TABLE `enrollments` DISABLE KEYS */;
INSERT INTO `enrollments` VALUES (1,1,1,'ENROLLED','2026-12-12 23:34:23.662'),(2,1,2,'ENROLLED','2026-12-12 23:34:23.662'),(3,1,3,'ENROLLED','2026-12-12 23:34:23.662'),(4,2,1,'ENROLLED','2026-12-12 23:34:23.662'),(5,3,2,'ENROLLED','2026-12-12 23:34:23.662');
/*!40000 ALTER TABLE `enrollments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exam_answers`
--

DROP TABLE IF EXISTS `exam_answers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam_answers` (
  `answer_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `attempt_id` bigint unsigned NOT NULL,
  `question_id` bigint unsigned NOT NULL,
  `answer_text` text,
  `selected_option` char(1) DEFAULT NULL,
  `awarded_points` decimal(7,2) NOT NULL DEFAULT '0.00',
  `saved_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`answer_id`),
  UNIQUE KEY `uq_attempt_question` (`attempt_id`,`question_id`),
  KEY `idx_answers_question` (`question_id`),
  CONSTRAINT `fk_answer_attempt` FOREIGN KEY (`attempt_id`) REFERENCES `exam_attempts` (`attempt_id`),
  CONSTRAINT `fk_answer_question` FOREIGN KEY (`question_id`) REFERENCES `exam_questions` (`question_id`),
  CONSTRAINT `chk_awarded_points` CHECK ((`awarded_points` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam_answers`
--

LOCK TABLES `exam_answers` WRITE;
/*!40000 ALTER TABLE `exam_answers` DISABLE KEYS */;
INSERT INTO `exam_answers` VALUES (1,1,1,NULL,'A',20.00,'2026-12-12 23:34:23.810'),(2,1,2,NULL,'B',20.00,'2026-12-12 23:34:23.810'),(3,2,1,NULL,'A',20.00,'2026-12-12 23:34:23.810'),(4,2,2,NULL,'B',20.00,'2026-12-12 23:34:23.810'),(5,3,5,NULL,'C',25.00,'2026-12-12 23:34:23.810'),(6,3,6,NULL,'B',25.00,'2026-12-12 23:34:23.810');
/*!40000 ALTER TABLE `exam_answers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exam_attempts`
--

DROP TABLE IF EXISTS `exam_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam_attempts` (
  `attempt_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `exam_id` bigint unsigned NOT NULL,
  `student_id` bigint unsigned NOT NULL,
  `attempt_status` enum('IN_PROGRESS','SUBMITTED','AUTO_GRADED','UNDER_REVIEW') NOT NULL DEFAULT 'IN_PROGRESS',
  `started_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `submitted_at` datetime(3) DEFAULT NULL,
  `score` decimal(7,2) DEFAULT NULL,
  PRIMARY KEY (`attempt_id`),
  UNIQUE KEY `uq_exam_student` (`exam_id`,`student_id`),
  KEY `idx_attempt_exam_status` (`exam_id`,`attempt_status`),
  KEY `idx_attempt_student_status` (`student_id`,`attempt_status`),
  CONSTRAINT `fk_attempt_exam` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`exam_id`),
  CONSTRAINT `fk_attempt_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `chk_attempt_score` CHECK (((`score` is null) or (`score` >= 0)))
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam_attempts`
--

LOCK TABLES `exam_attempts` WRITE;
/*!40000 ALTER TABLE `exam_attempts` DISABLE KEYS */;
INSERT INTO `exam_attempts` VALUES (1,1,1,'AUTO_GRADED','2026-10-20 09:02:00.000','2026-10-20 10:15:00.000',40.00),(2,1,2,'AUTO_GRADED','2026-10-20 09:01:00.000','2026-10-20 10:12:00.000',40.00),(3,2,1,'AUTO_GRADED','2026-10-22 09:03:00.000','2026-10-22 09:35:00.000',50.00);
/*!40000 ALTER TABLE `exam_attempts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exam_questions`
--

DROP TABLE IF EXISTS `exam_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam_questions` (
  `question_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `exam_id` bigint unsigned NOT NULL,
  `question_text` text NOT NULL,
  `question_type` enum('MCQ','SHORT_ANSWER','ESSAY') NOT NULL,
  `points` decimal(7,2) NOT NULL,
  `correct_option` char(1) DEFAULT NULL,
  `question_order` smallint unsigned NOT NULL,
  PRIMARY KEY (`question_id`),
  UNIQUE KEY `uq_exam_question_order` (`exam_id`,`question_order`),
  KEY `idx_questions_exam` (`exam_id`,`question_order`),
  CONSTRAINT `fk_question_exam` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`exam_id`),
  CONSTRAINT `chk_question_points` CHECK ((`points` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam_questions`
--

LOCK TABLES `exam_questions` WRITE;
/*!40000 ALTER TABLE `exam_questions` DISABLE KEYS */;
INSERT INTO `exam_questions` VALUES (1,1,'Which key uniquely identifies a tuple in a relation?','MCQ',20.00,'A',1),(2,1,'Which normal form removes partial functional dependencies?','MCQ',20.00,'B',2),(3,1,'Explain the purpose of a database transaction.','SHORT_ANSWER',30.00,NULL,3),(4,1,'Describe how row-level locking helps concurrent updates.','ESSAY',30.00,NULL,4),(5,2,'Which data structure follows FIFO order?','MCQ',25.00,'C',1),(6,2,'What is the average search complexity of binary search on sorted data?','MCQ',25.00,'B',2);
/*!40000 ALTER TABLE `exam_questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exams`
--

DROP TABLE IF EXISTS `exams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exams` (
  `exam_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `section_id` bigint unsigned NOT NULL,
  `exam_title` varchar(180) NOT NULL,
  `opens_at` datetime(3) NOT NULL,
  `closes_at` datetime(3) NOT NULL,
  `duration_minutes` smallint unsigned NOT NULL,
  `max_score` decimal(7,2) NOT NULL,
  `exam_status` enum('DRAFT','SCHEDULED','OPEN','CLOSED') NOT NULL DEFAULT 'DRAFT',
  PRIMARY KEY (`exam_id`),
  KEY `idx_exam_section_window` (`section_id`,`opens_at`,`closes_at`),
  KEY `idx_exam_status_window` (`exam_status`,`opens_at`,`closes_at`),
  CONSTRAINT `fk_exam_section` FOREIGN KEY (`section_id`) REFERENCES `course_sections` (`section_id`),
  CONSTRAINT `chk_exam_duration` CHECK ((`duration_minutes` > 0)),
  CONSTRAINT `chk_exam_score` CHECK ((`max_score` > 0)),
  CONSTRAINT `chk_exam_window` CHECK ((`closes_at` > `opens_at`))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exams`
--

LOCK TABLES `exams` WRITE;
/*!40000 ALTER TABLE `exams` DISABLE KEYS */;
INSERT INTO `exams` VALUES (1,1,'Database Systems Midterm Examination','2026-10-20 09:00:00.000','2026-10-20 11:00:00.000',90,100.00,'CLOSED'),(2,2,'Data Structures Quiz 1','2026-10-22 09:00:00.000','2026-10-22 10:00:00.000',45,50.00,'CLOSED');
/*!40000 ALTER TABLE `exams` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum_posts`
--

DROP TABLE IF EXISTS `forum_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `forum_posts` (
  `post_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `forum_id` bigint unsigned NOT NULL,
  `parent_post_id` bigint unsigned DEFAULT NULL,
  `author_id` bigint unsigned NOT NULL,
  `post_body` text NOT NULL,
  `posted_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `edited_at` datetime(3) DEFAULT NULL,
  `is_deleted` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`post_id`),
  KEY `fk_post_author` (`author_id`),
  KEY `idx_post_forum_time` (`forum_id`,`posted_at`),
  KEY `idx_post_parent` (`parent_post_id`),
  CONSTRAINT `fk_post_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_post_forum` FOREIGN KEY (`forum_id`) REFERENCES `discussion_forums` (`forum_id`),
  CONSTRAINT `fk_post_parent` FOREIGN KEY (`parent_post_id`) REFERENCES `forum_posts` (`post_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum_posts`
--

LOCK TABLES `forum_posts` WRITE;
/*!40000 ALTER TABLE `forum_posts` DISABLE KEYS */;
INSERT INTO `forum_posts` VALUES (1,1,NULL,1,'What is the difference between a primary key and a candidate key?','2026-12-12 23:34:23.737',NULL,0),(2,1,1,4,'A candidate key is any minimal superkey; a primary key is the one chosen.','2026-12-12 23:34:23.737',NULL,0),(3,2,NULL,2,'Is a linked list always better than an array for inserts?','2026-12-12 23:34:23.737',NULL,0);
/*!40000 ALTER TABLE `forum_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grade_audit`
--

DROP TABLE IF EXISTS `grade_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grade_audit` (
  `audit_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `grade_id` bigint unsigned NOT NULL,
  `action_type` enum('INSERT','UPDATE') NOT NULL,
  `old_score` decimal(7,2) DEFAULT NULL,
  `new_score` decimal(7,2) NOT NULL,
  `changed_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `changed_by` varchar(128) NOT NULL DEFAULT 'database_trigger',
  PRIMARY KEY (`audit_id`),
  KEY `idx_grade_audit_grade_time` (`grade_id`,`changed_at`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grade_audit`
--

LOCK TABLES `grade_audit` WRITE;
/*!40000 ALTER TABLE `grade_audit` DISABLE KEYS */;
INSERT INTO `grade_audit` VALUES (1,1,'INSERT',NULL,92.00,'2026-12-12 23:34:23.820','database_trigger'),(2,2,'INSERT',NULL,88.00,'2026-12-12 23:34:23.820','database_trigger'),(3,3,'INSERT',NULL,40.00,'2026-12-12 23:34:23.820','database_trigger'),(4,4,'INSERT',NULL,40.00,'2026-12-12 23:34:23.820','database_trigger'),(5,5,'INSERT',NULL,50.00,'2026-12-12 23:34:23.820','database_trigger');
/*!40000 ALTER TABLE `grade_audit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grade_records`
--

DROP TABLE IF EXISTS `grade_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grade_records` (
  `grade_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint unsigned NOT NULL,
  `section_id` bigint unsigned NOT NULL,
  `assessment_type` enum('ASSIGNMENT','EXAM','FINAL') NOT NULL,
  `assessment_id` bigint unsigned NOT NULL,
  `score` decimal(7,2) NOT NULL,
  `max_score` decimal(7,2) NOT NULL,
  `computed_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`grade_id`),
  UNIQUE KEY `uq_grade_source` (`student_id`,`section_id`,`assessment_type`,`assessment_id`),
  KEY `idx_grade_student_section` (`student_id`,`section_id`),
  KEY `idx_grade_section_type` (`section_id`,`assessment_type`),
  CONSTRAINT `fk_grade_section` FOREIGN KEY (`section_id`) REFERENCES `course_sections` (`section_id`),
  CONSTRAINT `fk_grade_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `chk_grade_values` CHECK (((`score` >= 0) and (`max_score` > 0) and (`score` <= `max_score`)))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grade_records`
--

LOCK TABLES `grade_records` WRITE;
/*!40000 ALTER TABLE `grade_records` DISABLE KEYS */;
INSERT INTO `grade_records` VALUES (1,1,1,'ASSIGNMENT',1,92.00,100.00,'2026-12-12 23:34:23.820'),(2,2,1,'ASSIGNMENT',1,88.00,100.00,'2026-12-12 23:34:23.820'),(3,1,1,'EXAM',1,40.00,100.00,'2026-12-12 23:34:23.820'),(4,2,1,'EXAM',1,40.00,100.00,'2026-12-12 23:34:23.820'),(5,1,2,'EXAM',2,50.00,50.00,'2026-12-12 23:34:23.820');
/*!40000 ALTER TABLE `grade_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grading_rubrics`
--

DROP TABLE IF EXISTS `grading_rubrics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `grading_rubrics` (
  `rubric_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `assignment_id` bigint unsigned DEFAULT NULL,
  `exam_id` bigint unsigned DEFAULT NULL,
  `rubric_title` varchar(180) NOT NULL,
  `total_points` decimal(7,2) NOT NULL,
  `created_by` bigint unsigned NOT NULL,
  PRIMARY KEY (`rubric_id`),
  KEY `fk_rubric_assignment` (`assignment_id`),
  KEY `fk_rubric_exam` (`exam_id`),
  KEY `fk_rubric_creator` (`created_by`),
  CONSTRAINT `fk_rubric_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`assignment_id`),
  CONSTRAINT `fk_rubric_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_rubric_exam` FOREIGN KEY (`exam_id`) REFERENCES `exams` (`exam_id`),
  CONSTRAINT `chk_rubric_points` CHECK ((`total_points` > 0)),
  CONSTRAINT `chk_rubric_target` CHECK ((((`assignment_id` is not null) and (`exam_id` is null)) or ((`assignment_id` is null) and (`exam_id` is not null))))
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grading_rubrics`
--

LOCK TABLES `grading_rubrics` WRITE;
/*!40000 ALTER TABLE `grading_rubrics` DISABLE KEYS */;
INSERT INTO `grading_rubrics` VALUES (1,1,NULL,'Relational Schema Design Rubric',100.00,4),(2,NULL,1,'Database Midterm Rubric',100.00,4);
/*!40000 ALTER TABLE `grading_rubrics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `instructor_profiles`
--

DROP TABLE IF EXISTS `instructor_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instructor_profiles` (
  `profile_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `office_location` varchar(120) DEFAULT NULL,
  `office_hours` varchar(255) DEFAULT NULL,
  `bio` text,
  `highest_degree` varchar(120) DEFAULT NULL,
  PRIMARY KEY (`profile_id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `fk_instr_profile_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instructor_profiles`
--

LOCK TABLES `instructor_profiles` WRITE;
/*!40000 ALTER TABLE `instructor_profiles` DISABLE KEYS */;
INSERT INTO `instructor_profiles` VALUES (1,4,'SCS-214','Mon/Wed 14:00-16:00',NULL,'PhD Computer Science'),(2,5,'SL-108','Tue/Thu 10:00-12:00',NULL,'PhD Applied Linguistics');
/*!40000 ALTER TABLE `instructor_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `learning_materials`
--

DROP TABLE IF EXISTS `learning_materials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `learning_materials` (
  `material_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `module_id` bigint unsigned NOT NULL,
  `uploaded_by` bigint unsigned NOT NULL,
  `material_title` varchar(180) NOT NULL,
  `material_type` enum('PDF','SLIDE','VIDEO','LINK','DOCUMENT','OTHER') NOT NULL,
  `storage_uri` varchar(600) NOT NULL,
  `file_size_bytes` bigint unsigned DEFAULT NULL,
  `published_at` datetime(3) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`material_id`),
  KEY `fk_material_uploader` (`uploaded_by`),
  KEY `idx_material_module_published` (`module_id`,`published_at`),
  KEY `idx_material_type_created` (`material_type`,`created_at`),
  CONSTRAINT `fk_material_module` FOREIGN KEY (`module_id`) REFERENCES `course_modules` (`module_id`),
  CONSTRAINT `fk_material_uploader` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `learning_materials`
--

LOCK TABLES `learning_materials` WRITE;
/*!40000 ALTER TABLE `learning_materials` DISABLE KEYS */;
INSERT INTO `learning_materials` VALUES (1,1,4,'Introduction to Relational Databases','PDF','https://files.example.edu/cs301/relational-intro.pdf',850000,'2026-09-05 09:00:00.000','2026-12-12 23:34:23.718'),(2,2,4,'Normalization Lecture Slides','SLIDE','https://files.example.edu/cs301/normalization.pptx',1200000,'2026-09-12 09:00:00.000','2026-12-12 23:34:23.718'),(3,3,4,'Transaction Processing Video','VIDEO','https://media.example.edu/cs301/transactions.mp4',45000000,'2026-09-19 09:00:00.000','2026-12-12 23:34:23.718'),(4,4,4,'Stacks and Queues Notes','PDF','https://files.example.edu/cs205/stacks-queues.pdf',640000,'2026-09-07 09:00:00.000','2026-12-12 23:34:23.718');
/*!40000 ALTER TABLE `learning_materials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `role_id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `role_name` varchar(30) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `role_name` (`role_name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'STUDENT','Learner enrolled in university courses'),(2,'INSTRUCTOR','Academic staff member who teaches courses'),(3,'ADMIN','Platform administrator');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rubric_criteria`
--

DROP TABLE IF EXISTS `rubric_criteria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rubric_criteria` (
  `criterion_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `rubric_id` bigint unsigned NOT NULL,
  `criterion_label` varchar(180) NOT NULL,
  `criterion_description` text,
  `max_points` decimal(7,2) NOT NULL,
  `criterion_order` smallint unsigned NOT NULL,
  PRIMARY KEY (`criterion_id`),
  UNIQUE KEY `uq_rubric_criterion_order` (`rubric_id`,`criterion_order`),
  KEY `idx_criteria_rubric` (`rubric_id`,`criterion_order`),
  CONSTRAINT `fk_criterion_rubric` FOREIGN KEY (`rubric_id`) REFERENCES `grading_rubrics` (`rubric_id`),
  CONSTRAINT `chk_criterion_points` CHECK ((`max_points` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rubric_criteria`
--

LOCK TABLES `rubric_criteria` WRITE;
/*!40000 ALTER TABLE `rubric_criteria` DISABLE KEYS */;
INSERT INTO `rubric_criteria` VALUES (1,1,'Correctness','Schema correctly models entities and relationships.',40.00,1),(2,1,'Normalization','Schema is in 3NF or higher.',30.00,2),(3,1,'Documentation','Clear explanation of design decisions.',30.00,3),(4,2,'MCQ Accuracy','Correctness of multiple-choice responses.',40.00,1),(5,2,'Short Answer Quality','Clarity and accuracy of written answers.',30.00,2),(6,2,'Essay Depth','Depth and insight of essay responses.',30.00,3);
/*!40000 ALTER TABLE `rubric_criteria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `section_meetings`
--

DROP TABLE IF EXISTS `section_meetings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `section_meetings` (
  `meeting_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `section_id` bigint unsigned NOT NULL,
  `meeting_day` enum('MON','TUE','WED','THU','FRI','SAT','SUN') NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `room` varchar(60) DEFAULT NULL,
  `meeting_type` enum('LECTURE','LAB','TUTORIAL','SEMINAR') NOT NULL DEFAULT 'LECTURE',
  PRIMARY KEY (`meeting_id`),
  KEY `idx_meeting_section_day` (`section_id`,`meeting_day`),
  CONSTRAINT `fk_meeting_section` FOREIGN KEY (`section_id`) REFERENCES `course_sections` (`section_id`),
  CONSTRAINT `chk_meeting_times` CHECK ((`end_time` > `start_time`))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `section_meetings`
--

LOCK TABLES `section_meetings` WRITE;
/*!40000 ALTER TABLE `section_meetings` DISABLE KEYS */;
INSERT INTO `section_meetings` VALUES (1,1,'MON','09:00:00','10:30:00','SCS-101','LECTURE'),(2,1,'WED','09:00:00','10:30:00','SCS-101','LAB'),(3,2,'TUE','11:00:00','12:30:00','SCS-102','LECTURE'),(4,3,'THU','13:00:00','14:30:00','SL-201','SEMINAR');
/*!40000 ALTER TABLE `section_meetings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_profiles`
--

DROP TABLE IF EXISTS `student_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_profiles` (
  `profile_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `major_department_id` smallint unsigned DEFAULT NULL,
  `admission_year` smallint unsigned DEFAULT NULL,
  `expected_graduation_year` smallint unsigned DEFAULT NULL,
  `advisor_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`profile_id`),
  UNIQUE KEY `user_id` (`user_id`),
  KEY `fk_stu_profile_dept` (`major_department_id`),
  KEY `fk_stu_profile_advisor` (`advisor_id`),
  CONSTRAINT `fk_stu_profile_advisor` FOREIGN KEY (`advisor_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `fk_stu_profile_dept` FOREIGN KEY (`major_department_id`) REFERENCES `departments` (`department_id`),
  CONSTRAINT `fk_stu_profile_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_profiles`
--

LOCK TABLES `student_profiles` WRITE;
/*!40000 ALTER TABLE `student_profiles` DISABLE KEYS */;
INSERT INTO `student_profiles` VALUES (1,1,1,2024,2028,4),(2,2,1,2024,2028,4),(3,3,1,2024,2028,4);
/*!40000 ALTER TABLE `student_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `student_number` varchar(24) DEFAULT NULL,
  `full_name` varchar(120) NOT NULL,
  `email` varchar(160) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role_id` tinyint unsigned NOT NULL,
  `department_id` smallint unsigned DEFAULT NULL,
  `account_status` enum('ACTIVE','SUSPENDED','PENDING') NOT NULL DEFAULT 'ACTIVE',
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `updated_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3) ON UPDATE CURRENT_TIMESTAMP(3),
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `student_number` (`student_number`),
  KEY `idx_users_department_status` (`department_id`,`account_status`),
  KEY `idx_users_role_status` (`role_id`,`account_status`),
  CONSTRAINT `fk_users_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'202453080136','Mishal Naser Al','mishal.student@example.edu','$2y$demo_placeholder_student',1,1,'ACTIVE','2026-12-12 23:34:23.595','2026-12-12 23:34:23.595'),(2,'202453080201','Amina Rahman','amina.student@example.edu','$2y$demo_placeholder_student',1,1,'ACTIVE','2026-12-12 23:34:23.595','2026-12-12 23:34:23.595'),(3,'202453080202','Daniel Chen','daniel.student@example.edu','$2y$demo_placeholder_student',1,1,'ACTIVE','2026-12-12 23:34:23.595','2026-12-12 23:34:23.595'),(4,NULL,'Dr. Helen Carter','helen.carter@example.edu','$2y$demo_placeholder_instructor',2,1,'ACTIVE','2026-12-12 23:34:23.595','2026-12-12 23:34:23.595'),(5,NULL,'Prof. James Wilson','james.wilson@example.edu','$2y$demo_placeholder_instructor',2,2,'ACTIVE','2026-12-12 23:34:23.595','2026-12-12 23:34:23.595'),(6,NULL,'System Administrator','admin@example.edu','$2y$demo_placeholder_admin',3,1,'ACTIVE','2026-12-12 23:34:23.595','2026-12-12 23:34:23.595');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `view_assignment_status`
--

DROP TABLE IF EXISTS `view_assignment_status`;
/*!50001 DROP VIEW IF EXISTS `view_assignment_status`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_assignment_status` AS SELECT 
 1 AS `assignment_id`,
 1 AS `assignment_title`,
 1 AS `section_id`,
 1 AS `due_at`,
 1 AS `assignment_status`,
 1 AS `total_submissions`,
 1 AS `late_submissions`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_course_enrollment`
--

DROP TABLE IF EXISTS `view_course_enrollment`;
/*!50001 DROP VIEW IF EXISTS `view_course_enrollment`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_course_enrollment` AS SELECT 
 1 AS `section_id`,
 1 AS `course_code`,
 1 AS `course_title`,
 1 AS `term_code`,
 1 AS `section_code`,
 1 AS `capacity`,
 1 AS `enrolled_count`,
 1 AS `available_seats`,
 1 AS `section_status`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_exam_submission_status`
--

DROP TABLE IF EXISTS `view_exam_submission_status`;
/*!50001 DROP VIEW IF EXISTS `view_exam_submission_status`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_exam_submission_status` AS SELECT 
 1 AS `exam_id`,
 1 AS `exam_title`,
 1 AS `section_id`,
 1 AS `term_code`,
 1 AS `attempts_started`,
 1 AS `attempts_submitted`,
 1 AS `attempts_in_progress`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_student_attendance_summary`
--

DROP TABLE IF EXISTS `view_student_attendance_summary`;
/*!50001 DROP VIEW IF EXISTS `view_student_attendance_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_student_attendance_summary` AS SELECT 
 1 AS `user_id`,
 1 AS `full_name`,
 1 AS `section_id`,
 1 AS `course_code`,
 1 AS `total_meetings`,
 1 AS `present_count`,
 1 AS `late_count`,
 1 AS `absent_count`,
 1 AS `excused_count`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `view_student_course_grades`
--

DROP TABLE IF EXISTS `view_student_course_grades`;
/*!50001 DROP VIEW IF EXISTS `view_student_course_grades`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `view_student_course_grades` AS SELECT 
 1 AS `student_id`,
 1 AS `student_number`,
 1 AS `full_name`,
 1 AS `course_code`,
 1 AS `course_title`,
 1 AS `term_code`,
 1 AS `assessment_type`,
 1 AS `assessment_id`,
 1 AS `score`,
 1 AS `max_score`,
 1 AS `score_percent`,
 1 AS `computed_at`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `view_assignment_status`
--

/*!50001 DROP VIEW IF EXISTS `view_assignment_status`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_assignment_status` AS select `a`.`assignment_id` AS `assignment_id`,`a`.`assignment_title` AS `assignment_title`,`a`.`section_id` AS `section_id`,`a`.`due_at` AS `due_at`,`a`.`assignment_status` AS `assignment_status`,count(`sub`.`submission_id`) AS `total_submissions`,sum((`sub`.`submission_status` = 'LATE')) AS `late_submissions` from (`assignments` `a` left join `assignment_submissions` `sub` on((`sub`.`assignment_id` = `a`.`assignment_id`))) group by `a`.`assignment_id`,`a`.`assignment_title`,`a`.`section_id`,`a`.`due_at`,`a`.`assignment_status` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_course_enrollment`
--

/*!50001 DROP VIEW IF EXISTS `view_course_enrollment`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_course_enrollment` AS select `s`.`section_id` AS `section_id`,`c`.`course_code` AS `course_code`,`c`.`course_title` AS `course_title`,`s`.`term_code` AS `term_code`,`s`.`section_code` AS `section_code`,`s`.`capacity` AS `capacity`,`s`.`enrolled_count` AS `enrolled_count`,(`s`.`capacity` - `s`.`enrolled_count`) AS `available_seats`,`s`.`section_status` AS `section_status` from (`course_sections` `s` join `courses` `c` on((`c`.`course_id` = `s`.`course_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_exam_submission_status`
--

/*!50001 DROP VIEW IF EXISTS `view_exam_submission_status`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_exam_submission_status` AS select `e`.`exam_id` AS `exam_id`,`e`.`exam_title` AS `exam_title`,`s`.`section_id` AS `section_id`,`s`.`term_code` AS `term_code`,count(`ea`.`attempt_id`) AS `attempts_started`,sum((`ea`.`attempt_status` in ('SUBMITTED','AUTO_GRADED','UNDER_REVIEW'))) AS `attempts_submitted`,sum((`ea`.`attempt_status` = 'IN_PROGRESS')) AS `attempts_in_progress` from ((`exams` `e` join `course_sections` `s` on((`s`.`section_id` = `e`.`section_id`))) left join `exam_attempts` `ea` on((`ea`.`exam_id` = `e`.`exam_id`))) group by `e`.`exam_id`,`e`.`exam_title`,`s`.`section_id`,`s`.`term_code` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_student_attendance_summary`
--

/*!50001 DROP VIEW IF EXISTS `view_student_attendance_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_student_attendance_summary` AS select `u`.`user_id` AS `user_id`,`u`.`full_name` AS `full_name`,`cs`.`section_id` AS `section_id`,`c`.`course_code` AS `course_code`,count(`ar`.`attendance_id`) AS `total_meetings`,sum((`ar`.`status` = 'PRESENT')) AS `present_count`,sum((`ar`.`status` = 'LATE')) AS `late_count`,sum((`ar`.`status` = 'ABSENT')) AS `absent_count`,sum((`ar`.`status` = 'EXCUSED')) AS `excused_count` from ((((`attendance_records` `ar` join `users` `u` on((`u`.`user_id` = `ar`.`student_id`))) join `section_meetings` `sm` on((`sm`.`meeting_id` = `ar`.`meeting_id`))) join `course_sections` `cs` on((`cs`.`section_id` = `sm`.`section_id`))) join `courses` `c` on((`c`.`course_id` = `cs`.`course_id`))) group by `u`.`user_id`,`u`.`full_name`,`cs`.`section_id`,`c`.`course_code` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `view_student_course_grades`
--

/*!50001 DROP VIEW IF EXISTS `view_student_course_grades`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `view_student_course_grades` AS select `u`.`user_id` AS `student_id`,`u`.`student_number` AS `student_number`,`u`.`full_name` AS `full_name`,`c`.`course_code` AS `course_code`,`c`.`course_title` AS `course_title`,`s`.`term_code` AS `term_code`,`gr`.`assessment_type` AS `assessment_type`,`gr`.`assessment_id` AS `assessment_id`,`gr`.`score` AS `score`,`gr`.`max_score` AS `max_score`,round(((`gr`.`score` / `gr`.`max_score`) * 100),2) AS `score_percent`,`gr`.`computed_at` AS `computed_at` from (((`grade_records` `gr` join `users` `u` on((`u`.`user_id` = `gr`.`student_id`))) join `course_sections` `s` on((`s`.`section_id` = `gr`.`section_id`))) join `courses` `c` on((`c`.`course_id` = `s`.`course_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-13  0:48:38
