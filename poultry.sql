-- phpMyAdmin SQL Dump
-- version 2.11.0
-- http://www.phpmyadmin.net
--
-- Host: localhost
-- Generation Time: Oct 01, 2021 at 09:48 PM
-- Server version: 5.0.45
-- PHP Version: 5.2.4

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";

--
-- Database: `poultry`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL auto_increment,
  `uname` varchar(100) NOT NULL,
  `pword` varchar(100) NOT NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=2 ;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `uname`, `pword`) VALUES
(1, 'admin', 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `poultry`
--

CREATE TABLE `poultry` (
  `id` int(11) NOT NULL auto_increment,
  `pname` varchar(110) NOT NULL,
  `section` varchar(110) NOT NULL,
  `quantity` varchar(110) NOT NULL,
  `age` varchar(11) NOT NULL,
  `sdate` timestamp NOT NULL default CURRENT_TIMESTAMP on update CURRENT_TIMESTAMP,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `poultry`
--

INSERT INTO `poultry` (`id`, `pname`, `section`, `quantity`, `age`, `sdate`) VALUES
(1, 'Broilers', 'Broilers-Block A', '28', '2 Weeks', '2021-10-01 20:37:07'),
(2, 'Turkey', 'Turkey-Block A', '13', '2 Weeks', '2021-10-01 20:47:22'),
(3, 'Rabbit', 'Rabbit-Block A', '43', '8 Weeks', '2021-10-01 19:39:36');

-- --------------------------------------------------------

--
-- Table structure for table `section`
--

CREATE TABLE `section` (
  `id` int(11) NOT NULL auto_increment,
  `section` varchar(110) NOT NULL,
  `block` varchar(110) NOT NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=5 ;

--
-- Dumping data for table `section`
--

INSERT INTO `section` (`id`, `section`, `block`) VALUES
(1, 'Broilers', 'Block A'),
(2, 'Rabbit', 'Block CB'),
(3, 'Turkey', 'Block A'),
(4, 'Rabbit', 'Block A');

-- --------------------------------------------------------

--
-- Table structure for table `trans`
--

CREATE TABLE `trans` (
  `id` int(11) NOT NULL auto_increment,
  `pname` varchar(110) NOT NULL,
  `section` varchar(110) NOT NULL,
  `quantity` varchar(110) NOT NULL,
  `sdate` timestamp NOT NULL default CURRENT_TIMESTAMP on update CURRENT_TIMESTAMP,
  `price` varchar(11) NOT NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB  DEFAULT CHARSET=latin1 AUTO_INCREMENT=4 ;

--
-- Dumping data for table `trans`
--

INSERT INTO `trans` (`id`, `pname`, `section`, `quantity`, `sdate`, `price`) VALUES
(2, 'Broilers', 'Broilers-Block A', '12', '2021-10-01 20:37:07', '120000'),
(3, 'Turkey', 'Turkey-Block A', '10', '2021-10-01 20:47:22', '4500');
