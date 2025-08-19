create database paperdb;
use paperdb;
CREATE TABLE submission (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(255),
    student_id VARCHAR(50),
    email VARCHAR(255),
    college VARCHAR(255),
    stream VARCHAR(100),
    course VARCHAR(100),
    title VARCHAR(255),
    abstract TEXT,
    doc_upload_path TEXT,
    status VARCHAR(50)
);
select * from submission;
CREATE TABLE admins (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);
INSERT INTO admins (username, password) VALUES ('admin', 'admin2005');
ALTER TABLE submission ADD COLUMN   submitted_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

INSERT INTO submission (id, student_name, student_id, email, college, stream, course, title, abstract, doc_link, doc_upload_path, status, submitted_on) VALUES (1, 'kajal', '0123', 'v.nthiyashree2005@gmail.com', 'agac', 'Science', 'bsc ai', 'Artificial intelligence', 'artificial intelligence importance', NULL, 'static\\uploads\\rr_01_artificial_intelligence.pdf', 'Accepted', '2025-08-19 19:59:33');
INSERT INTO submission (id, student_name, student_id, email, college, stream, course, title, abstract, doc_link, doc_upload_path, status, submitted_on) VALUES (2, 'pooja', '1234', 'pooja@gmail.com', 'IIT,kanpur', 'Engineering', 'B.TECH data science', 'data science', 'Data Science is an interdisciplinary field that combines statistics, computer science, and domain expertise to extract meaningful insights from vast amounts of data. In todayâ€™s digital era, organizations generate enormous datasets, and Data Science provides the tools and techniques to analyze, visualize, and interpret them effectively.', NULL, 'static\\uploads\\Data_Science_Presentation.pdf', 'Rejected', '2025-08-19 20:09:05');
INSERT INTO submission (id, student_name, student_id, email, college, stream, course, title, abstract, doc_link, doc_upload_path, status, submitted_on) VALUES (3, 'anupama', '34566', 'v.nthiyashree2005@gmail.com', 'IIT,kanpur', 'Engineering', 'BE ai', 'Artificial intelligence', 'Artificial intelligence importance', NULL, 'static\\uploads\\rr_01_artificial_intelligence.pdf', 'Accepted', '2025-08-19 20:38:09');
INSERT INTO submission (id, student_name, student_id, email, college, stream, course, title, abstract, doc_link, doc_upload_path, status, submitted_on) VALUES (4, 'vinod', '6543', 'v.navaneethakrishnan2004@gmail.com', 'IIT,Madras', 'Engineering', 'B.TECH computer science', 'Java SE 8 features', 'Java SE 8 marked a major evolution in the Java programming language, introducing features that enhanced both productivity and performance. Among the most significant are Lambda Expressions and the Stream API, which support functional-style programming and simplify operations on collections.', NULL, 'static\\uploads\\java_se_8_nm.pdf', 'Pending', '2025-08-19 21:08:04');
INSERT INTO submission (id, student_name, student_id, email, college, stream, course, title, abstract, doc_link, doc_upload_path, status, submitted_on) VALUES (5, 'nihiya', '67865', 'nihiya@gmail.com', 'agac', 'Science', 'bsc IT', 'about microsoft word', 'Microsoft Word is one of the most widely used word processing applications, designed to create, edit, format, and share documents efficiently. It provides users with powerful features such as spell check, grammar correction, templates, tables, mail merge, and support for multimedia elements.', NULL, 'static\\uploads\\word_sound_apache.pdf', 'Rejected', '2025-08-19 21:17:27');
INSERT INTO submission (id, student_name, student_id, email, college, stream, course, title, abstract, doc_link, doc_upload_path, status, submitted_on) VALUES (6, 'shree', '98765', 'karthikeyaniveera1976@gmail.com', 'Alagappa govt arts college,karaikudi', 'Science', 'BCA', 'Hibernate framework', 'Mapping (ORM) framework for Java that simplifies database programming by bridging the gap between object-oriented applications and relational databases. It eliminates the need for complex SQL queries by allowing developers to work directly with Java objects, which are automatically mapped to database tables.', NULL, 'static\\uploads\\DB_FOUNDATIONS-hackathon-ns.docx', 'Accepted', '2025-08-19 21:28:08');
INSERT INTO submission (id, student_name, student_id, email, college, stream, course, title, abstract, doc_link, doc_upload_path, status, submitted_on) VALUES (7, 'anand', '12345', 'karthikeyaniveera1976@gmail.com', 'agac', 'Arts', 'B.com', 'Apache maven', 'Apache Maven is a popular build automation and project management tool primarily used for Java-based projects. It simplifies the build process by using a standardized Project Object Model (POM) to manage dependencies, plugins, and project configurations.', NULL, 'static\\uploads\\word_sound_apache.pdf', 'Pending', '2025-08-19 21:31:41');
INSERT INTO submission (id, student_name, student_id, email, college, stream, course, title, abstract, doc_link, doc_upload_path, status, submitted_on) VALUES (8, 'vinitha', '7653', 'v.nithiyashree2005@gmail.com', 'IIT,kanpur', 'Engineering', 'B.tech AI', 'Hibernate framework', 'Hibernate is a powerful open-source Object Relational Mapping (ORM) framework for Java that simplifies database programming by bridging the gap between object-oriented applications and relational databases.', NULL, 'static\\uploads\\word_sound_apache.pdf', 'Pending', '2025-08-19 21:43:55');
INSERT INTO submission (id, student_name, student_id, email, college, stream, course, title, abstract, doc_link, doc_upload_path, status, submitted_on) VALUES (9, 'deva', '2034', 'v.nithiyashree2005@gmail.com', 'agac', 'Science', 'Bsc cs', 'AI', 'importance of artificial intelligence', NULL, 'static\\uploads\\rr_01_artificial_intelligence.pdf', 'Pending', '2025-08-19 21:48:51');


SELECT CONCAT(
    'INSERT INTO submission (id, student_name, student_id, email, college, stream, course, title, abstract, doc_link, doc_upload_path, status, paper_id, submitted_on) VALUES (',
    id, ', ',
    QUOTE(student_name), ', ',
    QUOTE(student_id), ', ',
    QUOTE(email), ', ',
    QUOTE(college), ', ',
    QUOTE(stream), ', ',
    QUOTE(course), ', ',
    QUOTE(title), ', ',
    QUOTE(abstract), ', ',
    QUOTE(doc_link), ', ',
    QUOTE(doc_upload_path), ', ',
    QUOTE(status), ', ',
    IFNULL(QUOTE(submitted_on), 'NULL'),
    ');'
) AS export_sql
FROM submission;

alter table submission drop paper_id; 