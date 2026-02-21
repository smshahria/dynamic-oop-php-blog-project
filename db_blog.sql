-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 21, 2026 at 06:16 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_blog`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_category`
--

CREATE TABLE `tbl_category` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_category`
--

INSERT INTO `tbl_category` (`id`, `name`) VALUES
(9, 'Fleet Management'),
(10, 'Logistics & Delivery Services'),
(11, 'Vehicle Tracking System'),
(12, 'Route Optimization'),
(13, 'Cargo & Freight Services'),
(14, 'Driver Management'),
(15, 'Transport Analytics & Reports'),
(16, 'Maintenance & Fuel Management');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_contact`
--

CREATE TABLE `tbl_contact` (
  `id` int(11) NOT NULL,
  `firstname` varchar(255) NOT NULL,
  `lastname` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `status` int(11) NOT NULL DEFAULT 0,
  `date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_contact`
--

INSERT INTO `tbl_contact` (`id`, `firstname`, `lastname`, `email`, `body`, `status`, `date`) VALUES
(3, 'sourov', 'shahriar', 'shahriarsourov910@gmail.com', 'frnkfng', 1, '2026-02-21 07:04:59');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_footer`
--

CREATE TABLE `tbl_footer` (
  `id` int(11) NOT NULL,
  `note` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_footer`
--

INSERT INTO `tbl_footer` (`id`, `note`) VALUES
(1, 'Sourov');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_page`
--

CREATE TABLE `tbl_page` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `body` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_page`
--

INSERT INTO `tbl_page` (`id`, `name`, `body`) VALUES
(1, 'About Us', '<p data-start=\"236\" data-end=\"566\"><strong data-start=\"236\" data-end=\"270\">TransTrack Transport Solutions</strong> is a leading smart transport and fleet management platform designed to streamline and optimize transportation operations for businesses of all sizes. Our mission is to make vehicle management, logistics, and delivery services more efficient, safe, and cost-effective through modern technology.</p>\r\n<p data-start=\"568\" data-end=\"608\">With TransTrack, companies can easily:</p>\r\n<p data-start=\"568\" data-end=\"608\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; Monitor and manage their entire fleet in real-time</p>\r\n<p data-start=\"568\" data-end=\"608\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;Track vehicle locations and driver performance</p>\r\n<p data-start=\"568\" data-end=\"608\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; Optimize routes to save time and fuel</p>\r\n<p data-start=\"568\" data-end=\"608\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; Manage cargo, shipments, and deliveries efficiently</p>\r\n<p data-start=\"568\" data-end=\"608\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; Generate analytics and reports to make informed business decisions</p>\r\n<p data-start=\"568\" data-end=\"608\">&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; Schedule maintenance and control operational costs</p>\r\n<p data-start=\"940\" data-end=\"1210\">At TransTrack, we believe in combining innovation, reliability, and smart solutions to enhance the way businesses manage transport operations. Our goal is to empower companies to deliver excellence, maintain safety, and improve efficiency across every journey.</p>\r\n<p data-start=\"1212\" data-end=\"1270\"><strong data-start=\"1212\" data-end=\"1268\">&ldquo;Driving Your Business Forward, Safely and Smartly.&rdquo;</strong></p>\r\n<p>\"</p>'),
(2, 'Privacy', '<p data-start=\"239\" data-end=\"430\">At <strong data-start=\"242\" data-end=\"276\">TransTrack Transport Solutions</strong>, your privacy is important to us. We collect only necessary information, such as your name, email, and fleet data, to provide and improve our services.</p>\r\n<p data-start=\"432\" data-end=\"567\">We do not sell or share your personal information with third parties except to trusted service providers or when required by law.</p>\r\n<p data-start=\"569\" data-end=\"689\">We use secure systems and encryption to protect your data, and cookies may be used to enhance your website experience.</p>\r\n<p data-start=\"691\" data-end=\"826\">You can access, update, or request deletion of your information at any time. For questions, contact us at <a class=\"decorated-link cursor-pointer\" rel=\"noopener\" data-start=\"799\" data-end=\"821\">support@transtrack.com</a>.</p>\r\n<p data-start=\"828\" data-end=\"874\">&ldquo;Your Data, Your Privacy, Our Commitment.&rdquo;</p>'),
(3, 'DMCA', '<p data-start=\"189\" data-end=\"315\">All content on TransTrack Transport Solutions is protected by copyright. Unauthorized use or reproduction is prohibited.</p>\r\n<p data-start=\"317\" data-end=\"437\">If you believe your copyrighted work is used here without permission, please contact us at <a class=\"decorated-link cursor-pointer\" rel=\"noopener\" data-start=\"410\" data-end=\"432\">support@transtrack.com</a>.</p>\r\n<p data-start=\"439\" data-end=\"483\">&ldquo;Respect Copyright. Protect Creativity.&rdquo;</p>');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_post`
--

CREATE TABLE `tbl_post` (
  `id` int(11) NOT NULL,
  `cat` int(11) NOT NULL,
  `tittle` varchar(255) NOT NULL,
  `body` text NOT NULL,
  `image` varchar(255) NOT NULL,
  `author` varchar(50) NOT NULL,
  `tags` varchar(255) NOT NULL,
  `date` timestamp NOT NULL DEFAULT current_timestamp(),
  `userid` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_post`
--

INSERT INTO `tbl_post` (`id`, `cat`, `tittle`, `body`, `image`, `author`, `tags`, `date`, `userid`) VALUES
(16, 9, 'Fleet management  post', '<p data-start=\"110\" data-end=\"370\">Fleet Management is the process of monitoring and managing a company&rsquo;s vehicles to ensure smooth, safe, and cost-effective operations. It includes vehicle tracking, maintenance scheduling, fuel monitoring, driver performance management, and route optimization.</p>\r\n<p data-start=\"372\" data-end=\"632\">With modern fleet management systems, businesses can reduce operational costs, improve efficiency, and make better data-driven decisions. By using real-time tracking and smart analytics, companies can ensure timely deliveries and maintain high service quality.</p>', 'upload/09d0f67541.jpeg', 'admin', 'Fleet Management  Vehicle Fleet  Fleet Tracking  GPS Tracking', '2026-02-21 05:43:34', 1),
(17, 10, 'logistic & delivery Services post', '<p>Our Logistics &amp; Delivery Services streamline the movement of goods from origin to destination. With optimized routes, real-time tracking, and timely deliveries, we ensure your shipments reach safely and efficiently every time.</p>', 'upload/2d4d2c67ac.jpeg', 'admin', 'Logistics Services  Delivery Management  Supply Chain  Shipment Tracking  Cargo Delivery  Timely Delivery', '2026-02-20 05:47:17', 1),
(18, 11, 'Vehicle Tracking System Post', '<p>The Vehicle Tracking System provides real-time GPS tracking of all your vehicles. It improves security, monitors driver behavior, and helps managers make data-driven decisions to enhance fleet performance and operational efficiency.</p>', 'upload/0c0900120c.jpeg', 'admin', 'Vehicle Tracking  GPS Tracking  Real-Time Tracking  Fleet Monitoring  Vehicle Security  Smart Transport', '2026-02-21 05:48:15', 1),
(19, 12, 'Route Optimization', '<p>Route Optimization ensures that every journey is efficient, saving time, fuel, and costs. Using intelligent algorithms, our system identifies the fastest and safest routes, reducing delays and improving delivery schedules.</p>', 'upload/0b16761594.jpeg', 'admin', 'Route Planning  Route Optimization  Smart Routing  Delivery Efficiency  Transport Planning  Time & Fuel Saving', '2026-02-21 05:49:08', 1),
(20, 13, 'Cargo & Freight Services Post ', '<p>Cargo &amp; Freight Services provide safe and reliable transportation of goods, whether large shipments or sensitive materials. We handle loading, transport, and delivery with full accountability and tracking.</p>', 'upload/c94c9ad11b.jpeg', 'admin', 'Cargo Transport  Freight Management  Goods Delivery  Shipping Solutions  Bulk Transport  Safe Cargo', '2026-02-21 06:00:21', 1),
(21, 14, 'Driver Mangement Post', '<p data-start=\"1656\" data-end=\"1887\">Driver Management allows businesses to monitor and evaluate driver performance, ensure compliance with safety standards, and maintain detailed logs. This improves safety, accountability, and operational efficiency across the fleet.</p>', 'upload/6b2213fc9a.jpeg', 'admin', 'Driver Management  Driver Performance  Driver Monitoring  Fleet Safety  Compliance Management  Transport Personnel', '2026-02-21 06:05:10', 1),
(22, 15, 'Transport Analytics & Reports', '<p>Our Transport Analytics &amp; Reports provide valuable insights into fleet performance. Track vehicle utilization, fuel consumption, delivery times, and operational costs to make smarter, data-driven business decisions.</p>', 'upload/4aef0b9cfa.png', 'admin', 'Fleet Analytics  Transport Reports  Vehicle Performance  Operational Insights  Data-Driven Decisions  Logistics Analytics', '2026-02-21 06:07:52', 1),
(23, 16, 'Maintenance & Fuel Management post', '<p>Maintenance &amp; Fuel Management ensures vehicles are in optimal condition while reducing unnecessary expenses. Scheduled maintenance, fuel tracking, and cost analysis help businesses extend vehicle life and minimize downtime.</p>', 'upload/0804b36a65.jpeg', 'admin', 'Vehicle Maintenance  Fuel Management  Cost Optimization  Fleet Health  Scheduled Maintenance  Fuel Efficiency', '2026-02-21 06:09:40', 1);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_slider`
--

CREATE TABLE `tbl_slider` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_slider`
--

INSERT INTO `tbl_slider` (`id`, `title`, `image`) VALUES
(1, 'First Slider Title', 'upload/slider/e02e015b29.jpg'),
(2, 'Second Slider Title', 'upload/slider/a8c5db82b2.jpg'),
(3, 'Third Slider Title', 'upload/slider/7700ded86c.jpg'),
(5, 'Forth Silder Title', 'upload/slider/4602dd63c6.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_social`
--

CREATE TABLE `tbl_social` (
  `id` int(11) NOT NULL,
  `fb` varchar(255) NOT NULL,
  `tw` varchar(255) NOT NULL,
  `ln` varchar(255) NOT NULL,
  `gp` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_social`
--

INSERT INTO `tbl_social` (`id`, `fb`, `tw`, `ln`, `gp`) VALUES
(1, 'http://facebook.com/monirdhk.it', 'http://twitter.com', 'http://linkedin.com', 'http://google.com');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_theme`
--

CREATE TABLE `tbl_theme` (
  `id` int(11) NOT NULL,
  `theme` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_theme`
--

INSERT INTO `tbl_theme` (`id`, `theme`) VALUES
(1, 'red');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user`
--

CREATE TABLE `tbl_user` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(32) NOT NULL,
  `email` varchar(255) NOT NULL,
  `details` varchar(255) NOT NULL,
  `role` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tbl_user`
--

INSERT INTO `tbl_user` (`id`, `name`, `username`, `password`, `email`, `details`, `role`) VALUES
(5, '', 'sourov', '202cb962ac59075b964b07152d234b70', 'shahriarsourov910@gmail.com', '', 1);

-- --------------------------------------------------------

--
-- Table structure for table `title_slogan`
--

CREATE TABLE `title_slogan` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `slogan` varchar(255) NOT NULL,
  `logo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `title_slogan`
--

INSERT INTO `title_slogan` (`id`, `title`, `slogan`, `logo`) VALUES
(1, 'TransTrack Transport Solutions', 'Driving Excellence. Delivering Trust', 'upload/logo.png');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_category`
--
ALTER TABLE `tbl_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_contact`
--
ALTER TABLE `tbl_contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_footer`
--
ALTER TABLE `tbl_footer`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_page`
--
ALTER TABLE `tbl_page`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_post`
--
ALTER TABLE `tbl_post`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_slider`
--
ALTER TABLE `tbl_slider`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_social`
--
ALTER TABLE `tbl_social`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_theme`
--
ALTER TABLE `tbl_theme`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_user`
--
ALTER TABLE `tbl_user`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `title_slogan`
--
ALTER TABLE `title_slogan`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_category`
--
ALTER TABLE `tbl_category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `tbl_contact`
--
ALTER TABLE `tbl_contact`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_footer`
--
ALTER TABLE `tbl_footer`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_page`
--
ALTER TABLE `tbl_page`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_post`
--
ALTER TABLE `tbl_post`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `tbl_slider`
--
ALTER TABLE `tbl_slider`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_social`
--
ALTER TABLE `tbl_social`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_theme`
--
ALTER TABLE `tbl_theme`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_user`
--
ALTER TABLE `tbl_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `title_slogan`
--
ALTER TABLE `title_slogan`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
