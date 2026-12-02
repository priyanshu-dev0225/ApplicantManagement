-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 08:07 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.3.36

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `applicant_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `applicants`
--

CREATE TABLE `applicants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `total_experience` decimal(5,2) DEFAULT NULL,
  `current_designation` varchar(255) DEFAULT NULL,
  `summary` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `applicants`
--

INSERT INTO `applicants` (`id`, `name`, `email`, `phone`, `total_experience`, `current_designation`, `summary`, `created_at`, `updated_at`) VALUES
(3, 'Priyanshu Pandey', 'priyanshupandey0225@gmail.com', '917007260789', NULL, NULL, 'Backend Developer with hands-on experience building scalable web applications and REST APIs using Laravel, PHP, MySQL, Node.js, and Express.js. Skilled in database design, SQL query optimization, authentication, third- party API integration, and Postman-driven API testing. Strong fundamentals in OOP, MVC architecture, HTTP request-response lifecycle, and Git-based collaborative workflows. Proven ability to debug across application, database, and API layers, and to deliver production-ready features in an agile team environment.', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(4, 'Jake Ryan', 'jake@su.edu', '1234567890', NULL, NULL, NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(5, 'Hayden Smith', 'haydensmith@email.com', '04501123456', NULL, NULL, 'I am reliable hard working Y	ear 11 student seeking casual or part-time customer service work in a sports retail environment. Having played soccer for nine years and a keen all-round sports enthusiast, I am looking to contribute knowledge and proven communications skills. (Tip: A career objective isn’t 	essential, but it’s useful if you don\'t have much experience and can convey enthusiasm and motivation. Briefly summarise any work you have done, your strengths and relevant expertise and state how you aim to apply this to your career goal. Adjust the statement to reflect the role you are applying for.) Availability Monday – Friday: 4.30pm – 10.00pm Saturday – Sunday: 8.00am – 11.00pm (up to 20 hours per week) (Tip: When looking for part-time casual work, it can be a good idea to include availability. If you’re a student, clearly state the maximum number of hours you are able to work per week.) Key Skills • Customer service ability demonstrated when working efficiently in soccer club canteen. • Numeracy skills for cash handling tasks proven by achieving good results for mathematics subjects. • Highly developed communication skills shown by receiving positive feedback from supervisors after completing work experience. • Strong ability to work as part of a team developed through participating in soccer since the age of eight . • Demonstrated organisation skills as a result handing all assignments in on time. • Able to take responsibility and solve problems proven through umpiring and coaching. (Tip: Include 5-9 key skills as bullet points that you like using and that are relevant to the role. W	hen applying for advertised roles, match to any criteria listed in the advertisement. Use action words such as ‘demonstrated’ or ‘highly developed’ and then provide information about when, where and how you’ve used the skill through your studies	, work experience, volunteering, sporting activities, etc.)', '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(6, 'John Doe', NULL, NULL, NULL, NULL, NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(7, 'KARAN PRATAP SINGH', 'contact@karanpratapsingh.com', '9798988397540', NULL, NULL, NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16');

-- --------------------------------------------------------

--
-- Table structure for table `applicant_educations`
--

CREATE TABLE `applicant_educations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `applicant_id` bigint(20) UNSIGNED NOT NULL,
  `qualification` varchar(255) NOT NULL,
  `institution` varchar(255) DEFAULT NULL,
  `specialization` varchar(255) DEFAULT NULL,
  `passing_year` smallint(5) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `applicant_educations`
--

INSERT INTO `applicant_educations` (`id`, `applicant_id`, `qualification`, `institution`, `specialization`, `passing_year`, `created_at`, `updated_at`) VALUES
(4, 3, 'Master of Computer Application 	Lucknow', 'Uttar Pradesh', NULL, NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(5, 3, 'Bachelor of Arts 	Lucknow', 'Uttar Pradesh', NULL, NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(6, 4, 'Bachelor of Arts in Computer Science', 'Minor in Business Aug. 2018 – May 2021', NULL, 2018, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(7, 6, ' Bachelor of Science in Graphic Design', NULL, NULL, NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(8, 7, 'Bachelors of Technology', 'Computer Science and Engineering	2017 - 2021', NULL, 2017, '2026-12-02 02:33:16', '2026-12-02 02:33:16');

-- --------------------------------------------------------

--
-- Table structure for table `applicant_experiences`
--

CREATE TABLE `applicant_experiences` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `applicant_id` bigint(20) UNSIGNED NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `designation` varchar(255) DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `applicant_experiences`
--

INSERT INTO `applicant_experiences` (`id`, `applicant_id`, `company_name`, `designation`, `start_date`, `end_date`, `is_current`, `description`, `created_at`, `updated_at`) VALUES
(3, 3, 'Prettify Creative Innovation Pvt. Ltd.', NULL, '2025-07-01', NULL, 1, NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(4, 4, 'Undergraduate Research Assistant', NULL, '2020-06-01', NULL, 1, NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(5, 4, 'Information Technology Support Specialist', NULL, '2018-09-01', NULL, 1, NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(6, 4, 'Artificial Intelligence Research Assistant', NULL, '2019-05-01', '2019-07-01', 0, NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(7, 6, 'Sales Associate', NULL, '2009-07-01', NULL, 1, NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(8, 6, 'Spa Consultant', NULL, '2008-08-01', NULL, 1, NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(9, 6, 'Sales Associate', NULL, '2008-05-01', '2008-08-01', 0, NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(10, 6, 'Fashion Representative', NULL, '2006-01-01', '2009-02-01', 0, NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(11, 7, 'Software Engineer	02/05/', NULL, '2024-01-01', NULL, 1, NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16');

-- --------------------------------------------------------

--
-- Table structure for table `applicant_skills`
--

CREATE TABLE `applicant_skills` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `applicant_id` bigint(20) UNSIGNED NOT NULL,
  `skill_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `applicant_skills`
--

INSERT INTO `applicant_skills` (`id`, `applicant_id`, `skill_id`) VALUES
(20, 3, 17),
(21, 3, 18),
(22, 3, 19),
(23, 3, 20),
(24, 3, 21),
(25, 3, 22),
(26, 3, 23),
(27, 3, 24),
(28, 3, 25),
(29, 3, 26),
(30, 3, 27),
(31, 3, 28),
(32, 3, 29),
(33, 3, 30),
(34, 3, 31),
(35, 3, 32),
(36, 4, 19),
(37, 4, 20),
(38, 4, 23),
(39, 4, 24),
(40, 4, 27),
(43, 4, 28),
(44, 4, 29),
(41, 4, 33),
(42, 4, 34),
(45, 4, 35),
(46, 4, 36),
(47, 4, 37),
(48, 4, 38),
(49, 4, 39),
(50, 7, 19),
(51, 7, 20),
(52, 7, 21),
(54, 7, 22),
(55, 7, 27),
(58, 7, 29),
(56, 7, 33),
(59, 7, 35),
(62, 7, 36),
(63, 7, 37),
(53, 7, 40),
(57, 7, 41),
(60, 7, 42),
(61, 7, 43),
(64, 7, 44);

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('applicant-management-cache-5c785c036466adea360111aa28563bfd556b5fba', 'i:1;', 1796197364),
('applicant-management-cache-5c785c036466adea360111aa28563bfd556b5fba:timer', 'i:1796197364;', 1796197364),
('applicant-management-cache-illuminate:queue:restart', 'i:1796198462;', 2111558462);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `failed_jobs`
--

INSERT INTO `failed_jobs` (`id`, `uuid`, `connection`, `queue`, `payload`, `exception`, `failed_at`) VALUES
(11, '67e9484b-dfa7-40ce-8d24-6fd5548f5444', 'database', 'default', '{\"uuid\":\"67e9484b-dfa7-40ce-8d24-6fd5548f5444\",\"displayName\":\"App\\\\Jobs\\\\ProcessResumeJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"countCrashesAsExceptions\":false,\"backoff\":\"30,120\",\"timeout\":120,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"App\\\\Jobs\\\\ProcessResumeJob\",\"command\":\"O:25:\\\"App\\\\Jobs\\\\ProcessResumeJob\\\":2:{s:8:\\\"resumeId\\\";i:18;s:11:\\\"afterCommit\\\";b:1;}\",\"batchId\":null},\"createdAt\":1796197345,\"delay\":null}', 'PDOException: SQLSTATE[22007]: Invalid datetime format: 1366 Incorrect string value: \'\\x840541 ...\' for column `applicant_management`.`resumes`.`extracted_text` at row 1 in C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Connection.php:633\nStack trace:\n#0 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Connection.php(633): PDOStatement->execute()\n#1 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Connection.php(853): Illuminate\\Database\\Connection->Illuminate\\Database\\{closure}(\'update `resumes...\', Array)\n#2 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Connection.php(820): Illuminate\\Database\\Connection->runQueryCallback(\'update `resumes...\', Array, Object(Closure))\n#3 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Connection.php(621): Illuminate\\Database\\Connection->run(\'update `resumes...\', Array, Object(Closure))\n#4 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Connection.php(573): Illuminate\\Database\\Connection->affectingStatement(\'update `resumes...\', Array)\n#5 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Query\\Builder.php(4401): Illuminate\\Database\\Connection->update(\'update `resumes...\', Array)\n#6 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Eloquent\\Builder.php(1329): Illuminate\\Database\\Query\\Builder->update(Object(Illuminate\\Support\\Collection))\n#7 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Eloquent\\Model.php(1566): Illuminate\\Database\\Eloquent\\Builder->update(Array)\n#8 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Eloquent\\Model.php(1448): Illuminate\\Database\\Eloquent\\Model->performUpdate(Object(Illuminate\\Database\\Eloquent\\Builder))\n#9 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Eloquent\\Model.php(1203): Illuminate\\Database\\Eloquent\\Model->save(Array)\n#10 C:\\xampp\\htdocs\\ApplicantManagement\\app\\Jobs\\ProcessResumeJob.php(74): Illuminate\\Database\\Eloquent\\Model->update(Array)\n#11 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): App\\Jobs\\ProcessResumeJob->handle(Object(App\\Services\\ResumeTextExtractor), Object(App\\Services\\ApplicantResumeParser), Object(App\\Services\\ApplicantDataSaver))\n#12 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#13 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#14 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#15 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(803): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#16 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(136): Illuminate\\Container\\Container->call(Array)\n#17 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(180): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#18 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#19 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(140): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#20 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(159): Illuminate\\Bus\\Dispatcher->dispatchNow(Object(App\\Jobs\\ProcessResumeJob), false)\n#21 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(180): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#22 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Middleware\\WithoutOverlapping.php(79): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#23 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(219): Illuminate\\Queue\\Middleware\\WithoutOverlapping->handle(Object(App\\Jobs\\ProcessResumeJob), Object(Closure))\n#24 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#25 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(148): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#26 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(86): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Object(App\\Jobs\\ProcessResumeJob))\n#27 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Jobs\\Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Array)\n#28 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(639): Illuminate\\Queue\\Jobs\\Job->fire()\n#29 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(580): Illuminate\\Queue\\Worker->process(\'database\', Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Object(Illuminate\\Queue\\WorkerOptions))\n#30 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(289): Illuminate\\Queue\\Worker->runJob(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), \'database\', Object(Illuminate\\Queue\\WorkerOptions))\n#31 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(152): Illuminate\\Queue\\Worker->daemon(\'database\', \'default\', Object(Illuminate\\Queue\\WorkerOptions))\n#32 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(135): Illuminate\\Queue\\Console\\WorkCommand->runWorker(\'database\', \'default\')\n#33 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#34 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#35 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#36 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#37 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(803): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#38 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(292): Illuminate\\Container\\Container->call(Array)\n#39 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\symfony\\console\\Command\\Command.php(341): Illuminate\\Console\\Command->execute(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#40 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(261): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#41 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\symfony\\console\\Application.php(1127): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#42 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\symfony\\console\\Application.php(357): Symfony\\Component\\Console\\Application->doRunCommand(Object(Illuminate\\Queue\\Console\\WorkCommand), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#43 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\symfony\\console\\Application.php(196): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#44 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Console\\Kernel.php(209): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#45 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Application.php(1243): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#46 C:\\xampp\\htdocs\\ApplicantManagement\\artisan(16): Illuminate\\Foundation\\Application->handleCommand(Object(Symfony\\Component\\Console\\Input\\ArgvInput))\n#47 {main}\n\nNext Illuminate\\Database\\QueryException: SQLSTATE[22007]: Invalid datetime format: 1366 Incorrect string value: \'\\x840541 ...\' for column `applicant_management`.`resumes`.`extracted_text` at row 1 (Connection: mysql, Host: 127.0.0.1, Port: 3306, Database: applicant_management, SQL: update `resumes` set `extracted_text` = JohnDoe\n+Your Location#youremail@yourdomain.com ?0541 999 99 99yourwebsite.com?yourusername\n?yourusername\nWelcome to RenderCV!\nRenderCV2is a LaTeX-based CV/resume version-control and maintenance app. It allows you to create a high-quality CV\nor resume as a PDF file from a YAML file, withMarkdown syntax supportandcomplete control over the LaTeX code.\nThe boilerplate content was inspired by	2.\nQuick Guide\n•Each section title is arbitrary and each section contains a list of entries.\n•There are 7 unique entry types:BulletEntry,TextEntry,EducationEntry,ExperienceEntry,NormalEntry,PublicationEn-\ntry, andOneLineEntry.\n•Select a section title, pick an entry type, and start writing your section!\n•Here2, you can find a comprehensive user guide for RenderCV.\nEducation\nBS University of Pennsylvania, Computer Science\n•GPA: 3.9/4.0 (a link to somewhere 2)\n•Coursework:Computer Architecture, Comparison of Learning Algorithms,\nComputational Theory\nSept 2000 – May 2005\nExperience\nApple, Software Engineer\n•Reduced time to render user buddy lists by 75% by implementing a prediction al-\ngorithm\n•Integrated iChat with Spotlight Search by creating a tool to extract metadata from\nsaved chat transcripts and provide metadata to a system-wide search database\n•Redesigned chat file format and implemented backward compatibility for search\nCupertino, CA\nJune 2005 – Aug 2007\nMicrosoft, Software Engineer Intern\n•Designed a UI for the VS open file switcher (Ctrl-Tab) and extended it to tool win-\ndows\n•Created a service to provide gradient across VS and VS add-ins, optimizing its per-\nformance via caching\n•Built an app to compute the similarity of all methods in a codebase, reducing the\ntime fromO(n\n2\n)toO(nlogn)\n•Created a test case generation tool that creates random XML docs from XML Schema\n•Automated the extraction and processing of large datasets from legacy systems\nusing SQL and Perl scripts\nRedmond, WA\nJune 2003 – Aug 2003\nPublications\n3D Finite Element Analysis of No-Insulation Coils\nFrodo Baggins,John Doe, Samwise Gamgee\n10.1109/TASC.2023.33406482\nJan 2004\nJohn Doe - Page 1 of 2\nLast updated in September 2024\n\nProjects\nMulti-User Drawing Tool\n•Developed an electronic classroom where multiple users can simultaneously view\nand draw on a \"chalkboard\" with each person’s edits synchronized\n•Tools Used: C++, MFC\ngithub.com/name/repo2\nSynchronized Desktop Calendar\n•Developed a desktop calendar with globally shared and synchronized calendars,\nallowing users to schedule meetings with other users\n•Tools Used: C#, .NET, SQL, XML\ngithub.com/name/repo2\nCustom Operating System\n•Built a UNIX-style OS with a scheduler, file system, text editor, and calculator\n•Tools Used: C\n2002\nTechnologies\nLanguages:C++, C, Java, Objective-C, C#, SQL, JavaScript\nTechnologies:.NET, Microsoft SQL Server, XCode, Interface Builder\nJohn Doe - Page 2 of 2, `resumes`.`updated_at` = 2026-12-02 08:06:41 where `id` = 18) in C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Connection.php:864\nStack trace:\n#0 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Connection.php(820): Illuminate\\Database\\Connection->runQueryCallback(\'update `resumes...\', Array, Object(Closure))\n#1 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Connection.php(621): Illuminate\\Database\\Connection->run(\'update `resumes...\', Array, Object(Closure))\n#2 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Connection.php(573): Illuminate\\Database\\Connection->affectingStatement(\'update `resumes...\', Array)\n#3 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Query\\Builder.php(4401): Illuminate\\Database\\Connection->update(\'update `resumes...\', Array)\n#4 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Eloquent\\Builder.php(1329): Illuminate\\Database\\Query\\Builder->update(Object(Illuminate\\Support\\Collection))\n#5 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Eloquent\\Model.php(1566): Illuminate\\Database\\Eloquent\\Builder->update(Array)\n#6 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Eloquent\\Model.php(1448): Illuminate\\Database\\Eloquent\\Model->performUpdate(Object(Illuminate\\Database\\Eloquent\\Builder))\n#7 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Eloquent\\Model.php(1203): Illuminate\\Database\\Eloquent\\Model->save(Array)\n#8 C:\\xampp\\htdocs\\ApplicantManagement\\app\\Jobs\\ProcessResumeJob.php(74): Illuminate\\Database\\Eloquent\\Model->update(Array)\n#9 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): App\\Jobs\\ProcessResumeJob->handle(Object(App\\Services\\ResumeTextExtractor), Object(App\\Services\\ApplicantResumeParser), Object(App\\Services\\ApplicantDataSaver))\n#10 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#11 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#12 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#13 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(803): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#14 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(136): Illuminate\\Container\\Container->call(Array)\n#15 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(180): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#16 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#17 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(140): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#18 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(159): Illuminate\\Bus\\Dispatcher->dispatchNow(Object(App\\Jobs\\ProcessResumeJob), false)\n#19 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(180): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#20 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Middleware\\WithoutOverlapping.php(79): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#21 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(219): Illuminate\\Queue\\Middleware\\WithoutOverlapping->handle(Object(App\\Jobs\\ProcessResumeJob), Object(Closure))\n#22 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#23 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(148): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#24 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(86): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Object(App\\Jobs\\ProcessResumeJob))\n#25 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Jobs\\Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Array)\n#26 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(639): Illuminate\\Queue\\Jobs\\Job->fire()\n#27 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(580): Illuminate\\Queue\\Worker->process(\'database\', Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Object(Illuminate\\Queue\\WorkerOptions))\n#28 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(289): Illuminate\\Queue\\Worker->runJob(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), \'database\', Object(Illuminate\\Queue\\WorkerOptions))\n#29 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(152): Illuminate\\Queue\\Worker->daemon(\'database\', \'default\', Object(Illuminate\\Queue\\WorkerOptions))\n#30 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(135): Illuminate\\Queue\\Console\\WorkCommand->runWorker(\'database\', \'default\')\n#31 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#32 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#33 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#34 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#35 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(803): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#36 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(292): Illuminate\\Container\\Container->call(Array)\n#37 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\symfony\\console\\Command\\Command.php(341): Illuminate\\Console\\Command->execute(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#38 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(261): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#39 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\symfony\\console\\Application.php(1127): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#40 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\symfony\\console\\Application.php(357): Symfony\\Component\\Console\\Application->doRunCommand(Object(Illuminate\\Queue\\Console\\WorkCommand), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#41 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\symfony\\console\\Application.php(196): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#42 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Console\\Kernel.php(209): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#43 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Application.php(1243): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#44 C:\\xampp\\htdocs\\ApplicantManagement\\artisan(16): Illuminate\\Foundation\\Application->handleCommand(Object(Symfony\\Component\\Console\\Input\\ArgvInput))\n#45 {main}', '2026-12-02 02:36:41'),
(12, '26ab2937-ec01-4f3d-813a-928c7e3b489d', 'database', 'default', '{\"uuid\":\"26ab2937-ec01-4f3d-813a-928c7e3b489d\",\"displayName\":\"App\\\\Jobs\\\\ProcessResumeJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"countCrashesAsExceptions\":false,\"backoff\":\"30,120\",\"timeout\":120,\"retryUntil\":null,\"deleteWhenMissingModels\":false,\"data\":{\"commandName\":\"App\\\\Jobs\\\\ProcessResumeJob\",\"command\":\"O:25:\\\"App\\\\Jobs\\\\ProcessResumeJob\\\":2:{s:8:\\\"resumeId\\\";i:13;s:11:\\\"afterCommit\\\";b:1;}\",\"batchId\":null},\"createdAt\":1796161060,\"delay\":null}', 'Illuminate\\Database\\Eloquent\\ModelNotFoundException: No query results for model [App\\Models\\Resume] 13 in C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Eloquent\\Builder.php:677\nStack trace:\n#0 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Support\\Traits\\ForwardsCalls.php(23): Illuminate\\Database\\Eloquent\\Builder->findOrFail(13)\n#1 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Eloquent\\Model.php(2940): Illuminate\\Database\\Eloquent\\Model->forwardCallTo(Object(Illuminate\\Database\\Eloquent\\Builder), \'findOrFail\', Array)\n#2 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Eloquent\\Model.php(2956): Illuminate\\Database\\Eloquent\\Model->__call(\'findOrFail\', Array)\n#3 C:\\xampp\\htdocs\\ApplicantManagement\\app\\Jobs\\ProcessResumeJob.php(49): Illuminate\\Database\\Eloquent\\Model::__callStatic(\'findOrFail\', Array)\n#4 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): App\\Jobs\\ProcessResumeJob->handle(Object(App\\Services\\ResumeTextExtractor), Object(App\\Services\\ApplicantResumeParser), Object(App\\Services\\ApplicantDataSaver))\n#5 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#6 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#7 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#8 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(803): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#9 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(136): Illuminate\\Container\\Container->call(Array)\n#10 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(180): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#11 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#12 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(140): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#13 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(159): Illuminate\\Bus\\Dispatcher->dispatchNow(Object(App\\Jobs\\ProcessResumeJob), false)\n#14 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(180): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#15 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Middleware\\WithoutOverlapping.php(79): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#16 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(219): Illuminate\\Queue\\Middleware\\WithoutOverlapping->handle(Object(App\\Jobs\\ProcessResumeJob), Object(Closure))\n#17 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(137): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}(Object(App\\Jobs\\ProcessResumeJob))\n#18 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(148): Illuminate\\Pipeline\\Pipeline->then(Object(Closure))\n#19 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(86): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Object(App\\Jobs\\ProcessResumeJob))\n#20 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Jobs\\Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Array)\n#21 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(639): Illuminate\\Queue\\Jobs\\Job->fire()\n#22 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(580): Illuminate\\Queue\\Worker->process(\'database\', Object(Illuminate\\Queue\\Jobs\\DatabaseJob), Object(Illuminate\\Queue\\WorkerOptions))\n#23 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(289): Illuminate\\Queue\\Worker->runJob(Object(Illuminate\\Queue\\Jobs\\DatabaseJob), \'database\', Object(Illuminate\\Queue\\WorkerOptions))\n#24 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(152): Illuminate\\Queue\\Worker->daemon(\'database\', \'default\', Object(Illuminate\\Queue\\WorkerOptions))\n#25 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(135): Illuminate\\Queue\\Console\\WorkCommand->runWorker(\'database\', \'default\')\n#26 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#27 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#28 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure(Object(Closure))\n#29 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod(Object(Illuminate\\Foundation\\Application), Array, Object(Closure))\n#30 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(803): Illuminate\\Container\\BoundMethod::call(Object(Illuminate\\Foundation\\Application), Array, Array, NULL)\n#31 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(292): Illuminate\\Container\\Container->call(Array)\n#32 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\symfony\\console\\Command\\Command.php(341): Illuminate\\Console\\Command->execute(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#33 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(261): Symfony\\Component\\Console\\Command\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Illuminate\\Console\\OutputStyle))\n#34 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\symfony\\console\\Application.php(1127): Illuminate\\Console\\Command->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#35 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\symfony\\console\\Application.php(357): Symfony\\Component\\Console\\Application->doRunCommand(Object(Illuminate\\Queue\\Console\\WorkCommand), Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#36 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\symfony\\console\\Application.php(196): Symfony\\Component\\Console\\Application->doRun(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#37 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Console\\Kernel.php(209): Symfony\\Component\\Console\\Application->run(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#38 C:\\xampp\\htdocs\\ApplicantManagement\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Application.php(1243): Illuminate\\Foundation\\Console\\Kernel->handle(Object(Symfony\\Component\\Console\\Input\\ArgvInput), Object(Symfony\\Component\\Console\\Output\\ConsoleOutput))\n#39 C:\\xampp\\htdocs\\ApplicantManagement\\artisan(16): Illuminate\\Foundation\\Application->handleCommand(Object(Symfony\\Component\\Console\\Input\\ArgvInput))\n#40 {main}', '2026-12-02 02:36:41');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_12_01_100436_create_personal_access_tokens_table', 1),
(5, '2026_12_01_111700_create_applicants_table', 2),
(6, '2026_12_01_111747_create_resumes_table', 2),
(7, '2026_12_01_111756_create_skills_table', 2),
(8, '2026_12_01_111802_create_applicant_experiences_table', 2),
(9, '2026_12_01_111810_create_applicant_education_table', 2),
(10, '2026_12_01_111818_create_processing_logs_table', 2),
(11, '2026_12_01_112034_create_applicant_skills_table', 2),
(12, '2026_12_01_122327_add_role_to_users_table', 3),
(13, '2026_12_01_193754_add_extracted_text_to_resumes_table', 4);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 4, 'applicant-management-token', '211326762cfa46eaf1bef4de5edfc78cfefac458c08dc5cd8ada1a18e609311f', '[\"*\"]', NULL, NULL, '2026-12-01 07:16:21', '2026-12-01 07:16:21'),
(2, 'App\\Models\\User', 4, 'applicant-management-token', 'e7016407a7ff7330bfc136addbe3f24349aa2e19a738547ab08c741456e214e8', '[\"*\"]', NULL, NULL, '2026-12-01 07:17:19', '2026-12-01 07:17:19'),
(3, 'App\\Models\\User', 4, 'applicant-management-token', 'a625bc19aa10c534e09ebf66b43aead5e930743b31bd3b7fe4b1d6b0c0caa923', '[\"*\"]', NULL, NULL, '2026-12-01 07:43:09', '2026-12-01 07:43:09'),
(4, 'App\\Models\\User', 4, 'applicant-management-token', 'b48740d41568b4bad2930d415c4e071e35f61fa1110dbb0a979792330daca3d6', '[\"*\"]', NULL, NULL, '2026-12-01 07:45:54', '2026-12-01 07:45:54'),
(5, 'App\\Models\\User', 4, 'applicant-management-token', '54bbb37a9e4f4c3e1e9d16e1eb4e09d4b1f36161a7857a2b14c882f42786a9af', '[\"*\"]', '2026-12-01 07:47:40', NULL, '2026-12-01 07:46:34', '2026-12-01 07:47:40'),
(6, 'App\\Models\\User', 4, 'applicant-management-token', 'a79b3fc8d66f89545e42fb0dc15520158766888797de06837569aa5e477cbbff', '[\"*\"]', NULL, NULL, '2026-12-01 12:21:22', '2026-12-01 12:21:22'),
(9, 'App\\Models\\User', 4, 'applicant-management-token', 'f9887e166f199e299d6c702249dc298790b7f1a2e5b45ba7e46a25ebb06a1901', '[\"*\"]', '2026-12-01 14:21:32', NULL, '2026-12-01 13:43:58', '2026-12-01 14:21:32'),
(10, 'App\\Models\\User', 4, 'applicant-management-token', '7a60feeac08d5d439fafcb84f39c4e576753a1c9dc1278d20f14360ddff1380b', '[\"*\"]', '2026-12-01 15:02:43', NULL, '2026-12-01 14:21:43', '2026-12-01 15:02:43'),
(11, 'App\\Models\\User', 4, 'applicant-management-token', '951209901a03f04a6d4e209ddf3546c24a39fbe123effdc6cda6648f01e1afe9', '[\"*\"]', NULL, NULL, '2026-12-01 15:05:10', '2026-12-01 15:05:10'),
(12, 'App\\Models\\User', 4, 'applicant-management-token', 'd71602a3f619a9e2b0996f609f2949426911114acc01cb1000628aded749ea22', '[\"*\"]', '2026-12-01 15:33:32', NULL, '2026-12-01 15:05:31', '2026-12-01 15:33:32'),
(13, 'App\\Models\\User', 4, 'applicant-management-token', 'ee5c320b550a3edb1e4342ccc075d976992c67d7e5cca6109dcecc2e0fa4391f', '[\"*\"]', '2026-12-01 15:35:00', NULL, '2026-12-01 15:34:31', '2026-12-01 15:35:00'),
(14, 'App\\Models\\User', 4, 'applicant-management-token', 'b3ebd738759277fafe3c0349e4592be75b990325f8f9cbde1d0c9a79d56d204c', '[\"*\"]', '2026-12-01 16:07:40', NULL, '2026-12-01 16:07:19', '2026-12-01 16:07:40'),
(15, 'App\\Models\\User', 4, 'applicant-management-token', '14ac66424d18ec47b034d303c0c2c1d36d8b2219c7dfa73686e8af1605a41ec0', '[\"*\"]', '2026-12-01 18:01:16', NULL, '2026-12-01 17:57:13', '2026-12-01 18:01:16'),
(16, 'App\\Models\\User', 4, 'applicant-management-token', 'beb42fbfc16be2c4d54b38c5dd32644810508b049958faa6efd3096974487245', '[\"*\"]', NULL, NULL, '2026-12-02 01:48:27', '2026-12-02 01:48:27'),
(18, 'App\\Models\\User', 4, 'applicant-management-token', '142f10d5ab8a798cdebf454ce37e615b0231c02207d23195bf31a7e7757ff040', '[\"*\"]', '2026-12-02 02:06:18', NULL, '2026-12-02 02:05:34', '2026-12-02 02:06:18'),
(19, 'App\\Models\\User', 4, 'applicant-management-token', '7f920e115a2df4bb4f4f50e141d30fcc16562ef223da4adfe86c355ac049dbb0', '[\"*\"]', '2026-12-02 02:32:44', NULL, '2026-12-02 02:11:44', '2026-12-02 02:32:44');

-- --------------------------------------------------------

--
-- Table structure for table `processing_logs`
--

CREATE TABLE `processing_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `resume_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(255) NOT NULL,
  `message` text DEFAULT NULL,
  `error_details` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `processing_logs`
--

INSERT INTO `processing_logs` (`id`, `resume_id`, `status`, `message`, `error_details`, `created_at`, `updated_at`) VALUES
(50, 14, 'processing', 'Resume text extraction started.', NULL, '2026-12-01 18:01:19', '2026-12-01 18:01:19'),
(51, 14, 'text_extracted', 'Resume text extracted successfully.', NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(52, 14, 'completed', 'PHP resume parsing completed and applicant details saved successfully.', NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(53, 15, 'processing', 'Resume text extraction started.', NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(54, 15, 'text_extracted', 'Resume text extracted successfully.', NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(55, 16, 'processing', 'Resume text extraction started.', NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(56, 16, 'text_extracted', 'Resume text extracted successfully.', NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(57, 17, 'processing', 'Resume text extraction started.', NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(58, 17, 'text_extracted', 'Resume text extracted successfully.', NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(59, 17, 'completed', 'PHP resume parsing completed and applicant details saved successfully.', NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(60, 15, 'processing', 'Resume text extraction started.', NULL, '2026-12-01 18:01:50', '2026-12-01 18:01:50'),
(61, 15, 'text_extracted', 'Resume text extracted successfully.', NULL, '2026-12-01 18:01:50', '2026-12-01 18:01:50'),
(62, 16, 'processing', 'Resume text extraction started.', NULL, '2026-12-01 18:01:50', '2026-12-01 18:01:50'),
(63, 16, 'text_extracted', 'Resume text extracted successfully.', NULL, '2026-12-01 18:01:51', '2026-12-01 18:01:51'),
(64, 15, 'processing', 'Resume text extraction started.', NULL, '2026-12-01 18:03:51', '2026-12-01 18:03:51'),
(65, 15, 'text_extracted', 'Resume text extracted successfully.', NULL, '2026-12-01 18:03:51', '2026-12-01 18:03:51'),
(66, 15, 'failed', 'Resume processing failed after all retry attempts.', 'Illuminate\\Validation\\ValidationException: The skills field is required.', '2026-12-01 18:03:51', '2026-12-01 18:03:51'),
(67, 16, 'processing', 'Resume text extraction started.', NULL, '2026-12-01 18:03:51', '2026-12-01 18:03:51'),
(68, 16, 'text_extracted', 'Resume text extracted successfully.', NULL, '2026-12-01 18:03:51', '2026-12-01 18:03:51'),
(69, 16, 'failed', 'Resume processing failed after all retry attempts.', 'Illuminate\\Validation\\ValidationException: The skills field is required. (and 2 more errors)', '2026-12-01 18:03:51', '2026-12-01 18:03:51'),
(70, 18, 'processing', 'Resume text extraction started.', NULL, '2026-12-02 02:19:32', '2026-12-02 02:19:32'),
(71, 18, 'processing', 'Resume text extraction started.', NULL, '2026-12-02 02:20:02', '2026-12-02 02:20:02'),
(72, 18, 'processing', 'Resume text extraction started.', NULL, '2026-12-02 02:22:03', '2026-12-02 02:22:03'),
(73, 18, 'processing', 'Resume text extraction started.', NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(74, 16, 'processing', 'Resume text extraction started.', NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(75, 16, 'text_extracted', 'Resume text extracted successfully.', NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(76, 16, 'completed', 'PHP resume parsing completed and applicant details saved successfully.', NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(77, 15, 'processing', 'Resume text extraction started.', NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(78, 15, 'text_extracted', 'Resume text extracted successfully.', NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(79, 15, 'completed', 'PHP resume parsing completed and applicant details saved successfully.', NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(80, 19, 'processing', 'Resume text extraction started.', NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(81, 19, 'text_extracted', 'Resume text extracted successfully.', NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(82, 19, 'completed', 'PHP resume parsing completed and applicant details saved successfully.', NULL, '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(83, 18, 'processing', 'Resume text extraction started.', NULL, '2026-12-02 02:33:46', '2026-12-02 02:33:46'),
(84, 18, 'processing', 'Resume text extraction started.', NULL, '2026-12-02 02:36:41', '2026-12-02 02:36:41');

-- --------------------------------------------------------

--
-- Table structure for table `resumes`
--

CREATE TABLE `resumes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `applicant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `original_name` varchar(255) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `mime_type` varchar(255) NOT NULL,
  `file_size` bigint(20) UNSIGNED NOT NULL,
  `file_hash` varchar(64) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `error_message` text DEFAULT NULL,
  `processed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `extracted_text` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `resumes`
--

INSERT INTO `resumes` (`id`, `applicant_id`, `original_name`, `file_path`, `mime_type`, `file_size`, `file_hash`, `status`, `attempts`, `error_message`, `processed_at`, `created_at`, `updated_at`, `extracted_text`) VALUES
(14, 3, 'Priyanshu_Pandey_Backend_Developer_CV_.pdf', 'resumes/IGihGYqtzOOwxnRQxj0ZLfSs6YMAnF8t4Bp6nlJn.pdf', 'application/pdf', 83181, '24ba0825de5539f22b5e9b723c760359d163705202550d562e186bbba2f5e22e', 'completed', 1, NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:16', '2026-12-01 18:01:20', 'Priyanshu Pandey \nGurugram, India | +91 7007260789 | priyanshupandey0225@gmail.com \n \nPROFESSIONAL SUMMARY \n \nBackend Developer with hands-on experience building scalable web applications and REST APIs using Laravel, \nPHP, MySQL, Node.js, and Express.js. Skilled in database design, SQL query optimization, authentication, third-\nparty API integration, and Postman-driven API testing. Strong fundamentals in OOP, MVC architecture, HTTP \nrequest-response lifecycle, and Git-based collaborative workflows. Proven ability to debug across application, \ndatabase, and API layers, and to deliver production-ready features in an agile team environment. \nTECHNICAL SKILLS \n \nLanguages: PHP, SQL, JavaScript, HTML, CSS \nFrameworks: Laravel, Node.js, Express.js \nDatabases: MySQL, PostgreSQL \nAPIs & Tools: REST APIs, Postman, JSON, JWT Authentication \nVersion Control: Git, GitHub, Branching, Pull Requests, Code Reviews \nCore Concepts: OOP, MVC Architecture, SQL Joins, Indexing, Query Optimization, Migrations, Eloquent ORM, \nDatabase Relationships, Validation, Error Handling, Debugging \nOther: Linux CLI, Bootstrap, Responsive Design, Agile/Scrum \nWORK EXPERIENCE \n \nPrettify Creative Innovation Pvt. Ltd. 	July 2025 – Present \nBackend Developer 	Gurugram, India \n• Develop and maintain backend modules in Laravel and PHP for production web applications, handling \nauthentication, validation, and structured JSON responses. \n• Design relational MySQL schemas, write migrations, and build complex SQL queries with multi-table joins, \nsub-queries, and indexed columns to improve read performance. \n• Build and document REST APIs end-to-end — request validation, authorization, error handling, and \nconsistent response formatting. \n• Maintain shared Postman collections with environment variables and example payloads to streamline QA \ntesting and frontend integration. \n• Debug issues across application logs, database queries, and API layers; identify root causes and ship fixes \nwithout regressions. \n• Follow Git-based workflow — feature branches, atomic commits, pull requests, and peer code reviews — to \ncollaborate with a cross-functional team. \n• Coordinate with frontend developers and UI designers to align API contracts and ensure smooth, responsive \nuser experiences. \n• Built backend modules and REST APIs using Node.js and Express.js, implementing routing, middleware, \nauthentication, and database operations. \nPROJECTS \n \nNee Designss — E-commerce Platform\n\n• Developed backend modules for an e-commerce platform: product management, categories, coupons, \ninventory status control, and admin dashboard. \n• Implemented product variations, category mapping, image upload pipelines, and dynamic content rendering \nfor the storefront. \n• Wrote optimized SQL queries with joins, filtering, sorting, and pagination to handle catalog data efficiently \nat scale. \n• Partnered with the frontend team to deliver consistent API responses and a smooth, responsive shopping \nexperience. \nStack: Laravel, PHP, MySQL, REST APIs, JavaScript, MVC Architecture. \nMohit Minerals — Corporate Website & CMS \n• Developed and maintained a Laravel-based CMS/Admin Panel to manage dynamic website content, \nincluding Solutions, Media Corner, Career, Enquiries, and other content modules. \n• Built CRUD operations, database models, controllers, validation, and business logic for managing content \nthrough the admin panel. \n• Developed RESTful APIs in Laravel to provide CMS-managed data to the Next.js frontend and enable \ndynamic content rendering. \n• Tested and validated APIs using Postman, handled request/response scenarios and edge cases, and \nmaintained Postman collections for API documentation and frontend integration. \n• Worked with MySQL and Laravel Eloquent ORM for database operations and contributed to maintaining \nreliable backend functionality for the production website. \nStack: Laravel, PHP, MySQL, REST APIs, Next.js, Postman. \nReiasIndia — Real Estate Management Platform \n• Built backend modules in Laravel for a real-estate listing platform: property management, category modules, \nimage uploads, status filters, and content handling. \n• Designed an admin panel with lead management, pagination, filtering, and display-order controls to give \nnon-technical users full control over listings. \n• Modeled MySQL relationships and optimized joins to keep property search and listing queries fast as data \nvolume grew. \n• Developed secure REST APIs with validation and authentication, returning structured JSON for property \npages, project details, and blogs. \nStack: Laravel, PHP, MySQL, REST APIs, JavaScript, Bootstrap, MVC Architecture. \nEDUCATION \n \nIndira Gandhi National Open University  2023 – 2025 \nMaster of Computer Application 	Lucknow, Uttar Pradesh \nDr. Rammanohar Lohia Awadh University  2019 – 2022 \nBachelor of Arts 	Lucknow, Uttar Pradesh'),
(15, 6, 'Resume.pdf', 'resumes/iYEcqxEjCNuGdlpZKa3bzglMLMnUWP8BvtWthSne.pdf', 'application/pdf', 53980, '8a3ac88cdb0e454bdf3f7a345230428750f3283e3a95585de609628573e12e41', 'completed', 4, NULL, '2026-12-02 02:33:16', '2026-12-01 18:01:16', '2026-12-02 02:33:16', 'John Doe \nFull Address ▪ City, State, ZIP ▪ Phone Number ▪ E-mail \n \n \nOBJECTIVE: Design apparel print for an innovative retail company \n \nEDUCATION: \n \nUNIVERSITY OF MINNESOTA                                                                                            City, State \nCollege of Design                             May 2011 \n Bachelor of Science in Graphic Design  \n Cumulative GPA 3.93, Dean’s List \n Twin cities Iron Range Scholarship \n \nWORK EXPERIENCE: \n \n AMERICAN EAGLE                                                                                                                   City, State \n Sales Associate                                                                                                                  July 2009 - present \n Collaborated with the store merchandiser creating displays to attract clientele \n Use my trend awareness to assist customers in their shopping experience \n Thoroughly scan every piece of merchandise for inventory control \n Process shipment to increase my product knowledge \n \n PLANET BEACH                                                                                                                            City, State \n Spa Consultant                                                                                                                  Aug. 2008 - present \n Sell retail and memberships to meet company sales goals \n Build organizational skills by single handedly running all operating procedures \n Communicate with clients to fulfill their wants and needs \n Attend promotional events to market our services \n Handle cash and deposits during opening and closing  \n Received employee of the month award twice \n \nHEARTBREAKER                                                                    City, State \n Sales Associate    May 2008 – Aug. 2008 \n Stocked sales floor with fast fashion inventory \n Marked down items allowing me to see unsuccessful merchandise in a retail market \n Offered advice and assistance to each guest \n \nVICTORIA’S SECRET                                                                                                                City, State \nFashion Representative                                                                                                  Jan. 2006 – Feb. 2009 \n Applied my leadership skills by assisting in the training of coworkers \n Set up mannequins and displays in order to entice future customers \n Provided superior customer service by helping with consumer decisions \n Took seasonal inventory \n \nVOLUNTEER EXPERIENCE: \n \n TARGET CORPORATION                                                                                                           City, State \n Brand Ambassador                                                                                                                      August 2009 \n Represented Periscope Marketing and Target Inc. at a college event \n Engaged University of Minnesota freshman in the Target brand experience'),
(16, 5, 'resume_sample_student.pdf', 'resumes/37AEiw6zeLSUMKq6Ecg5a2N6vOIcwUQ24XwvBT38.pdf', 'application/pdf', 120009, 'f79fb4f73ea957ae4366fccbdf4d7085f301cd24104f6799d861c1db54506f39', 'completed', 4, NULL, '2026-12-02 02:33:16', '2026-12-01 18:01:16', '2026-12-02 02:33:16', 'Hayden Smith  \n214 Mitre Avenue, Park Hill, 3045 |  04	501 123 456  |  haydensmith@email.com \nPage 1 \n \n \n(Tip: Name, mobile number and email address are essential. Current address could be included \nespecially if you live nearby. Ensure that it is clearly displayed) \nCareer Objective  \nI am reliable hard working Y	ear 11 student seeking casual or part-time customer service work in a \nsports retail environment. Having played soccer for nine years and a keen all-round sports \nenthusiast, I am looking to contribute knowledge and proven communications skills.  \n \n(Tip: A career objective isn’t 	essential, but it’s useful if you don\'t have much experience and can \nconvey enthusiasm and motivation. Briefly summarise any work you have done, your strengths and \nrelevant expertise and state how you aim to apply this to your career goal. Adjust the statement to \nreflect the role you are applying for.)   \nAvailability \nMonday – Friday: 4.30pm – 10.00pm \nSaturday – Sunday: 8.00am – 11.00pm \n(up to 20 hours per week) \n \n(Tip: When looking for part-time casual work, it can be a good idea to include availability. If you’re a \nstudent, clearly state the maximum number of hours you are able to work per week.) \nKey Skills \n• Customer service ability demonstrated when working efficiently in soccer club canteen. \n• Numeracy skills for cash handling tasks proven by achieving good results for mathematics \nsubjects.  \n• Highly developed communication skills shown by receiving positive feedback from \nsupervisors after completing work experience.  \n• Strong ability to work as part of a team developed through participating in soccer since the \nage of eight . \n• Demonstrated organisation skills as a result handing all assignments in on time. \n• Able to take responsibility and solve problems proven through umpiring and coaching.  \n \n (Tip: Include 5-9 key skills as bullet points that you like using and that are relevant to the role. W	hen \napplying for advertised roles, match to any criteria listed in the advertisement. Use action words such \nas ‘demonstrated’ or ‘highly developed’ and then provide information about when, where and how \nyou’ve used the skill through your studies	, work experience, volunteering, sporting activities, etc.) \nEducation \nCurrent  \nPark Hill Secondary College  Year 11 \n• Subjects include: Maths, English, Business Management, VET studies in Sport and \nRecreation. \n \n(Tip: List your most recent education qualifications first including any relevant university degrees and \ncertificates. Professional development such as short training courses, workshops, licences, forms of \naccreditation, and other training can be included but is usually a separate heading.) \nWork Experience\n\nHayden Smith \nPage 2 \n \nDecember 2016 – March 2017 \nPark Hill Soccer Club Canteen  Customer service (volunteer) \n• Served customers. \n• Handled cash including operating of cash register. \n \nJune 2016 – February 201 7 \nArgo Newsagency  Newspaper deliverer \n• Delivered weekend newspapers to houses. \n \n(Tip: Focus on most recent work experience first. Include your job title, organisation name and dates. \nYears and months can be included. Include responsibilities and achievements for each role.) \nLeadership Roles  \n2016 – current  \nSoccer umpire for under 14 team Park Hill Soccer Club \n \n2017 – current  \nAssistant Coach for junior players Park Hill Soccer Club \n \n(Tip: Include any volunteering, community participation or leaderships roles.) \nInterests/Hobbies \n• Played soccer since the age of eight. \n• Keen spectator of soccer, football and cricket. \n \n(Tip: Including a section on 	interests can be useful if it’s relevant and active. Only include those \ninterests which are relevant to the job you are applying for or those which demonstrate your \nproactive or positive traits.)    \nReferees \nJohn Charles \nCoach \nHill Park Soccer Club \n0456 789 101 \nJohn_charles@hillpark.edu \nWendy Stevens \nYear 11 Coordinator \nHill Park Secondary College \n*Contact details available on request \n \n(Tip: If you decide to include referee contacts, notify the referee and indicate the type of roles that \nyou will be applying for. You may also want to provide them with a copy of your resume	. You can \nalso simply write ‘Available on request’.)'),
(17, 4, 'syzfjbzwjncs.pdf', 'resumes/bKFbu9rpJD9tZR2nQ7oY32uopG5NwF8NEjDy1ddv.pdf', 'application/pdf', 104989, 'a09eb1f7a29c3991b04e52fc47d191a4a6067b18ebc071196a7e8488af5aa38c', 'completed', 1, NULL, '2026-12-01 18:01:20', '2026-12-01 18:01:16', '2026-12-01 18:01:20', 'Jake Ryan\n123-456-7890|jake@su.edu|linkedin.com/in/jake|github.com/jake\nEducation\nSouthwestern University	Georgetown, TX\nBachelor of Arts in Computer Science, Minor in Business Aug. 2018 – May 2021\nBlinn College	Bryan, TX\nAssociate’s in Liberal Arts Aug. 2014 – May 2018\nExperience\nUndergraduate Research Assistant	June 2020 – Present\nTexas A&M University	College Station, TX\n•Developed a REST API using FastAPI and PostgreSQL to store data from learning management systems\n•Developed a full-stack web application using Flask, React, PostgreSQL and Docker to analyze GitHub data\n•Explored ways to visualize GitHub collaboration in a classroom setting\nInformation Technology Support Specialist	Sep. 2018 – Present\nSouthwestern University	Georgetown, TX\n•Communicate with managers to set up campus computers used on campus\n•Assess and troubleshoot computer problems brought by students, faculty and staff\n•Maintain upkeep of computers, classroom equipment, and 200 printers across campus\nArtificial Intelligence Research Assistant	May 2019 – July 2019\nSouthwestern University	Georgetown, TX\n•Explored methods to generate video game dungeons based off ofThe Legend of Zelda\n•Developed a game in Java to test the generated dungeons\n•Contributed 50K+ lines of code to an established codebase via Git\n•Conducted a human subject study to determine which video game dungeon generation technique is enjoyable\n•Wrote an 8-page paper and gave multiple presentations on-campus\n•Presented virtually to the World Conference on Computational Intelligence\nProjects\nGitlytics|Python, Flask, React, PostgreSQL, Docker	June 2020 – Present\n•Developed a full-stack web application using with Flask serving a REST API with React as the frontend\n•Implemented GitHub OAuth to get data from user’s repositories\n•Visualized GitHub data to show collaboration\n•Used Celery and Redis for asynchronous tasks\nSimple Paintball|Spigot API, Java, Maven, TravisCI, Git	May 2018 – May 2020\n•Developed a Minecraft server plugin to entertain kids during free time for a previous job\n•Published plugin to websites gaining 2K+ downloads and an average 4.5/5-star review\n•Implemented continuous delivery using TravisCI to build the plugin upon new a release\n•Collaborated with Minecraft server administrators to suggest features and get feedback about the plugin\nTechnical Skills\nLanguages: Java, Python, C/C++, SQL (Postgres), JavaScript, HTML/CSS, R\nFrameworks: React, Node.js, Flask, JUnit, WordPress, Material-UI, FastAPI\nDeveloper Tools: Git, Docker, TravisCI, Google Cloud Platform, VS Code, Visual Studio, PyCharm, IntelliJ, Eclipse\nLibraries: pandas, NumPy, Matplotlib'),
(18, NULL, 'szbrrwnrfksk.pdf', 'resumes/hDFR0V30RR2GHEAGln97EgcYzv1asmgRZwBhw1SS.pdf', 'application/pdf', 325424, 'ba49e2c821b2da2f640a77cf29b089940ecdd50e83dd6a8fb386aa0e65b4f710', 'processing', 6, NULL, NULL, '2026-12-02 02:12:25', '2026-12-02 02:36:41', NULL),
(19, 7, 'karan_resume.pdf', 'resumes/gSvokbNHzAfxzTdROe1BWczNFu1rQePNyIzcMNDk.pdf', 'application/pdf', 34445, '3d37e4b129a7422710d84fdb2431b45ac89b2772164845877b4ce471901943de', 'completed', 1, NULL, '2026-12-02 02:33:16', '2026-12-02 02:32:44', '2026-12-02 02:33:16', 'KARAN PRATAP SINGH\n(415) 602-9452|San Francisco, CA|contact@karanpratapsingh.com\nkaranpratapsingh.com|linkedin.com/karan99|github.com/karanpratapsingh\nSKILLS\nProgramming Golang, Python, TypeScript, JavaScript, Java, PostgreSQL, Redis, GraphQL\nFrameworks Express.js, Django, Flask, FastAPI, Spring Boot, React.js, Next.js\nDevOps	Docker, Kubernetes, Terraform, Pulumi, Jenkins\nCloud Providers Amazon Web Services (AWS), Google Cloud Platform (GCP)\nEXPERIENCE\nSoftware Engineer	02/05/2024 - Present\nApple Inc.	Cupertino, CA\nSenior Software Engineer	05/03/2023 - 01/26/2024\nThe Guardian Life Insurance Company of America	Holmdel, NJ\n•Developed features for Guardian Anytime web app leveraging React.js and Node.jsserving over 4M users.\n•Migrated legacy Java SOAP APIs to RESTful APIs usingSpring Bootensuring robust code quality.\n•Improved reliability and maintainability of React.js application byincreasing test coverage by 12%.\nSenior Engineer	12/07/2020 - 05/13/2023\nCurebase	San Francisco, CA\n•Designed scalable REST and GraphQL APIs usingTypeScript, Node.js, Redis, and PostgreSQL.\n•Led initiative for codebase migration to TypeScript,reducing cost and API latency by 50%.\n•Builtfault-tolerant, horizontally scalable multi-tenancyfor core SaaS product leveragingAWS (ALB,\nECS, S3, RDS, SQS, DynamoDB) with a focus onsecurity, GDPR, and HIPAA compliance .\n•UtilizedGolang, Python, and Terraformto develop business-critical internal tools and simplify SDLC.\nSoftware Developer	05/26/2020 - 01/31/2021\nQuotient Inc.	Maryland, USA (Remote)\n•Created a digital asset management platform usingReact, TypeScript, Node.js, and GraphQL.\n•Implementedterabyte-scale data ingestion and streamingwith Node.js forover 150 million artifacts.\n•Designed end-to-end GraphQL data layer and client-side enterprise search solution with React.\n•Optimized production CI/CD pipeline using Docker multi-stage builds,reducing container size by 80%.\nSoftware Developer	08/17/2019 - 06/07/2020\nStewards	London, UK (Remote)\n•Implemented event-driven food delivery mobile application with React Native.\n•Consolidated internal sales and custom B2B integrations with React and Node.js.\n•Edge-optimized GraphQL API utilizing Google Cloud CDN,increasing customer retention by 60%.\nPUBLICATIONS\n•Manas Singh,Karan Pratap Singhet al.“System and method for defense in depth of one or more\nsoftware delivery pipelines”. US Patent Application No. 18373596. Filed September 27, 2023.\n•Manas Singh,Karan Pratap Singhet al.“System and method for continuous automated threat\nmodeling”. US Patent Application No. 18230253. Filed August 4, 2023.\n•“Learn Go”, Published Jan 2023, ISBN 979-8-9883975-4-0.\n•“System Design”, Published Aug 2022, ISBN 979-8-9883975-8-8.\n\nACHIEVEMENTS\n•Co-authored U.S. patents,contributing novel solutions in software security and delivery pipelines.\n•Author and maintainer of “System Design”, ranked amongstGitHub’s top 500 global repositorieswith\nover38K starsand40K monthly views.\n•Published50+ technical articleson software engineering topics such as distributed systems, microservices,\nsoftware architecture, and DevOps on Mediumand Dev.to, reaching over2 million views.\n•Created and managed aYouTube channel on software engineering, producing educational tutorials\nthat havereached 70K+ developers globally.\n•Published technical books on “System Design” and “Learn Go”,contributing practical guidance and\ninsights to the software engineering community.\n•Contributed to open-source projects, acknowledged inReact Native v0.60 by Meta.\nPROJECTS\n•ScaleETL- High-performance CLI for partitioning, transforming, loading, and searching CSV datasets up\nto1 billion rows.\n•Preview Environments- On-demand ephemeral, secure, and isolated AWS infrastructure to accelerate\nearly Product and QA collaboration and improve cross-team visibility.\n•HyperTrade- Distributed system for automated cryptocurrency trading across multiple exchanges.\n•Full Stack Starter Kit- Scalable, GraphQL first template used by1200+ developers.\n•Proximity- Privacy-focused, open-source social media platform with over10,000 users.\nEDUCATION\nBachelors of Technology, Computer Science and Engineering	2017 - 2021\nSRM Institute of Science and Technology	Delhi NCR, India');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('3jQfqzNLAt8LIuXk0h6vNTX4uyBYRH3ikXHYg2Sa', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36', 'eyJfdG9rZW4iOiJ5bDd6UlQ3NFdpelJ4cjcxVjVKTWZ5V2o4Z1ZIMzdMMHl1VVVFT2dyIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1796121658),
('BMyxV4AAlsUsTOsxCYSEsS9dFpoR9HViqOjEKMTR', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJXWDBZYzlJZTc2MXR4TElyMHpxazVMVHR4ZTFpN2ROdnB5dGFIc3hrIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1796197256),
('csi9ZlM9sFHJ7Eq8RFwqH6GNiOkGFyLx3JPbL1yZ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36', 'eyJfdG9rZW4iOiIyQ3dKMU9sUndpZjV6eHlrZHV2ampLVWJOSndldGFOVHFsYXRQVjB4IiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1796191084),
('YKloTg9MCAZm8Zu1XkBDYH4AejbGdisijG05XBB4', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJRcjhCNDNabFVOOG16SWNvSDFMRm9idVh1c25HcE9lSldadWlmZldsIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1796161139),
('ZEFMWqaDx7ApVg7xBqgieAmd17DO0sOE7B6jM2AV', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiIwaHVLWTlYcjJyS2s2NmFxYktKcmxHcTJEeGZHQWhXUzZlUzllMmlGIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOm51bGx9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1796151361);

-- --------------------------------------------------------

--
-- Table structure for table `skills`
--

CREATE TABLE `skills` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `skills`
--

INSERT INTO `skills` (`id`, `name`, `created_at`, `updated_at`) VALUES
(17, 'PHP', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(18, 'Laravel', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(19, 'JavaScript', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(20, 'Node.js', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(21, 'Express.js', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(22, 'Next.js', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(23, 'HTML', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(24, 'CSS', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(25, 'Bootstrap', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(26, 'MySQL', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(27, 'PostgreSQL', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(28, 'Git', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(29, 'GitHub', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(30, 'Linux', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(31, 'OOP', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(32, 'MVC', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(33, 'Redis', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(34, 'REST API', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(35, 'Docker', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(36, 'Python', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(37, 'Java', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(38, 'C++', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(39, 'WordPress', '2026-12-01 18:01:20', '2026-12-01 18:01:20'),
(40, 'React.js', '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(41, 'GraphQL', '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(42, 'Kubernetes', '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(43, 'AWS', '2026-12-02 02:33:16', '2026-12-02 02:33:16'),
(44, 'TypeScript', '2026-12-02 02:33:16', '2026-12-02 02:33:16');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'admin'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`) VALUES
(4, 'Priyanshu Admin', 'priyanshu@admin.com', NULL, '$2y$12$1QT6TrEEp8Uv1vLP8gLSbeB83RxU7bQvlcuhu7boksv5X7oklN3d2', NULL, '2026-12-01 07:16:07', '2026-12-01 07:16:07', 'admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `applicants`
--
ALTER TABLE `applicants`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `applicants_email_unique` (`email`),
  ADD KEY `applicants_current_designation_index` (`current_designation`);

--
-- Indexes for table `applicant_educations`
--
ALTER TABLE `applicant_educations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `applicant_educations_applicant_id_foreign` (`applicant_id`);

--
-- Indexes for table `applicant_experiences`
--
ALTER TABLE `applicant_experiences`
  ADD PRIMARY KEY (`id`),
  ADD KEY `applicant_experiences_applicant_id_foreign` (`applicant_id`),
  ADD KEY `applicant_experiences_company_name_index` (`company_name`);

--
-- Indexes for table `applicant_skills`
--
ALTER TABLE `applicant_skills`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `applicant_skills_applicant_id_skill_id_unique` (`applicant_id`,`skill_id`),
  ADD KEY `applicant_skills_skill_id_foreign` (`skill_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `processing_logs`
--
ALTER TABLE `processing_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `processing_logs_resume_id_foreign` (`resume_id`),
  ADD KEY `processing_logs_status_index` (`status`);

--
-- Indexes for table `resumes`
--
ALTER TABLE `resumes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `resumes_file_hash_unique` (`file_hash`),
  ADD KEY `resumes_applicant_id_foreign` (`applicant_id`),
  ADD KEY `resumes_status_index` (`status`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `skills_name_unique` (`name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `applicants`
--
ALTER TABLE `applicants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `applicant_educations`
--
ALTER TABLE `applicant_educations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `applicant_experiences`
--
ALTER TABLE `applicant_experiences`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `applicant_skills`
--
ALTER TABLE `applicant_skills`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=65;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `processing_logs`
--
ALTER TABLE `processing_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT for table `resumes`
--
ALTER TABLE `resumes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `skills`
--
ALTER TABLE `skills`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `applicant_educations`
--
ALTER TABLE `applicant_educations`
  ADD CONSTRAINT `applicant_educations_applicant_id_foreign` FOREIGN KEY (`applicant_id`) REFERENCES `applicants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `applicant_experiences`
--
ALTER TABLE `applicant_experiences`
  ADD CONSTRAINT `applicant_experiences_applicant_id_foreign` FOREIGN KEY (`applicant_id`) REFERENCES `applicants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `applicant_skills`
--
ALTER TABLE `applicant_skills`
  ADD CONSTRAINT `applicant_skills_applicant_id_foreign` FOREIGN KEY (`applicant_id`) REFERENCES `applicants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `applicant_skills_skill_id_foreign` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `processing_logs`
--
ALTER TABLE `processing_logs`
  ADD CONSTRAINT `processing_logs_resume_id_foreign` FOREIGN KEY (`resume_id`) REFERENCES `resumes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `resumes`
--
ALTER TABLE `resumes`
  ADD CONSTRAINT `resumes_applicant_id_foreign` FOREIGN KEY (`applicant_id`) REFERENCES `applicants` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
