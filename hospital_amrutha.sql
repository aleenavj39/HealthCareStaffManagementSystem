/*
SQLyog Community v13.1.6 (64 bit)
MySQL - 5.7.9 : Database - python_hospita_management
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`python_hospita_management` /*!40100 DEFAULT CHARACTER SET latin1 */;

USE `python_hospita_management`;

/*Table structure for table `appointments` */

DROP TABLE IF EXISTS `appointments`;

CREATE TABLE `appointments` (
  `appointment_id` int(11) NOT NULL AUTO_INCREMENT,
  `doctor_id` int(11) DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `appointment_date` varchar(30) DEFAULT NULL,
  `scheduling_id` int(11) DEFAULT NULL,
  `status` varchar(30) DEFAULT NULL,
  `image_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`appointment_id`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=latin1;

/*Data for the table `appointments` */

insert  into `appointments`(`appointment_id`,`doctor_id`,`patient_id`,`appointment_date`,`scheduling_id`,`status`,`image_id`) values 
(1,1,1,'2025-11-20',4,'paid',NULL),
(2,1,1,'2025-11-15',3,'pending',NULL),
(3,2,1,'2025-11-13',6,'paid',NULL),
(4,1,2,'2025-12-25',3,'paid',NULL),
(6,2,3,'2025-12-19',6,'paid',17),
(12,5,3,'2026-01-08',10,'paid',0);

/*Table structure for table `bookingmedicine` */

DROP TABLE IF EXISTS `bookingmedicine`;

CREATE TABLE `bookingmedicine` (
  `bookingmedicine_id` int(11) NOT NULL AUTO_INCREMENT,
  `prescription_id` int(11) DEFAULT NULL,
  `patient_id` int(11) DEFAULT NULL,
  `m_total` varchar(100) DEFAULT NULL,
  `m_status` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`bookingmedicine_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

/*Data for the table `bookingmedicine` */

insert  into `bookingmedicine`(`bookingmedicine_id`,`prescription_id`,`patient_id`,`m_total`,`m_status`) values 
(1,5,1,'6','Pending'),
(2,5,1,'8','Pending'),
(3,5,1,'0','Pending'),
(4,5,1,'24','Pending'),
(5,5,1,'9','Pending');

/*Table structure for table `bookingmedicinechilid` */

DROP TABLE IF EXISTS `bookingmedicinechilid`;

CREATE TABLE `bookingmedicinechilid` (
  `bookingmedicinechilid_id` int(11) NOT NULL AUTO_INCREMENT,
  `bookingmedicine_id` int(11) DEFAULT NULL,
  `medicine_id` int(11) DEFAULT NULL,
  `m_price` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`bookingmedicinechilid_id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;

/*Data for the table `bookingmedicinechilid` */

insert  into `bookingmedicinechilid`(`bookingmedicinechilid_id`,`bookingmedicine_id`,`medicine_id`,`m_price`) values 
(4,1,6,'4'),
(5,4,3,'3');

/*Table structure for table `category` */

DROP TABLE IF EXISTS `category`;

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL AUTO_INCREMENT,
  `category` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `category` */

/*Table structure for table `complaints` */

DROP TABLE IF EXISTS `complaints`;

CREATE TABLE `complaints` (
  `complaint_id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) DEFAULT NULL,
  `complaint` varchar(30) DEFAULT NULL,
  `reply` varchar(30) DEFAULT NULL,
  `date_time` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`complaint_id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

/*Data for the table `complaints` */

insert  into `complaints`(`complaint_id`,`patient_id`,`complaint`,`reply`,`date_time`) values 
(1,1,'I have an issues','okk','2025-11-24');

/*Table structure for table `departments` */

DROP TABLE IF EXISTS `departments`;

CREATE TABLE `departments` (
  `department_id` int(11) NOT NULL AUTO_INCREMENT,
  `hospital_id` int(11) DEFAULT NULL,
  `department_name` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`department_id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;

/*Data for the table `departments` */

insert  into `departments`(`department_id`,`hospital_id`,`department_name`) values 
(1,1,'Emergency'),
(2,1,'Neurology'),
(3,1,'Orthopedics'),
(4,1,'Dermatology'),
(5,1,'ENT'),
(8,2,'Venereology and Leprosy'),
(7,2,'Dermatology & Cosmetology'),
(9,2,'Aesthetic Dermatology ');

/*Table structure for table `diseases` */

DROP TABLE IF EXISTS `diseases`;

CREATE TABLE `diseases` (
  `disease_id` int(11) NOT NULL AUTO_INCREMENT,
  `doctor_id` int(11) DEFAULT NULL,
  `title` varchar(30) DEFAULT NULL,
  `description` varchar(10000) DEFAULT NULL,
  PRIMARY KEY (`disease_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

/*Data for the table `diseases` */

insert  into `diseases`(`disease_id`,`doctor_id`,`title`,`description`) values 
(1,1,'Osteoarthritis','A degenerative joint disease where cartilage wears away, causing pain, stiffness, and swelling. It commonly affects the knees, hips, and hands. '),
(2,1,'RheumatoidArthritis',' an autoimmune disease where the immune system attacks the lining of the joints, causing swelling, stiffness, and pain. It can lead to joint damage over time and also affect other parts of the body. Treatment focuses on reducing inflammation, managing symptoms, and slowing joint damage through medication, lifestyle changes like regular exercise and not smoking, and potentially supportive care. ');

/*Table structure for table `doctor` */

DROP TABLE IF EXISTS `doctor`;

CREATE TABLE `doctor` (
  `doctor_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `hospital_id` int(11) DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `dfirst_name` varchar(30) DEFAULT NULL,
  `dlast_name` varchar(30) DEFAULT NULL,
  `dplace` varchar(30) DEFAULT NULL,
  `dphone` varchar(30) DEFAULT NULL,
  `demail` varchar(30) DEFAULT NULL,
  `d_photo` varchar(100) DEFAULT NULL,
  `qualification` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`doctor_id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

/*Data for the table `doctor` */

insert  into `doctor`(`doctor_id`,`login_id`,`hospital_id`,`department_id`,`dfirst_name`,`dlast_name`,`dplace`,`dphone`,`demail`,`d_photo`,`qualification`) values 
(1,5,1,1,'Basil','tk','ijk','9061258798','basitk@gmail.com','static/images/900a9148-03b0-47da-b04b-aad755b4ba18team-3.jpg','ph.D, indian institute of technology by AICTE'),
(2,6,1,2,'Abhiya','pp','vadakara','8596235896','abhiya@gmail.com','static/images/2ff8f59c-5f49-4982-89a3-f14b2cd0a907testimonials-3.jpg','first class MBA accredited by AICTE'),
(3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(4,11,2,8,'Ancys','kc','kollam','7485151515','sh@gmail.com','static/images/938e8f0d-4901-400a-a007-c9f08429ce6bancy.png','Md Venereology'),
(5,12,2,9,'Aiswariya','Kammath','Kollam','7854151515','ai@gmail.com','static/images/057d8641-f4d0-45f0-b995-0a53d3de26e9Aiswarya20Kammath.png','Md Aesthetic Dermatology'),
(6,13,2,7,'AnathaKrishnan','vs','kaloor','7515155155','anna@gmail.com','static/images/78ba6afc-257b-47d0-9f1e-d91f0e9aba65arunck.jpg','Md Cosmetology');

/*Table structure for table `duplicates` */

DROP TABLE IF EXISTS `duplicates`;

CREATE TABLE `duplicates` (
  `duplicate_id` int(11) NOT NULL AUTO_INCREMENT,
  `medical_record_id` int(11) DEFAULT NULL,
  `fpath` varchar(1000) DEFAULT NULL,
  `dfile` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`duplicate_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `duplicates` */

/*Table structure for table `hospitals` */

DROP TABLE IF EXISTS `hospitals`;

CREATE TABLE `hospitals` (
  `hospital_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `hospital_name` varchar(30) DEFAULT NULL,
  `place` varchar(30) DEFAULT NULL,
  `landmark` varchar(30) DEFAULT NULL,
  `latitiude` varchar(30) DEFAULT NULL,
  `longitude` varchar(30) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(30) DEFAULT NULL,
  `status` varchar(30) DEFAULT NULL,
  `h_photo` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`hospital_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

/*Data for the table `hospitals` */

insert  into `hospitals`(`hospital_id`,`login_id`,`hospital_name`,`place`,`landmark`,`latitiude`,`longitude`,`phone`,`email`,`status`,`h_photo`) values 
(1,4,'Lessy','kallor','Near Kaloor metro statoin','9.992243','76.302194','9065852536','lessy@gmail.com','approved','static/images/1ad21cf6-078a-4e0b-a4e2-8cff71ce0e33hospital.webp'),
(2,9,'Ashoka nagar Hospital','ashoka nagar city','Near stadiuum link road','9.987786','76.272840','5151515558','hopsital@gmail.com','approved','static/images/26d1a875-73f5-4146-b6b6-0a86b2d08ee1hopsital.jpg');

/*Table structure for table `image` */

DROP TABLE IF EXISTS `image`;

CREATE TABLE `image` (
  `image_id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) DEFAULT NULL,
  `predict_image` varchar(1000) DEFAULT NULL,
  `predict_out` varchar(1000) DEFAULT NULL,
  `predict_date` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`image_id`)
) ENGINE=MyISAM AUTO_INCREMENT=18 DEFAULT CHARSET=latin1;

/*Data for the table `image` */

insert  into `image`(`image_id`,`patient_id`,`predict_image`,`predict_out`,`predict_date`) values 
(1,3,'static/images/d2684ca8-10f2-4242-8670-66ae7c6220e70_2.jpg','','2025-12-18'),
(2,3,'static/images/f972e79f-17e6-46c3-aa96-0c6c3fac72990_0.jpg','','2025-12-18'),
(3,3,'static/images/a19e137e-6923-4d32-a1c4-8b8a9be71353t-prurigo-nodularis-38.jpg','','2025-12-18'),
(4,3,'static/images/9f7932ef-d1c7-43fd-89bc-3267f0c0f0da0_3.jpg','','2025-12-18'),
(5,3,'static/images/fa525364-82c3-4f19-b806-a15c74a73f12ISIC_0024360.jpg','Basal Cell Carcinoma','2025-12-18'),
(6,3,'static/images/8f251168-310e-4190-a626-f6e61f016de3ISIC_6653311.jpg','Melanoma','2025-12-18'),
(7,3,'static/images/f159fe0c-ff7f-42ff-94cc-f0d31702ffcbISIC_0000006.jpg','Melanocytic Nevi','2025-12-18'),
(8,3,'static/images/81e50b93-37e8-4c4e-a686-7f318861022dISIC_0024691.jpg','Melanocytic Nevi','2025-12-18'),
(9,3,'static/images/faa81e0c-dbc9-4d96-8d9e-51b9931a30dd0_0.jpg','Melanocytic Nevi','2025-12-18'),
(10,3,'static/images/22c20cec-3e26-4d67-841b-64fd74b7a4530_0.jpg','Eczema','2025-12-18'),
(11,3,'static/images/5e8db834-eaef-4db7-a80f-b6867cfff55e0_1.jpg','Atopic Dermatitis','2025-12-18'),
(12,3,'static/images/b4f59476-5a0b-484a-ae1f-64e03c135311ISIC_0024331.jpg','Basal Cell Carcinoma','2025-12-18'),
(13,3,'static/images/af9c1f7b-fd93-4899-9d8f-106c22323e47ISIC_0000000.jpg','Melanocytic Nevi','2025-12-18'),
(14,3,'static/images/9b5727ad-c540-423c-abb6-13f78f5d06e2ISIC_6652710.jpg','Atopic Dermatitis','2025-12-18'),
(15,3,'static/images/dcce8a38-48d1-4593-a722-63577493395cISIC_6652978.jpg','Melanoma','2025-12-18'),
(16,3,'static/images/b322f700-2362-4864-a830-32f272129527ISIC_6652978.jpg','Melanoma','2025-12-18'),
(17,3,'static/images/989346b3-51c6-489f-a634-e1ab7dd132770_1.jpg','Eczema','2025-12-18');

/*Table structure for table `login` */

DROP TABLE IF EXISTS `login`;

CREATE TABLE `login` (
  `login_id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(30) DEFAULT NULL,
  `password` varchar(30) DEFAULT NULL,
  `user_type` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`login_id`)
) ENGINE=MyISAM AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;

/*Data for the table `login` */

insert  into `login`(`login_id`,`username`,`password`,`user_type`) values 
(1,'admin','admin','admin'),
(2,'balu','Balu@123','patient'),
(3,'jk','Jk@12345','pharmacy'),
(4,'lessy','Lessy@123','hospital'),
(5,'basil','Basil@123','doctor'),
(6,'abhiya','Abhiya@123','doctor'),
(7,'babu','Babu@123','patient'),
(8,'s','s','patient'),
(9,'hopsital@gmail.com','hoPPP665sital@gmail.com','hospital'),
(10,'pharmacy@gmail.com','P1harmacy@gmail.com','pharmacy'),
(11,'shgmailcom','S1h@gmail.com','doctor'),
(12,'ai@gmail.com','A2i@gmail.com','doctor'),
(13,'anna@gmail.com','A45nna@gmail.com','doctor');

/*Table structure for table `medical_records` */

DROP TABLE IF EXISTS `medical_records`;

CREATE TABLE `medical_records` (
  `medical_record_id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `uploaded_by` varchar(30) DEFAULT NULL,
  `file` varchar(500) DEFAULT NULL,
  `date_time` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`medical_record_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `medical_records` */

/*Table structure for table `medicine` */

DROP TABLE IF EXISTS `medicine`;

CREATE TABLE `medicine` (
  `medicine_id` int(11) NOT NULL AUTO_INCREMENT,
  `medicine_name` varchar(100) DEFAULT NULL,
  `m_category` varchar(100) DEFAULT NULL,
  `manufacturer` varchar(100) DEFAULT NULL,
  `batch_no` varchar(100) DEFAULT NULL,
  `description` varchar(2000) DEFAULT NULL,
  PRIMARY KEY (`medicine_id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=latin1;

/*Data for the table `medicine` */

insert  into `medicine`(`medicine_id`,`medicine_name`,`m_category`,`manufacturer`,`batch_no`,`description`) values 
(1,'aaa','Tablet','hh','11','aaaaaaaaaaaaaaaaaaa'),
(2,'aaa','Tablet','hh','11','aaaaaaaaaaaaaaaaaaa'),
(3,'aaa','Tablet','hh','11','aaaaaaaaaaaaaaaaaaa'),
(4,'aaa','Tablet','hh','11','aaaaaaaaaaaaaaaaaaa'),
(5,'aaa','Tablet','hh','11','aaaaaaaaaaaaaaaaaaa'),
(6,'aaa','Tablet','hh','11','aaaaaaaaaaaaaaaaaaa'),
(7,'aaa','Tablet','hh','11','aaaaaaaaaaaaaaaaaaa'),
(8,'bbbbbbbbb','Capsule','hh','12','ffffffff');

/*Table structure for table `messages` */

DROP TABLE IF EXISTS `messages`;

CREATE TABLE `messages` (
  `message_id` int(11) NOT NULL AUTO_INCREMENT,
  `sender_id` int(11) DEFAULT NULL,
  `sender_type` varchar(30) DEFAULT NULL,
  `receiver_id` int(11) DEFAULT NULL,
  `receiver_type` varchar(30) DEFAULT NULL,
  `message` varchar(30) DEFAULT NULL,
  `date_time` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`message_id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;

/*Data for the table `messages` */

insert  into `messages`(`message_id`,`sender_id`,`sender_type`,`receiver_id`,`receiver_type`,`message`,`date_time`) values 
(1,2,'doctor',5,'patient','Hi Doctor','2025-12-12 11:41:23'),
(2,2,'doctor',6,'patient','Hello','2025-12-12 11:42:41'),
(3,2,'patient',6,'doctor','hii','2025-12-12 11:45:10'),
(4,5,'doctor',2,'patient','hello','2025-12-12 11:45:58'),
(5,5,'doctor',7,'patient','hii','2025-12-12 11:46:19'),
(6,8,'patient',6,'doctor','hi','2025-12-15 10:47:32'),
(7,8,'patient',6,'doctor','hi','2025-12-15 10:48:01'),
(8,6,'doctor',8,'patient','hello','2025-12-15 10:48:01'),
(9,8,'patient',6,'doctor','how are you','2025-12-15 10:50:11'),
(10,5,'doctor',2,'patient','hhh','2025-12-19 11:47:33');

/*Table structure for table `patients` */

DROP TABLE IF EXISTS `patients`;

CREATE TABLE `patients` (
  `patient_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` varchar(100) DEFAULT NULL,
  `first_name` varchar(30) DEFAULT NULL,
  `last_name` varchar(30) DEFAULT NULL,
  `dob` varchar(30) DEFAULT NULL,
  `gender` varchar(30) DEFAULT NULL,
  `place` varchar(30) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`patient_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Data for the table `patients` */

insert  into `patients`(`patient_id`,`login_id`,`first_name`,`last_name`,`dob`,`gender`,`place`,`phone`,`email`) values 
(1,'2','Balu','s  nayer','2025-10-30','Male','mala','9582587815','balu@gmail.com'),
(2,'7','babu','babu','2025-10-28','Male','palakkad','1245789632','babu@gmail.com'),
(3,'8','arundahi','roy','2025-12-09','Male','kollam','2515151515','shemi96ven@gmail.com');

/*Table structure for table `payment` */

DROP TABLE IF EXISTS `payment`;

CREATE TABLE `payment` (
  `payment_id` int(11) NOT NULL AUTO_INCREMENT,
  `appointment_id` int(11) DEFAULT NULL,
  `date_time` varchar(100) DEFAULT NULL,
  `status` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`payment_id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

/*Data for the table `payment` */

insert  into `payment`(`payment_id`,`appointment_id`,`date_time`,`status`) values 
(1,1,'2025-11-24','paid'),
(2,3,'2025-11-25','paid'),
(3,4,'2025-12-08','paid'),
(4,6,'2025-12-19','paid'),
(5,7,'2025-12-19','paid'),
(6,12,'2026-01-08','paid');

/*Table structure for table `pharmacy` */

DROP TABLE IF EXISTS `pharmacy`;

CREATE TABLE `pharmacy` (
  `pharmacy_id` int(11) NOT NULL AUTO_INCREMENT,
  `login_id` int(11) DEFAULT NULL,
  `pharmacy_name` varchar(200) DEFAULT NULL,
  `pharmacy_place` varchar(200) DEFAULT NULL,
  `pharmacy_landmark` varchar(200) DEFAULT NULL,
  `pharmacy_phone` varchar(200) DEFAULT NULL,
  `pharmacy_email` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`pharmacy_id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=latin1;

/*Data for the table `pharmacy` */

insert  into `pharmacy`(`pharmacy_id`,`login_id`,`pharmacy_name`,`pharmacy_place`,`pharmacy_landmark`,`pharmacy_phone`,`pharmacy_email`) values 
(1,3,'jk pharmacy','Koloor','Near Kaloor metro statoin','1256869658','jk@gmail.com'),
(2,10,'Sevana Medicines','Kochi','Near lisie hospital','7515515155','pharmacy@gmail.com');

/*Table structure for table `predict` */

DROP TABLE IF EXISTS `predict`;

CREATE TABLE `predict` (
  `predict_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `disease_id` int(11) DEFAULT NULL,
  `date` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`predict_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `predict` */

/*Table structure for table `prescription` */

DROP TABLE IF EXISTS `prescription`;

CREATE TABLE `prescription` (
  `prescription_id` int(11) NOT NULL AUTO_INCREMENT,
  `appointment_id` int(11) DEFAULT NULL,
  `prescription` varchar(2000) DEFAULT NULL,
  `date` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`prescription_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;

/*Data for the table `prescription` */

insert  into `prescription`(`prescription_id`,`appointment_id`,`prescription`,`date`) values 
(5,1,'ssssddddd','2025-11-25 12:42:39'),
(6,12,'jkcfhjfefhuewf\r\n;lkdsfcsygfef\r\nkjedhhegfhew\r\nkewhduyewftewyfu','2026-01-08 11:12:14');

/*Table structure for table `prescriptionrequst` */

DROP TABLE IF EXISTS `prescriptionrequst`;

CREATE TABLE `prescriptionrequst` (
  `prerequst_id` int(11) NOT NULL AUTO_INCREMENT,
  `prescription_id` int(11) DEFAULT NULL,
  `pharmacy_id` int(11) DEFAULT NULL,
  `e_status` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`prerequst_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;

/*Data for the table `prescriptionrequst` */

insert  into `prescriptionrequst`(`prerequst_id`,`prescription_id`,`pharmacy_id`,`e_status`) values 
(1,5,1,'pending'),
(2,5,1,'pending'),
(3,5,1,'pending');

/*Table structure for table `rating` */

DROP TABLE IF EXISTS `rating`;

CREATE TABLE `rating` (
  `rating_id` int(11) NOT NULL AUTO_INCREMENT,
  `patient_id` int(11) DEFAULT NULL,
  `rate` varchar(100) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`rating_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;

/*Data for the table `rating` */

insert  into `rating`(`rating_id`,`patient_id`,`rate`,`doctor_id`) values 
(1,1,'4',2);

/*Table structure for table `requests` */

DROP TABLE IF EXISTS `requests`;

CREATE TABLE `requests` (
  `request_id` int(11) NOT NULL AUTO_INCREMENT,
  `medical_record_id` int(11) DEFAULT NULL,
  `doctor_id` int(11) DEFAULT NULL,
  `date_times` varchar(30) DEFAULT NULL,
  `status` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`request_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

/*Data for the table `requests` */

/*Table structure for table `scheduling` */

DROP TABLE IF EXISTS `scheduling`;

CREATE TABLE `scheduling` (
  `scheduling_id` int(11) NOT NULL AUTO_INCREMENT,
  `doctor_id` int(11) DEFAULT NULL,
  `ftime` varchar(50) DEFAULT NULL,
  `ttime` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`scheduling_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;

/*Data for the table `scheduling` */

insert  into `scheduling`(`scheduling_id`,`doctor_id`,`ftime`,`ttime`) values 
(3,1,'14:53','19:53'),
(4,1,'12:00','20:00'),
(5,1,'12:00','20:00'),
(6,2,'05:00','06:00'),
(7,4,'11:39','11:54'),
(8,4,'11:54','12:09'),
(9,4,'12:09','12:24'),
(10,5,'11:46','12:01'),
(11,5,'12:01','12:16'),
(12,6,'15:50','16:05'),
(13,6,'16:05','16:20');

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
