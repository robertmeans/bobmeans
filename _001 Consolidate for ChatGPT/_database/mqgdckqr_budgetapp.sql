-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 24, 2026 at 10:25 AM
-- Server version: 10.11.19-MariaDB-cll-lve
-- PHP Version: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mqgdckqr_budgetapp`
--
CREATE DATABASE IF NOT EXISTS `mqgdckqr_budgetapp` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `mqgdckqr_budgetapp`;

-- --------------------------------------------------------

--
-- Table structure for table `billing_accounts`
--

CREATE TABLE `billing_accounts` (
  `billing_account_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `billing_name` varchar(150) NOT NULL,
  `vendor_name` varchar(150) DEFAULT NULL,
  `login_url` varchar(2048) DEFAULT NULL,
  `intake_note` varchar(255) DEFAULT NULL,
  `cadence` enum('monthly','annual','custom') NOT NULL DEFAULT 'monthly',
  `reserve_style` enum('sinking_fund','prepaid','manual_reserve') NOT NULL DEFAULT 'sinking_fund',
  `default_amount` decimal(10,2) DEFAULT NULL,
  `annual_cost` decimal(10,2) DEFAULT NULL,
  `reserve_balance` decimal(10,2) NOT NULL DEFAULT 0.00,
  `reserve_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `next_due_date` date NOT NULL,
  `actual_due_date` date DEFAULT NULL,
  `auto_advance_on_payment` tinyint(1) NOT NULL DEFAULT 1,
  `paid_through_date` date DEFAULT NULL,
  `last_paid_date` date DEFAULT NULL,
  `renewal_term_months` int(10) UNSIGNED NOT NULL DEFAULT 12,
  `due_day_of_month` tinyint(3) UNSIGNED DEFAULT NULL,
  `due_month_of_year` tinyint(3) UNSIGNED DEFAULT NULL,
  `default_funding_account_id` int(10) UNSIGNED DEFAULT NULL,
  `transfer_from_funding_account_id` int(10) UNSIGNED DEFAULT NULL,
  `is_autopay` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `closed_at` datetime DEFAULT NULL,
  `closure_note` text DEFAULT NULL,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bill_activity_log`
--

CREATE TABLE `bill_activity_log` (
  `bill_activity_log_id` int(10) UNSIGNED NOT NULL,
  `billing_account_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `activity_type` varchar(50) NOT NULL,
  `field_name` varchar(100) DEFAULT NULL,
  `old_value` text DEFAULT NULL,
  `new_value` text DEFAULT NULL,
  `note` text DEFAULT NULL,
  `activity_date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bill_amount_schedule`
--

CREATE TABLE `bill_amount_schedule` (
  `bill_amount_schedule_id` int(10) UNSIGNED NOT NULL,
  `billing_account_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `effective_due_date` date NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `adjustment_type` varchar(20) NOT NULL DEFAULT 'single',
  `note` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bill_due_schedule`
--

CREATE TABLE `bill_due_schedule` (
  `bill_due_schedule_id` int(10) UNSIGNED NOT NULL,
  `billing_account_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `due_date` date NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `note` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bill_notes`
--

CREATE TABLE `bill_notes` (
  `bill_note_id` int(10) UNSIGNED NOT NULL,
  `billing_account_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `note_body` text NOT NULL,
  `note_date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bill_payments`
--

CREATE TABLE `bill_payments` (
  `bill_payment_id` int(10) UNSIGNED NOT NULL,
  `billing_account_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `due_date` date NOT NULL,
  `amount_due` decimal(10,2) NOT NULL,
  `amount_paid` decimal(10,2) DEFAULT NULL,
  `date_paid` date DEFAULT NULL,
  `funding_account_id` int(10) UNSIGNED DEFAULT NULL,
  `transfer_from_funding_account_id` int(10) UNSIGNED DEFAULT NULL,
  `status` enum('pending','paid','voided') NOT NULL DEFAULT 'pending',
  `voided_at` datetime DEFAULT NULL,
  `voided_reason` varchar(255) DEFAULT NULL,
  `voided_by_user_id` int(11) DEFAULT NULL,
  `confirmation_note` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `funding_accounts`
--

CREATE TABLE `funding_accounts` (
  `funding_account_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `account_name` varchar(100) NOT NULL,
  `login_url` varchar(2048) DEFAULT NULL,
  `account_nickname` varchar(100) DEFAULT NULL,
  `account_type` enum('checking','credit_card','paypal','savings','other') DEFAULT 'other',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `closed_at` datetime DEFAULT NULL,
  `closure_note` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `funding_account_reserve_transactions`
--

CREATE TABLE `funding_account_reserve_transactions` (
  `funding_account_reserve_transaction_id` int(10) UNSIGNED NOT NULL,
  `funding_account_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `billing_account_id` int(10) UNSIGNED DEFAULT NULL,
  `transaction_type` enum('contribution','deduction','adjustment') NOT NULL DEFAULT 'contribution',
  `amount` decimal(10,2) NOT NULL,
  `transaction_date` datetime NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `joined` timestamp NOT NULL DEFAULT current_timestamp(),
  `username` varchar(32) NOT NULL,
  `role` varchar(2) NOT NULL DEFAULT '0',
  `password` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `email` varchar(1024) NOT NULL,
  `token` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `verified` tinyint(1) NOT NULL,
  `password_recover` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `billing_accounts`
--
ALTER TABLE `billing_accounts`
  ADD PRIMARY KEY (`billing_account_id`),
  ADD KEY `idx_billing_accounts_user_due` (`user_id`,`next_due_date`),
  ADD KEY `idx_billing_accounts_user_active` (`user_id`,`is_active`),
  ADD KEY `fk_billing_default_funding` (`default_funding_account_id`),
  ADD KEY `fk_billing_transfer_funding` (`transfer_from_funding_account_id`);

--
-- Indexes for table `bill_activity_log`
--
ALTER TABLE `bill_activity_log`
  ADD PRIMARY KEY (`bill_activity_log_id`),
  ADD KEY `idx_bill_activity_bill_date` (`billing_account_id`,`activity_date`),
  ADD KEY `idx_bill_activity_user_date` (`user_id`,`activity_date`);

--
-- Indexes for table `bill_amount_schedule`
--
ALTER TABLE `bill_amount_schedule`
  ADD PRIMARY KEY (`bill_amount_schedule_id`),
  ADD UNIQUE KEY `unique_bill_amount_rule` (`billing_account_id`,`effective_due_date`,`adjustment_type`),
  ADD KEY `idx_bill_schedule_bill_date` (`billing_account_id`,`effective_due_date`),
  ADD KEY `idx_bill_schedule_user_date` (`user_id`,`effective_due_date`);

--
-- Indexes for table `bill_due_schedule`
--
ALTER TABLE `bill_due_schedule`
  ADD PRIMARY KEY (`bill_due_schedule_id`),
  ADD UNIQUE KEY `uniq_bill_due_date` (`billing_account_id`,`due_date`),
  ADD KEY `idx_bill_due_schedule_bill_date` (`billing_account_id`,`due_date`),
  ADD KEY `idx_bill_due_schedule_user_date` (`user_id`,`due_date`);

--
-- Indexes for table `bill_notes`
--
ALTER TABLE `bill_notes`
  ADD PRIMARY KEY (`bill_note_id`),
  ADD KEY `idx_bill_notes_account_date` (`billing_account_id`,`note_date`);

--
-- Indexes for table `bill_payments`
--
ALTER TABLE `bill_payments`
  ADD PRIMARY KEY (`bill_payment_id`),
  ADD KEY `idx_bill_payments_account_due` (`billing_account_id`,`due_date`),
  ADD KEY `idx_bill_payments_user_due` (`user_id`,`due_date`),
  ADD KEY `fk_bill_payments_funding_account` (`funding_account_id`),
  ADD KEY `fk_bill_payments_transfer_funding` (`transfer_from_funding_account_id`),
  ADD KEY `idx_bill_payments_status_voided` (`billing_account_id`,`user_id`,`status`,`voided_at`);

--
-- Indexes for table `funding_accounts`
--
ALTER TABLE `funding_accounts`
  ADD PRIMARY KEY (`funding_account_id`),
  ADD UNIQUE KEY `uq_user_account_name` (`user_id`,`account_name`),
  ADD KEY `idx_funding_accounts_user_id` (`user_id`);

--
-- Indexes for table `funding_account_reserve_transactions`
--
ALTER TABLE `funding_account_reserve_transactions`
  ADD PRIMARY KEY (`funding_account_reserve_transaction_id`),
  ADD KEY `idx_fart_account_date` (`funding_account_id`,`transaction_date`),
  ADD KEY `idx_fart_user_date` (`user_id`,`transaction_date`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `billing_accounts`
--
ALTER TABLE `billing_accounts`
  MODIFY `billing_account_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bill_activity_log`
--
ALTER TABLE `bill_activity_log`
  MODIFY `bill_activity_log_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bill_amount_schedule`
--
ALTER TABLE `bill_amount_schedule`
  MODIFY `bill_amount_schedule_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bill_due_schedule`
--
ALTER TABLE `bill_due_schedule`
  MODIFY `bill_due_schedule_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bill_notes`
--
ALTER TABLE `bill_notes`
  MODIFY `bill_note_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bill_payments`
--
ALTER TABLE `bill_payments`
  MODIFY `bill_payment_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `funding_accounts`
--
ALTER TABLE `funding_accounts`
  MODIFY `funding_account_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `funding_account_reserve_transactions`
--
ALTER TABLE `funding_account_reserve_transactions`
  MODIFY `funding_account_reserve_transaction_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
