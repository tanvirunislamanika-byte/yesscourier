-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Mar 11, 2026 at 12:01 PM
-- Server version: 10.11.16-MariaDB-log
-- PHP Version: 8.4.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `mcwtop12_wecouriersaas`
--

-- --------------------------------------------------------

--
-- Table structure for table `accounts`
--

CREATE TABLE `accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` int(11) DEFAULT NULL COMMENT '1=Admin, 2=User',
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `gateway` tinyint(4) DEFAULT NULL,
  `balance` decimal(16,2) NOT NULL DEFAULT 0.00,
  `account_holder_name` varchar(191) DEFAULT NULL,
  `account_no` varchar(191) DEFAULT NULL,
  `bank` tinyint(4) DEFAULT NULL,
  `branch_name` varchar(191) DEFAULT NULL,
  `opening_balance` decimal(16,2) DEFAULT NULL,
  `mobile` varchar(191) DEFAULT NULL,
  `account_type` tinyint(4) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `account_heads`
--

CREATE TABLE `account_heads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `type` int(11) DEFAULT NULL COMMENT '1=Income, 2=Expense',
  `name` varchar(191) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `account_heads`
--

INSERT INTO `account_heads` (`id`, `type`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Payment received from Merchant', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(2, 1, 'Cash received from delivery man', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(3, 1, 'Others', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(4, 2, 'Payment paid to merchant', 0, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(5, 2, 'Commission paid to delivery man', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(6, 2, 'Others', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(7, 1, 'Payment receive from hub', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `activity_log`
--

CREATE TABLE `activity_log` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `log_name` varchar(191) DEFAULT NULL,
  `description` text NOT NULL,
  `subject_type` varchar(191) DEFAULT NULL,
  `event` varchar(191) DEFAULT NULL,
  `subject_id` bigint(20) UNSIGNED DEFAULT NULL,
  `causer_type` varchar(191) DEFAULT NULL,
  `causer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`properties`)),
  `batch_uuid` char(36) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_log`
--

INSERT INTO `activity_log` (`id`, `log_name`, `description`, `subject_type`, `event`, `subject_id`, `causer_type`, `causer_id`, `properties`, `batch_uuid`, `created_at`, `updated_at`) VALUES
(1, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 1, NULL, NULL, '{\"attributes\":{\"original\":\"uploads\\/users\\/user8.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 2, NULL, NULL, '{\"attributes\":{\"original\":\"uploads\\/users\\/user9.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 'General Settings', 'created', 'App\\Models\\Backend\\GeneralSettings', 'created', 1, NULL, NULL, '{\"attributes\":{\"phone\":\"+8801805464340\",\"name\":\"We Courier\",\"tracking_id\":null,\"details\":null,\"prefix\":null}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 'General Settings', 'created', 'App\\Models\\Backend\\GeneralSettings', 'created', 2, NULL, NULL, '{\"attributes\":{\"phone\":\"+8801805464340\",\"name\":\"Company\",\"tracking_id\":null,\"details\":null,\"prefix\":null}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 3, NULL, NULL, '{\"attributes\":{\"original\":\"uploads\\/users\\/user.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 4, NULL, NULL, '{\"attributes\":{\"original\":\"uploads\\/users\\/user2.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(7, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 5, NULL, NULL, '{\"attributes\":{\"original\":\"uploads\\/users\\/user3.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(8, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 6, NULL, NULL, '{\"attributes\":{\"original\":\"uploads\\/users\\/user4.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(9, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 7, NULL, NULL, '{\"attributes\":{\"original\":\"uploads\\/users\\/user5.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(10, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 8, NULL, NULL, '{\"attributes\":{\"original\":\"uploads\\/users\\/user6.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(11, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 9, NULL, NULL, '{\"attributes\":{\"original\":\"uploads\\/users\\/user7.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(12, 'Hub', 'created', 'App\\Models\\Backend\\Hub', 'created', 1, NULL, NULL, '{\"attributes\":{\"name\":\"Mirpur-10\",\"phone\":\"01000000001\",\"address\":\"Dhaka, Bangladesh\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(13, 'Hub', 'created', 'App\\Models\\Backend\\Hub', 'created', 2, NULL, NULL, '{\"attributes\":{\"name\":\"Uttara\",\"phone\":\"01000000002\",\"address\":\"Dhaka, Bangladesh\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(14, 'Hub', 'created', 'App\\Models\\Backend\\Hub', 'created', 3, NULL, NULL, '{\"attributes\":{\"name\":\"Dhanmundi\",\"phone\":\"01000000003\",\"address\":\"Dhaka, Bangladesh\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(15, 'Hub', 'created', 'App\\Models\\Backend\\Hub', 'created', 4, NULL, NULL, '{\"attributes\":{\"name\":\"Old Dhaka\",\"phone\":\"01000000004\",\"address\":\"Dhaka, Bangladesh\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(16, 'Hub', 'created', 'App\\Models\\Backend\\Hub', 'created', 5, NULL, NULL, '{\"attributes\":{\"name\":\"Jatrabari\",\"phone\":\"01000000005\",\"address\":\"Dhaka, Bangladesh\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(17, 'Hub', 'created', 'App\\Models\\Backend\\Hub', 'created', 6, NULL, NULL, '{\"attributes\":{\"name\":\"Badda\",\"phone\":\"01000000006\",\"address\":\"Dhaka, Bangladesh\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(18, 'Department', 'created', 'App\\Models\\Backend\\Department', 'created', 1, NULL, NULL, '{\"attributes\":{\"title\":\"General Management\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(19, 'Department', 'created', 'App\\Models\\Backend\\Department', 'created', 2, NULL, NULL, '{\"attributes\":{\"title\":\"Marketing\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(20, 'Department', 'created', 'App\\Models\\Backend\\Department', 'created', 3, NULL, NULL, '{\"attributes\":{\"title\":\"Operations\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(21, 'Department', 'created', 'App\\Models\\Backend\\Department', 'created', 4, NULL, NULL, '{\"attributes\":{\"title\":\"Finance\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(22, 'Department', 'created', 'App\\Models\\Backend\\Department', 'created', 5, NULL, NULL, '{\"attributes\":{\"title\":\"Sales\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(23, 'Department', 'created', 'App\\Models\\Backend\\Department', 'created', 6, NULL, NULL, '{\"attributes\":{\"title\":\"Human Resource\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(24, 'Department', 'created', 'App\\Models\\Backend\\Department', 'created', 7, NULL, NULL, '{\"attributes\":{\"title\":\"Purchase\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(25, 'Designation', 'created', 'App\\Models\\Backend\\Designation', 'created', 1, NULL, NULL, '{\"attributes\":{\"title\":\"Chief Executive Officer (CEO)\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(26, 'Designation', 'created', 'App\\Models\\Backend\\Designation', 'created', 2, NULL, NULL, '{\"attributes\":{\"title\":\"Chief Operating Officer (COO)\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(27, 'Designation', 'created', 'App\\Models\\Backend\\Designation', 'created', 3, NULL, NULL, '{\"attributes\":{\"title\":\"Chief Financial Officer (CFO)\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(28, 'Designation', 'created', 'App\\Models\\Backend\\Designation', 'created', 4, NULL, NULL, '{\"attributes\":{\"title\":\"Chief Technology Officer (CTO)\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(29, 'Designation', 'created', 'App\\Models\\Backend\\Designation', 'created', 5, NULL, NULL, '{\"attributes\":{\"title\":\"Chief Legal Officer (CLO)\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(30, 'Designation', 'created', 'App\\Models\\Backend\\Designation', 'created', 6, NULL, NULL, '{\"attributes\":{\"title\":\"Chief Marketing Officer (CMO)\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(31, 'Role', 'created', 'App\\Models\\Backend\\Role', 'created', 1, NULL, NULL, '{\"attributes\":{\"name\":\"Super Admin\",\"permissions\":[\"dashboard_read\",\"general_settings_read\",\"general_settings_update\",\"database_backup_read\",\"role_read\",\"role_create\",\"role_update\",\"role_delete\",\"designation_read\",\"designation_create\",\"designation_update\",\"designation_delete\",\"department_read\",\"department_create\",\"department_update\",\"department_delete\",\"user_read\",\"user_create\",\"user_update\",\"user_delete\",\"permission_update\",\"company_read\",\"company_create\",\"company_update\",\"company_delete\",\"company_subscribe\",\"plans_read\",\"plans_create\",\"plans_update\",\"plans_delete\",\"support_read\",\"support_create\",\"support_update\",\"support_delete\",\"support_reply\",\"support_status_update\",\"sms_settings_read\",\"sms_settings_update\",\"sms_settings_status_change\",\"currency_read\",\"currency_create\",\"currency_update\",\"currency_delete\",\"subscribe_read\",\"payout_setup_settings_read\",\"payout_setup_settings_update\",\"social_link_read\",\"social_link_create\",\"social_link_update\",\"social_link_delete\",\"why_courier_read\",\"why_courier_create\",\"why_courier_update\",\"why_courier_delete\",\"faq_read\",\"faq_create\",\"faq_update\",\"faq_delete\",\"partner_read\",\"partner_create\",\"partner_update\",\"partner_delete\",\"blogs_read\",\"blogs_create\",\"blogs_update\",\"blogs_delete\",\"pages_read\",\"pages_update\",\"section_read\",\"section_update\"]}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(32, 'Role', 'created', 'App\\Models\\Backend\\Role', 'created', 2, NULL, NULL, '{\"attributes\":{\"name\":\"Admin\",\"permissions\":[\"dashboard_read\",\"calendar_read\",\"total_parcel\",\"total_user\",\"total_merchant\",\"total_delivery_man\",\"total_hubs\",\"total_accounts\",\"total_parcels_pending\",\"total_pickup_assigned\",\"total_received_warehouse\",\"total_deliveryman_assigned\",\"total_partial_deliverd\",\"total_parcels_deliverd\",\"recent_accounts\",\"recent_salary\",\"recent_hub\",\"all_statements\",\"income_expense_charts\",\"merchant_revenue_charts\",\"deliveryman_revenue_charts\",\"courier_revenue_charts\",\"recent_parcels\",\"bank_transaction\",\"log_read\",\"hub_read\",\"hub_create\",\"hub_update\",\"hub_delete\",\"hub_incharge_read\",\"hub_incharge_create\",\"hub_incharge_update\",\"hub_incharge_delete\",\"hub_incharge_assigned\",\"account_read\",\"account_create\",\"account_update\",\"account_delete\",\"income_read\",\"income_create\",\"income_update\",\"income_delete\",\"expense_read\",\"expense_create\",\"expense_update\",\"expense_delete\",\"todo_read\",\"todo_create\",\"todo_update\",\"todo_delete\",\"fund_transfer_read\",\"fund_transfer_create\",\"fund_transfer_update\",\"fund_transfer_delete\",\"role_read\",\"role_create\",\"role_update\",\"role_delete\",\"designation_read\",\"designation_create\",\"designation_update\",\"designation_delete\",\"department_read\",\"department_create\",\"department_update\",\"department_delete\",\"user_read\",\"user_create\",\"user_update\",\"user_delete\",\"permission_update\",\"merchant_read\",\"merchant_create\",\"merchant_update\",\"merchant_delete\",\"merchant_view\",\"merchant_delivery_charge_read\",\"merchant_delivery_charge_create\",\"merchant_delivery_charge_update\",\"merchant_delivery_charge_delete\",\"merchant_shop_read\",\"merchant_shop_create\",\"merchant_shop_update\",\"merchant_shop_delete\",\"merchant_payment_read\",\"merchant_payment_create\",\"merchant_payment_update\",\"merchant_payment_delete\",\"payment_read\",\"payment_create\",\"payment_update\",\"payment_delete\",\"payment_reject\",\"payment_process\",\"hub_payment_read\",\"hub_payment_create\",\"hub_payment_update\",\"hub_payment_delete\",\"hub_payment_reject\",\"hub_payment_process\",\"hub_payment_request_read\",\"hub_payment_request_create\",\"hub_payment_request_update\",\"hub_payment_request_delete\",\"parcel_read\",\"parcel_create\",\"parcel_update\",\"parcel_delete\",\"parcel_status_update\",\"delivery_man_read\",\"delivery_man_create\",\"delivery_man_update\",\"delivery_man_delete\",\"delivery_category_read\",\"delivery_category_create\",\"delivery_category_update\",\"delivery_category_delete\",\"delivery_charge_read\",\"delivery_charge_create\",\"delivery_charge_update\",\"delivery_charge_delete\",\"delivery_type_read\",\"delivery_type_status_change\",\"liquid_fragile_read\",\"liquid_fragile_update\",\"liquid_status_change\",\"packaging_read\",\"packaging_create\",\"packaging_update\",\"packaging_delete\",\"category_read\",\"category_create\",\"category_update\",\"category_delete\",\"account_heads_read\",\"salary_read\",\"salary_create\",\"salary_update\",\"salary_delete\",\"support_read\",\"support_create\",\"support_update\",\"support_delete\",\"support_reply\",\"support_status_update\",\"sms_settings_read\",\"sms_settings_create\",\"sms_settings_update\",\"sms_settings_delete\",\"sms_send_settings_read\",\"sms_send_settings_create\",\"sms_send_settings_update\",\"sms_send_settings_delete\",\"general_settings_read\",\"general_settings_update\",\"notification_settings_read\",\"notification_settings_update\",\"push_notification_read\",\"push_notification_create\",\"push_notification_update\",\"push_notification_delete\",\"asset_category_read\",\"asset_category_create\",\"asset_category_update\",\"asset_category_delete\",\"news_offer_read\",\"news_offer_create\",\"news_offer_update\",\"news_offer_delete\",\"parcel_status_reports\",\"parcel_wise_profit\",\"parcel_total_summery\",\"salary_reports\",\"merchant_hub_deliveryman\",\"salary_generate_read\",\"salary_generate_create\",\"salary_generate_update\",\"salary_generate_delete\",\"assets_read\",\"assets_create\",\"assets_update\",\"assets_delete\",\"fraud_read\",\"fraud_create\",\"fraud_update\",\"fraud_delete\",\"subscribe_read\",\"pickup_request_regular\",\"pickup_request_express\",\"invoice_read\",\"invoice_status_update\",\"social_login_settings_read\",\"social_login_settings_update\",\"payout_setup_settings_read\",\"payout_setup_settings_update\",\"online_payment_read\",\"payout_read\",\"payout_create\",\"hub_view\",\"paid_invoice_read\",\"invoice_generate_menually\",\"social_link_read\",\"social_link_create\",\"social_link_update\",\"social_link_delete\",\"service_read\",\"service_create\",\"service_update\",\"service_delete\",\"why_courier_read\",\"why_courier_create\",\"why_courier_update\",\"why_courier_delete\",\"faq_read\",\"faq_create\",\"faq_update\",\"faq_delete\",\"partner_read\",\"partner_create\",\"partner_update\",\"partner_delete\",\"blogs_read\",\"blogs_create\",\"blogs_update\",\"blogs_delete\",\"pages_read\",\"pages_update\",\"section_read\",\"section_update\",\"subscription_read\",\"wallet_request_read\",\"wallet_request_create\",\"wallet_request_delete\",\"wallet_request_approve\",\"wallet_request_reject\"]}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(33, 'Role', 'created', 'App\\Models\\Backend\\Role', 'created', 3, NULL, NULL, '{\"attributes\":{\"name\":\"User\",\"permissions\":[\"dashboard_read\",\"calendar_read\",\"total_parcel\",\"total_user\",\"total_merchant\",\"total_delivery_man\",\"total_hubs\",\"total_accounts\",\"total_parcels_pending\",\"total_pickup_assigned\",\"total_received_warehouse\",\"total_deliveryman_assigned\",\"total_partial_deliverd\",\"total_parcels_deliverd\",\"recent_accounts\",\"recent_salary\",\"recent_hub\",\"all_statements\",\"income_expense_charts\",\"merchant_revenue_charts\",\"deliveryman_revenue_charts\",\"courier_revenue_charts\",\"recent_parcels\",\"bank_transaction\",\"log_read\",\"hub_read\",\"hub_incharge_read\",\"account_read\",\"income_read\",\"expense_read\",\"todo_read\",\"sms_settings_read\",\"sms_send_settings_read\",\"general_settings_read\",\"notification_settings_read\",\"push_notification_read\",\"push_notification_create\",\"push_notification_update\",\"push_notification_delete\",\"account_heads_read\",\"salary_read\",\"support_read\",\"fund_transfer_read\",\"role_read\",\"designation_read\",\"department_read\",\"user_read\",\"merchant_read\",\"merchant_delivery_charge_read\",\"merchant_shop_read\",\"merchant_payment_read\",\"payment_read\",\"hub_payment_request_read\",\"hub_payment_read\",\"parcel_read\",\"delivery_man_read\",\"delivery_category_read\",\"delivery_charge_read\",\"delivery_type_read\",\"liquid_fragile_read\",\"packaging_read\",\"category_read\",\"asset_category_read\",\"news_offer_read\",\"sms_settings_status_change\",\"sms_send_settings_status_change\",\"bank_transaction_read\",\"parcel_status_reports\",\"parcel_wise_profit\",\"parcel_total_summery\",\"salary_reports\",\"merchant_hub_deliveryman\",\"salary_generate_read\",\"assets_read\",\"fraud_read\",\"subscribe_read\",\"pickup_request_regular\",\"pickup_request_express\",\"cash_received_from_delivery_man_read\",\"cash_received_from_delivery_man_create\",\"cash_received_from_delivery_man_update\",\"cash_received_from_delivery_man_delete\",\"invoice_read\",\"invoice_status_update\",\"social_login_settings_read\",\"social_login_settings_update\",\"payout_setup_settings_read\",\"online_payment_read\",\"payout_read\",\"hub_view\",\"paid_invoice_read\",\"invoice_generate_menually\"]}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(34, 'User', 'created', 'App\\Models\\User', 'created', 1, NULL, NULL, '{\"attributes\":{\"name\":\"Admin\",\"email\":\"superadmin@admin.com\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(35, 'User', 'created', 'App\\Models\\User', 'created', 2, NULL, NULL, '{\"attributes\":{\"name\":\"Company\",\"email\":\"company@wemaxdevs.com\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(36, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 10, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/services\\/truck.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(37, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 11, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/services\\/pick-drop.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(38, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 12, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/services\\/packageing.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(39, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 13, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/services\\/warehouse.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(40, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 14, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/whycourier\\/timly-delivery.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(41, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 15, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/whycourier\\/limitless-pickup.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(42, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 16, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/whycourier\\/cash-on-delivery.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(43, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 17, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/whycourier\\/payment.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(44, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 18, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/whycourier\\/handling.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(45, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 19, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/whycourier\\/live-tracking.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(46, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 20, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/1.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(47, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 21, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/atom.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(48, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 22, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/digg.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(49, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 23, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/2.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(50, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 24, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/huawei.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(51, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 25, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/ups.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(52, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 26, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/1.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(53, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 27, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/atom.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(54, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 28, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/digg.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(55, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 29, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/2.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(56, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 30, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/huawei.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(57, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 31, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/ups.png\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(58, 'User', 'created', 'App\\Models\\User', 'created', 3, NULL, NULL, '{\"attributes\":{\"name\":\"Branch\",\"email\":\"branch@wemaxdevs.com\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(59, 'User', 'created', 'App\\Models\\User', 'created', 4, NULL, NULL, '{\"attributes\":{\"name\":\"Delivery Man\",\"email\":\"deliveryman@wemaxit.com\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(60, 'DeliveryMan', 'created', 'App\\Models\\Backend\\DeliveryMan', 'created', 1, NULL, NULL, '{\"attributes\":{\"user.name\":\"Delivery Man\",\"current_balance\":\"0.00\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(61, 'InCharges', 'created', 'App\\Models\\Backend\\HubInCharge', 'created', 1, NULL, NULL, '{\"attributes\":{\"user.name\":\"Company\"}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(62, 'Deliverycategory', 'created', 'App\\Models\\Backend\\Deliverycategory', 'created', 1, NULL, NULL, '{\"attributes\":{\"title\":\"KG\",\"description\":null}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(63, 'Deliverycategory', 'created', 'App\\Models\\Backend\\Deliverycategory', 'created', 2, NULL, NULL, '{\"attributes\":{\"title\":\"Mobile\",\"description\":null}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(64, 'Deliverycategory', 'created', 'App\\Models\\Backend\\Deliverycategory', 'created', 3, NULL, NULL, '{\"attributes\":{\"title\":\"Laptop\",\"description\":null}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(65, 'Deliverycategory', 'created', 'App\\Models\\Backend\\Deliverycategory', 'created', 4, NULL, NULL, '{\"attributes\":{\"title\":\"Tabs\",\"description\":null}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(66, 'Deliverycategory', 'created', 'App\\Models\\Backend\\Deliverycategory', 'created', 5, NULL, NULL, '{\"attributes\":{\"title\":\"Gaming Kybord\",\"description\":null}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(67, 'Deliverycategory', 'created', 'App\\Models\\Backend\\Deliverycategory', 'created', 6, NULL, NULL, '{\"attributes\":{\"title\":\"Cosmetices\",\"description\":null}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(68, 'DeliveryCharge', 'created', 'App\\Models\\Backend\\DeliveryCharge', 'created', 1, NULL, NULL, '{\"attributes\":{\"category.name\":null,\"weight\":1,\"same_day\":\"50.00\",\"next_day\":\"60.00\",\"sub_city\":\"70.00\",\"outside_city\":\"80.00\",\"position\":1}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(69, 'DeliveryCharge', 'created', 'App\\Models\\Backend\\DeliveryCharge', 'created', 2, NULL, NULL, '{\"attributes\":{\"category.name\":null,\"weight\":2,\"same_day\":\"90.00\",\"next_day\":\"100.00\",\"sub_city\":\"110.00\",\"outside_city\":\"120.00\",\"position\":2}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(70, 'DeliveryCharge', 'created', 'App\\Models\\Backend\\DeliveryCharge', 'created', 3, NULL, NULL, '{\"attributes\":{\"category.name\":null,\"weight\":3,\"same_day\":\"130.00\",\"next_day\":\"140.00\",\"sub_city\":\"150.00\",\"outside_city\":\"160.00\",\"position\":3}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(71, 'DeliveryCharge', 'created', 'App\\Models\\Backend\\DeliveryCharge', 'created', 4, NULL, NULL, '{\"attributes\":{\"category.name\":null,\"weight\":4,\"same_day\":\"170.00\",\"next_day\":\"180.00\",\"sub_city\":\"190.00\",\"outside_city\":\"200.00\",\"position\":4}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(72, 'DeliveryCharge', 'created', 'App\\Models\\Backend\\DeliveryCharge', 'created', 5, NULL, NULL, '{\"attributes\":{\"category.name\":null,\"weight\":5,\"same_day\":\"210.00\",\"next_day\":\"220.00\",\"sub_city\":\"230.00\",\"outside_city\":\"240.00\",\"position\":5}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(73, 'DeliveryCharge', 'created', 'App\\Models\\Backend\\DeliveryCharge', 'created', 6, NULL, NULL, '{\"attributes\":{\"category.name\":null,\"weight\":6,\"same_day\":\"250.00\",\"next_day\":\"260.00\",\"sub_city\":\"270.00\",\"outside_city\":\"280.00\",\"position\":6}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(74, 'DeliveryCharge', 'created', 'App\\Models\\Backend\\DeliveryCharge', 'created', 7, NULL, NULL, '{\"attributes\":{\"category.name\":null,\"weight\":7,\"same_day\":\"290.00\",\"next_day\":\"300.00\",\"sub_city\":\"310.00\",\"outside_city\":\"320.00\",\"position\":7}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(75, 'DeliveryCharge', 'created', 'App\\Models\\Backend\\DeliveryCharge', 'created', 8, NULL, NULL, '{\"attributes\":{\"category.name\":null,\"weight\":8,\"same_day\":\"340.00\",\"next_day\":\"350.00\",\"sub_city\":\"360.00\",\"outside_city\":\"370.00\",\"position\":8}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(76, 'DeliveryCharge', 'created', 'App\\Models\\Backend\\DeliveryCharge', 'created', 9, NULL, NULL, '{\"attributes\":{\"category.name\":null,\"weight\":9,\"same_day\":\"380.00\",\"next_day\":\"390.00\",\"sub_city\":\"400.00\",\"outside_city\":\"410.00\",\"position\":9}}', NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(77, 'DeliveryCharge', 'created', 'App\\Models\\Backend\\DeliveryCharge', 'created', 10, NULL, NULL, '{\"attributes\":{\"category.name\":null,\"weight\":10,\"same_day\":\"420.00\",\"next_day\":\"430.00\",\"sub_city\":\"440.00\",\"outside_city\":\"450.00\",\"position\":10}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(78, 'User', 'created', 'App\\Models\\User', 'created', 5, NULL, NULL, '{\"attributes\":{\"name\":\"Merchant\",\"email\":\"merchant@wemaxdevs.com\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(79, 'Merchant', 'created', 'App\\Models\\Backend\\Merchant', 'created', 1, NULL, NULL, '{\"attributes\":{\"user.name\":\"Merchant\",\"business_name\":\"WemaxDevs\",\"current_balance\":\"0.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(80, 'MerchantDeliveryCharge', 'created', 'App\\Models\\Backend\\MerchantDeliveryCharge', 'created', 1, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"deliveryCharge.category.title\":\"KG\",\"weight\":1,\"same_day\":\"50.00\",\"next_day\":\"60.00\",\"sub_city\":\"70.00\",\"outside_city\":\"80.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(81, 'MerchantDeliveryCharge', 'created', 'App\\Models\\Backend\\MerchantDeliveryCharge', 'created', 2, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"deliveryCharge.category.title\":\"KG\",\"weight\":2,\"same_day\":\"90.00\",\"next_day\":\"100.00\",\"sub_city\":\"110.00\",\"outside_city\":\"120.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(82, 'MerchantDeliveryCharge', 'created', 'App\\Models\\Backend\\MerchantDeliveryCharge', 'created', 3, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"deliveryCharge.category.title\":\"KG\",\"weight\":3,\"same_day\":\"130.00\",\"next_day\":\"140.00\",\"sub_city\":\"150.00\",\"outside_city\":\"160.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(83, 'MerchantDeliveryCharge', 'created', 'App\\Models\\Backend\\MerchantDeliveryCharge', 'created', 4, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"deliveryCharge.category.title\":\"KG\",\"weight\":4,\"same_day\":\"170.00\",\"next_day\":\"180.00\",\"sub_city\":\"190.00\",\"outside_city\":\"200.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(84, 'MerchantDeliveryCharge', 'created', 'App\\Models\\Backend\\MerchantDeliveryCharge', 'created', 5, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"deliveryCharge.category.title\":\"KG\",\"weight\":5,\"same_day\":\"210.00\",\"next_day\":\"220.00\",\"sub_city\":\"230.00\",\"outside_city\":\"240.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(85, 'MerchantDeliveryCharge', 'created', 'App\\Models\\Backend\\MerchantDeliveryCharge', 'created', 6, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"deliveryCharge.category.title\":\"KG\",\"weight\":6,\"same_day\":\"250.00\",\"next_day\":\"260.00\",\"sub_city\":\"270.00\",\"outside_city\":\"280.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(86, 'MerchantDeliveryCharge', 'created', 'App\\Models\\Backend\\MerchantDeliveryCharge', 'created', 7, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"deliveryCharge.category.title\":\"KG\",\"weight\":7,\"same_day\":\"290.00\",\"next_day\":\"300.00\",\"sub_city\":\"310.00\",\"outside_city\":\"320.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(87, 'MerchantDeliveryCharge', 'created', 'App\\Models\\Backend\\MerchantDeliveryCharge', 'created', 8, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"deliveryCharge.category.title\":\"KG\",\"weight\":8,\"same_day\":\"340.00\",\"next_day\":\"350.00\",\"sub_city\":\"360.00\",\"outside_city\":\"370.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(88, 'MerchantDeliveryCharge', 'created', 'App\\Models\\Backend\\MerchantDeliveryCharge', 'created', 9, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"deliveryCharge.category.title\":\"KG\",\"weight\":9,\"same_day\":\"380.00\",\"next_day\":\"390.00\",\"sub_city\":\"400.00\",\"outside_city\":\"410.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(89, 'MerchantDeliveryCharge', 'created', 'App\\Models\\Backend\\MerchantDeliveryCharge', 'created', 10, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"deliveryCharge.category.title\":\"KG\",\"weight\":10,\"same_day\":\"420.00\",\"next_day\":\"430.00\",\"sub_city\":\"440.00\",\"outside_city\":\"450.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(90, 'MerchantShops', 'created', 'App\\Models\\MerchantShops', 'created', 1, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"name\":\"Shop 1\",\"contact_no\":\"+88013000000\",\"address\":\"Wemaxdevs,Dhaka\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(91, 'MerchantShops', 'created', 'App\\Models\\MerchantShops', 'created', 2, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"name\":\"Shop 2\",\"contact_no\":\"+88013000000\",\"address\":\"Wemaxdevs,Dhaka\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(92, 'MerchantShops', 'created', 'App\\Models\\MerchantShops', 'created', 3, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"name\":\"Shop 3\",\"contact_no\":\"+88013000000\",\"address\":\"Wemaxdevs,Dhaka\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(93, 'MerchantShops', 'created', 'App\\Models\\MerchantShops', 'created', 4, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"name\":\"Shop 4\",\"contact_no\":\"+88013000000\",\"address\":\"Wemaxdevs,Dhaka\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(94, 'MerchantShops', 'created', 'App\\Models\\MerchantShops', 'created', 5, NULL, NULL, '{\"attributes\":{\"merchant.business_name\":\"WemaxDevs\",\"name\":\"Shop 5\",\"contact_no\":\"+88013000000\",\"address\":\"Wemaxdevs,Dhaka\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(95, 'Config', 'created', 'App\\Models\\Config', 'created', 1, NULL, NULL, '{\"attributes\":{\"key\":\"fragile_liquid_status\",\"value\":\"1\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(96, 'Config', 'created', 'App\\Models\\Config', 'created', 2, NULL, NULL, '{\"attributes\":{\"key\":\"fragile_liquid_charge\",\"value\":\"20\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(97, 'Config', 'created', 'App\\Models\\Config', 'created', 3, NULL, NULL, '{\"attributes\":{\"key\":\"same_day\",\"value\":\"1\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(98, 'Config', 'created', 'App\\Models\\Config', 'created', 4, NULL, NULL, '{\"attributes\":{\"key\":\"next_day\",\"value\":\"1\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(99, 'Config', 'created', 'App\\Models\\Config', 'created', 5, NULL, NULL, '{\"attributes\":{\"key\":\"sub_city\",\"value\":\"1\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(100, 'Config', 'created', 'App\\Models\\Config', 'created', 6, NULL, NULL, '{\"attributes\":{\"key\":\"outside_City\",\"value\":\"1\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(101, 'Packaging', 'created', 'App\\Models\\Backend\\Packaging', 'created', 1, NULL, NULL, '{\"attributes\":{\"name\":\"Poly\",\"price\":\"10.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(102, 'Packaging', 'created', 'App\\Models\\Backend\\Packaging', 'created', 2, NULL, NULL, '{\"attributes\":{\"name\":\"Bubble Poly\",\"price\":\"20.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(103, 'Packaging', 'created', 'App\\Models\\Backend\\Packaging', 'created', 3, NULL, NULL, '{\"attributes\":{\"name\":\"Box\",\"price\":\"30.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(104, 'Packaging', 'created', 'App\\Models\\Backend\\Packaging', 'created', 4, NULL, NULL, '{\"attributes\":{\"name\":\"Box Poly\",\"price\":\"40.00\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(105, 'smsSettings', 'created', 'App\\Models\\Backend\\SmsSetting', 'created', 1, NULL, NULL, '{\"attributes\":{\"key\":\"reve_api_key\",\"value\":\"api key\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(106, 'smsSettings', 'created', 'App\\Models\\Backend\\SmsSetting', 'created', 2, NULL, NULL, '{\"attributes\":{\"key\":\"reve_secret_key\",\"value\":\"secret key\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(107, 'smsSettings', 'created', 'App\\Models\\Backend\\SmsSetting', 'created', 3, NULL, NULL, '{\"attributes\":{\"key\":\"reve_api_url\",\"value\":\"api url\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(108, 'smsSettings', 'created', 'App\\Models\\Backend\\SmsSetting', 'created', 4, NULL, NULL, '{\"attributes\":{\"key\":\"reve_username\",\"value\":\"\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(109, 'smsSettings', 'created', 'App\\Models\\Backend\\SmsSetting', 'created', 5, NULL, NULL, '{\"attributes\":{\"key\":\"reve_user_password\",\"value\":\"\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(110, 'smsSettings', 'created', 'App\\Models\\Backend\\SmsSetting', 'created', 6, NULL, NULL, '{\"attributes\":{\"key\":\"reve_status\",\"value\":\"0\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(111, 'smsSettings', 'created', 'App\\Models\\Backend\\SmsSetting', 'created', 7, NULL, NULL, '{\"attributes\":{\"key\":\"twilio_sid\",\"value\":\"\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(112, 'smsSettings', 'created', 'App\\Models\\Backend\\SmsSetting', 'created', 8, NULL, NULL, '{\"attributes\":{\"key\":\"twilio_token\",\"value\":\"\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(113, 'smsSettings', 'created', 'App\\Models\\Backend\\SmsSetting', 'created', 9, NULL, NULL, '{\"attributes\":{\"key\":\"twilio_from\",\"value\":\"\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(114, 'smsSettings', 'created', 'App\\Models\\Backend\\SmsSetting', 'created', 10, NULL, NULL, '{\"attributes\":{\"key\":\"twilio_status\",\"value\":\"0\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(115, 'smsSettings', 'created', 'App\\Models\\Backend\\SmsSetting', 'created', 11, NULL, NULL, '{\"attributes\":{\"key\":\"nexmo_key\",\"value\":\"\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(116, 'smsSettings', 'created', 'App\\Models\\Backend\\SmsSetting', 'created', 12, NULL, NULL, '{\"attributes\":{\"key\":\"nexmo_secret_key\",\"value\":\"\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(117, 'smsSettings', 'created', 'App\\Models\\Backend\\SmsSetting', 'created', 13, NULL, NULL, '{\"attributes\":{\"key\":\"nexmo_status\",\"value\":\"0\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(118, 'SmsSendSetting', 'created', 'App\\Models\\Backend\\SmsSendSetting', 'created', 1, NULL, NULL, '{\"attributes\":{\"sms_send_status\":1}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(119, 'SmsSendSetting', 'created', 'App\\Models\\Backend\\SmsSendSetting', 'created', 2, NULL, NULL, '{\"attributes\":{\"sms_send_status\":2}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(120, 'SmsSendSetting', 'created', 'App\\Models\\Backend\\SmsSendSetting', 'created', 3, NULL, NULL, '{\"attributes\":{\"sms_send_status\":3}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(121, 'Notification Settings', 'created', 'App\\Models\\Backend\\NotificationSettings', 'created', 1, NULL, NULL, '{\"attributes\":{\"fcm_secret_key\":\"\",\"fcm_topic\":\"\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(122, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 32, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/services\\/truck.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(123, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 33, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/services\\/pick-drop.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(124, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 34, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/services\\/packageing.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(125, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 35, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/services\\/warehouse.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(126, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 36, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/whycourier\\/timly-delivery.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(127, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 37, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/whycourier\\/limitless-pickup.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(128, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 38, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/whycourier\\/cash-on-delivery.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(129, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 39, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/whycourier\\/payment.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(130, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 40, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/whycourier\\/handling.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(131, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 41, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/whycourier\\/live-tracking.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(132, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 42, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/1.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(133, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 43, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/atom.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(134, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 44, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/digg.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(135, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 45, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/2.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(136, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 46, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/huawei.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(137, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 47, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/ups.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(138, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 48, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/1.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(139, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 49, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/atom.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(140, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 50, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/digg.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(141, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 51, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/2.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(142, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 52, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/huawei.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(143, 'Upload', 'created', 'App\\Models\\Backend\\Upload', 'created', 53, NULL, NULL, '{\"attributes\":{\"original\":\"frontend\\/images\\/partner\\/ups.png\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(144, 'User', 'updated', 'App\\Models\\User', 'updated', 1, NULL, NULL, '{\"attributes\":{\"name\":\"Super Admin\",\"email\":\"momocreativeworld@gmail.com\"},\"old\":{\"name\":\"Admin\",\"email\":\"superadmin@admin.com\"}}', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `addons`
--

CREATE TABLE `addons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `unique_identifier` varchar(191) DEFAULT NULL,
  `version` varchar(191) DEFAULT NULL,
  `image` longtext DEFAULT NULL,
  `purchase_code` longtext DEFAULT NULL,
  `activated` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assetcategories`
--

CREATE TABLE `assetcategories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(191) DEFAULT NULL,
  `position` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assets`
--

CREATE TABLE `assets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `author` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `assetcategory_id` tinyint(3) UNSIGNED DEFAULT NULL,
  `hub_id` bigint(20) UNSIGNED DEFAULT NULL,
  `supplyer_name` varchar(191) DEFAULT NULL,
  `quantity` varchar(191) DEFAULT NULL,
  `warranty` varchar(191) DEFAULT NULL,
  `invoice_no` varchar(191) DEFAULT NULL,
  `amount` decimal(13,2) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bank_transactions`
--

CREATE TABLE `bank_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_type` tinyint(3) UNSIGNED DEFAULT 1 COMMENT '1=Admin,5=hub',
  `hub_id` bigint(20) UNSIGNED DEFAULT NULL,
  `expense_id` bigint(20) DEFAULT NULL,
  `fund_transfer_id` bigint(20) UNSIGNED DEFAULT NULL,
  `account_id` bigint(20) UNSIGNED NOT NULL,
  `type` tinyint(3) UNSIGNED DEFAULT NULL COMMENT 'income=1, expense=2',
  `amount` decimal(16,2) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `note` longtext DEFAULT NULL,
  `cash_received_dvry` varchar(191) DEFAULT NULL,
  `income_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(191) DEFAULT NULL,
  `image_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `position` varchar(191) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1= Active, 0= Inactive',
  `created_by` bigint(20) UNSIGNED NOT NULL,
  `views` varchar(191) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `company_id`, `title`, `image_id`, `description`, `position`, `status`, `created_by`, `views`, `created_at`, `updated_at`) VALUES
(1, 2, 'Quibusdam tempora dignissimos recusandae assumenda et ex tenetur quia et.', NULL, 'Ipsam repellendus sunt voluptas voluptas natus iusto debitis beatae sed expedita eum ipsam numquam sunt iusto consequatur dolor vitae rerum eos quis qui alias voluptatem suscipit aut eos aperiam rerum sint repellat modi cum enim doloremque dolorem quae sint minus et cumque repellendus quod ut esse praesentium autem officiis reprehenderit ab dolor magni cum id laudantium enim minima amet nisi ipsum assumenda quos dolore qui sit ipsa ut aut quia hic eligendi sit aut aut pariatur placeat dolore qui modi commodi aspernatur ut ad cumque repellendus unde inventore natus et sapiente ad quo dolor blanditiis in cum aut quasi doloremque voluptas consequatur illum quis aliquid animi rem sapiente ullam voluptatem sit praesentium doloremque provident.', '0', 1, 1, '0', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 2, 'Magnam blanditiis soluta dolor sed est fuga.', NULL, 'Iure quis qui neque necessitatibus accusantium ex et eligendi voluptas veritatis inventore suscipit non vitae sit illo eligendi qui quisquam autem excepturi odio doloribus vitae dolores a error veritatis ipsa sequi sunt illum natus recusandae et voluptatem sit pariatur corporis praesentium itaque iusto quaerat eum dolores sit aspernatur impedit id ducimus dolor illum non non rerum magni facere rerum natus facilis tenetur natus qui tempore iure omnis earum omnis et rerum est atque a omnis ex pariatur dolorum ut ea quidem ut sint natus autem ipsa esse est velit animi sed quaerat eum provident et quidem magni ipsa tempore voluptatum iste cupiditate aut autem ducimus est doloribus earum ipsum voluptas iste iure dolore quia sed qui et dolor eius rerum dolorem expedita.', '1', 1, 1, '0', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 2, 'Corrupti ratione praesentium vel cupiditate aut alias voluptatem qui ullam eius eaque.', NULL, 'Qui est architecto sit consequatur magnam eum sit deserunt ipsam enim ut fugit est nam non tempore unde totam sequi eius expedita voluptates omnis et cupiditate modi dolores sapiente non in consequatur nobis sapiente asperiores voluptatibus doloribus corrupti et nam ut asperiores laboriosam enim adipisci hic officia repellendus omnis et et sunt totam soluta accusamus non at repellendus tempore rerum ut cupiditate corporis a maiores officiis tenetur nihil quia delectus itaque reprehenderit tempore eum aperiam quia dolore dolorum nostrum iste eveniet ad impedit consequatur.', '2', 1, 1, '0', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 2, 'Sit error ut assumenda saepe consequuntur atque tempora.', NULL, 'Laudantium consequatur qui consequuntur asperiores deserunt laudantium nisi omnis corrupti aliquid temporibus sint quod quibusdam sed nam laborum tempora labore autem non consequatur impedit architecto id occaecati asperiores cupiditate tempora et dicta sed impedit ad aspernatur sint molestiae quidem cum ab aut quis reiciendis officiis nemo quis asperiores sed sapiente minima dolor quis magni aliquam est aut suscipit quia adipisci nam suscipit inventore nihil nihil officiis qui nihil quia temporibus sapiente eveniet libero iure culpa ipsum sapiente et amet voluptatem facere eaque labore quas rerum dolor voluptates est ipsam voluptate soluta ducimus pariatur omnis ipsum qui corporis libero ut illo rem nobis animi in facere voluptatem accusantium reprehenderit doloribus perferendis impedit eveniet ipsam ea minima et qui.', '3', 1, 1, '0', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 2, 'Voluptatibus debitis nulla sequi ipsum et dignissimos dolore nobis.', NULL, 'Aperiam nemo eveniet est vero illo praesentium similique ut eaque architecto deserunt voluptas modi in ut qui similique dolores at consequatur expedita dicta iure et atque qui illum cumque commodi perspiciatis velit eos non explicabo ea quod sed enim autem repellat labore cumque delectus culpa iusto ullam architecto non officia earum non asperiores eum laudantium repellat et vitae rerum a dolorem eum voluptas rerum quod id error repudiandae ratione sequi mollitia voluptatem numquam sunt debitis consequuntur sed ipsum minus alias et dignissimos officiis sint sunt ipsam velit quas sed ex sed voluptatum est consequatur quos exercitationem est adipisci saepe rerum omnis sunt nobis explicabo debitis ex nihil eveniet eum culpa distinctio debitis commodi similique cupiditate sint et numquam est eos aperiam totam necessitatibus.', '4', 1, 1, '0', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, 2, 'Est totam rem a dolorum a cupiditate est distinctio veritatis qui et deserunt.', NULL, 'Voluptatum consequuntur dolore sint occaecati mollitia omnis numquam consequuntur rem maxime in eum molestiae dolor et harum accusantium dolores odio quis commodi quisquam quia eum et nisi dolor voluptatem perferendis ad libero unde possimus illum consequatur ipsa facere quasi quod at aut itaque sed deserunt est iste architecto accusamus odio commodi et provident tempora nobis et non at cumque neque et quasi rerum qui aut ad omnis doloremque ex et debitis consectetur vel vitae consequuntur illo qui dolor et veritatis nihil at quos est ut mollitia ullam nam.', '5', 1, 1, '0', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(7, 2, 'Et est vel ipsa inventore nisi doloremque aliquam.', NULL, 'Quis non cumque in sequi est et commodi minima id repudiandae cum sed nobis in amet eos repudiandae sint veritatis sint laboriosam reprehenderit unde temporibus occaecati quos nemo optio blanditiis qui ab nihil molestias voluptatum enim libero aliquid molestiae sint corporis tempora ipsa ab eum dolores sint tempore non praesentium qui libero rerum rem id laborum mollitia rem quos porro atque quibusdam exercitationem similique atque doloremque.', '6', 1, 1, '0', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(8, 2, 'Iure veritatis eligendi vel error vitae non esse aliquid inventore est maiores eum.', NULL, 'Doloremque autem impedit assumenda sit et nam in inventore quisquam ea quos tempora aut quos debitis quibusdam soluta atque alias eos dolorem maiores consequatur maiores vel rem excepturi eos eum aut impedit hic expedita et vel qui totam voluptas incidunt itaque iusto repudiandae quia explicabo ut autem sed id natus assumenda vitae aut quia quibusdam error aperiam quia vitae quia consectetur molestiae in voluptatum quos quasi qui corrupti neque aliquid id et et repellat facilis consequatur saepe hic ex consequatur ut neque et quae aut harum in et nemo est deserunt voluptas voluptatem ut assumenda iusto exercitationem non iure sapiente ut iure vel consequatur qui dolorum ad neque perferendis molestiae deserunt totam doloremque inventore aut dolores quidem quisquam nobis corporis veritatis expedita aut laudantium occaecati aut explicabo pariatur.', '7', 1, 1, '0', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(9, 2, 'Praesentium dicta ex et reiciendis vel aut adipisci enim voluptatibus beatae.', NULL, 'Alias eius quisquam ratione libero temporibus eos libero unde beatae harum dolores quo deserunt qui voluptas temporibus vitae et eius nam non hic necessitatibus nostrum itaque omnis ut voluptas eveniet voluptatem possimus quasi atque in nihil suscipit aut nesciunt praesentium quia occaecati amet magnam quas enim et ipsum repellat ut accusamus voluptatem voluptatem minus quisquam veniam aliquid rerum eos ab ut officiis asperiores impedit et magni corrupti et unde facilis veritatis culpa et nemo vitae laudantium excepturi maiores molestiae molestias asperiores sunt non voluptatum et eos nesciunt totam quasi accusamus ipsam fuga aut nulla omnis impedit nemo deserunt accusamus eaque iure minima dolorem reprehenderit inventore dolorum error blanditiis expedita molestiae pariatur corporis voluptatum deleniti asperiores unde pariatur deserunt facilis cum deserunt veritatis et hic ea perspiciatis aliquid.', '8', 1, 1, '0', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(10, 2, 'Minima et eos ab optio est sed quasi voluptas harum soluta odio atque.', NULL, 'Excepturi adipisci voluptatem laudantium recusandae laudantium ipsam iure vel voluptatum facilis provident totam error est minima est modi inventore aut perferendis iste ratione rerum ducimus ut sed vel iusto qui maiores doloremque magni sit neque eveniet deserunt sequi ex quidem aut nostrum sed est et tempora voluptatum aut saepe deleniti sed et esse perferendis quibusdam et quasi voluptas repellendus nihil rem ratione et quis consequuntur repudiandae reiciendis aliquid et culpa nisi sed dolores.', '9', 1, 1, '0', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(11, 1, 'Ratione est consequatur ab rerum saepe voluptatum.', NULL, 'Alias explicabo quas nihil tempora dolor eligendi autem est quos ut quas magni sint repudiandae fuga sit laborum autem aut laboriosam voluptas laborum quasi sed quod eum provident voluptate cupiditate omnis adipisci dolor corrupti et rem itaque incidunt perspiciatis iusto nulla incidunt mollitia qui sit nesciunt voluptas quod adipisci aliquam itaque quo neque in eos et exercitationem ea deserunt et nihil facere fugit ipsa vitae quo omnis ut deserunt sint ratione dolore nihil provident possimus est ea iusto qui id cumque molestias aut sunt eum sit quis sit et laboriosam qui.', '0', 1, 1, '0', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(12, 1, 'Voluptatibus sit aut tenetur nihil nam debitis quaerat.', NULL, 'Unde qui id aut voluptatum deserunt tempora esse sapiente expedita ratione accusamus fugiat voluptatem eum ex delectus culpa reiciendis pariatur architecto assumenda id omnis nesciunt deleniti et iure fuga sit voluptatibus a iure sit sed repellat ut rerum reiciendis qui fugiat qui rem assumenda voluptatum quisquam libero molestiae odit cupiditate quaerat dolor aut quisquam accusamus rerum quia velit explicabo aut aut qui omnis est excepturi corrupti nam harum autem sed qui ut eum rem sint consequatur unde.', '1', 1, 1, '0', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(13, 1, 'Ut quos magni rerum rem architecto unde quae dolor pariatur.', NULL, 'Inventore at dolores ab ducimus aut qui nam neque incidunt voluptates modi impedit cumque tempore magni mollitia ut voluptatum saepe esse labore voluptatem sint quia inventore illo accusamus pariatur eos ut ut natus quisquam sit ab et ipsa ut dolores quia quia pariatur nihil rerum labore aspernatur et eveniet ab nam aut illum praesentium atque corrupti et veniam necessitatibus autem minima et itaque sunt nostrum eius voluptate molestias aut adipisci aut voluptas harum qui natus et quis ut deserunt molestias sit soluta qui neque non illum magnam non dolores quia hic sint est harum saepe voluptas asperiores modi voluptas dolor qui est error voluptates dignissimos corrupti est quis dolor quia cumque sit et dolores sunt consequatur aut nobis dolorem occaecati quia iusto ipsum delectus ipsam consequatur accusamus quia voluptas tenetur.', '2', 1, 1, '0', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(14, 1, 'Voluptas autem aut cupiditate molestiae animi quisquam sint magnam rerum dolorem ipsa corporis.', NULL, 'Laborum ratione quidem est sed impedit qui non provident corrupti omnis veritatis voluptatum vitae voluptas est quis omnis quod et debitis consequatur commodi qui nemo occaecati accusamus ut perferendis sint magnam saepe facilis necessitatibus error et aut quia sit omnis qui quisquam dolorem harum deleniti quia qui optio nesciunt voluptates reprehenderit esse nostrum fuga non temporibus nisi adipisci et quibusdam eos rem expedita et error cumque earum nihil qui qui est perspiciatis et incidunt in distinctio eaque cum culpa quia ducimus voluptas unde sed iure assumenda numquam quod ex repellendus aut corporis suscipit laboriosam vero.', '3', 1, 1, '0', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(15, 1, 'Hic reprehenderit architecto doloremque dolores sint quae ut cupiditate assumenda exercitationem voluptas hic.', NULL, 'Et qui voluptatem numquam tempore ipsum minus quis reiciendis quia consequatur asperiores pariatur placeat nulla in delectus cupiditate aut similique non officia voluptas quia laboriosam architecto provident et quo est nulla natus voluptatem tenetur et vel consequuntur delectus excepturi quidem reprehenderit sint sint et sed autem et est nulla nostrum laboriosam facere fuga dolores ipsam expedita nostrum quia numquam delectus aspernatur aspernatur et sint sit sint nemo earum voluptatem eligendi dicta sed possimus laboriosam velit temporibus enim at minus neque iusto temporibus debitis consequatur veniam provident assumenda quia impedit molestias et quisquam fugit optio non quia vitae pariatur recusandae architecto id vel voluptates ut enim sint nulla placeat recusandae similique molestiae est autem velit voluptatem modi qui ipsam expedita architecto commodi culpa consequatur iure rerum laborum sint vitae amet omnis nam commodi nulla ducimus nesciunt similique dignissimos qui eaque aliquid.', '4', 1, 1, '0', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(16, 1, 'Soluta ipsum eos quos esse velit in totam adipisci quibusdam occaecati ad cum.', NULL, 'Amet aut sed et et velit et non cupiditate ea deserunt sint cupiditate saepe ipsum non explicabo fuga consequatur commodi molestiae sunt accusamus facilis quam optio maiores quam debitis qui qui nesciunt nostrum est in aut molestias non fugiat dolorem doloribus rerum assumenda rerum eveniet nihil accusantium quidem nihil suscipit et fugit excepturi id aut repellat qui nisi qui dolor ipsum nobis occaecati a assumenda veniam et delectus ratione aut deleniti ratione eius consectetur vel illum hic officia ratione quia similique facilis dolor earum iste distinctio incidunt nostrum dignissimos esse et labore ut ea ut mollitia et at necessitatibus ipsam veniam id eum saepe qui quo dicta explicabo nesciunt necessitatibus sint quam aliquam in eius.', '5', 1, 1, '0', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(17, 1, 'Quo aspernatur quia velit itaque doloribus et sint animi quisquam nisi.', NULL, 'Et dicta vel ipsum aperiam recusandae reiciendis sit consequuntur maiores reiciendis fugit iste quia rerum minus nam ab autem architecto vel vero id maiores aliquid nihil quia aliquam iste ut at et aliquam provident consequatur eum sed consequuntur delectus iste ea consequuntur molestiae odio maiores nemo placeat error architecto sit excepturi laudantium et dicta atque nostrum totam officia inventore distinctio quisquam autem quia odio voluptate voluptatem labore iste non est pariatur neque in aliquid blanditiis ut saepe id est earum debitis quasi et odit vero atque qui illo dolore quia aperiam deserunt praesentium ut autem.', '6', 1, 1, '0', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(18, 1, 'Debitis quaerat doloremque et esse qui sequi et.', NULL, 'Veritatis dolorem quae et culpa vero eum ullam esse optio enim ipsam accusamus quas in voluptatem nam suscipit nam nam libero dolores enim qui et recusandae voluptate rerum nobis libero laudantium eum quisquam libero dignissimos doloribus vel voluptas nulla omnis beatae officia odio enim velit tenetur necessitatibus et quibusdam labore et et quae optio autem nam accusantium ullam sequi quae sequi inventore voluptatum eum deleniti amet molestias nobis eos magni sint placeat perferendis deleniti magnam omnis rem quae totam est aut nesciunt culpa nostrum sit excepturi in est laborum minima consequatur ratione consectetur expedita nisi aliquid assumenda et sunt repellat repellendus corrupti recusandae minus dicta eum quia nostrum expedita numquam aut quis doloribus enim quaerat quo rem molestias qui voluptas quia amet reiciendis molestiae in vel nostrum aut non accusamus possimus eos officiis.', '7', 1, 1, '0', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(19, 1, 'Sed inventore esse voluptatem quam rerum non aperiam illo necessitatibus error numquam.', NULL, 'Nihil rerum in est eaque sit modi nulla a voluptas vel cumque quas pariatur voluptate omnis reiciendis delectus porro dolores nobis qui sequi ut deserunt repudiandae molestias amet sit et accusantium dolores ea commodi molestias sit voluptates ea minima et ea facilis unde vel quam esse molestiae qui perspiciatis eveniet quidem voluptatem quae ut voluptatum ut ipsum praesentium exercitationem nihil et quia dolor in rerum blanditiis tempore qui possimus repellendus nihil voluptas ipsam dolores vel voluptas dolores soluta deleniti enim harum in eos voluptatem dolorem quia expedita est ipsum enim maiores voluptatem aut magnam sit unde quos voluptas voluptate et laboriosam et totam qui esse ipsa alias error eum est fuga temporibus dicta similique quo voluptatem id eos.', '8', 1, 1, '0', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(20, 1, 'Assumenda quae enim ducimus nemo odio enim.', NULL, 'Ut maxime accusamus qui at est commodi necessitatibus dolor laborum qui fugiat fuga in dolores ducimus fugit autem fugiat molestiae doloremque mollitia et aut accusamus omnis rerum consequatur qui modi et deleniti maiores quo tempore tempore quia amet esse similique sint eaque aut occaecati rem odio nam libero rerum enim est qui est velit nihil ea ipsum et quas saepe ipsa dolores aperiam non laborum tenetur aliquid sed molestiae quia nostrum dolorum quo aut ab velit sed consequuntur hic qui officiis deserunt ex vel consequuntur dolorem sequi eos sapiente cum possimus et nemo sapiente ut ipsum dolore quia cumque in molestias dolore sit quidem inventore voluptas aspernatur perspiciatis non quia cumque fugit et commodi nihil est autem quidem assumenda ex.', '9', 1, 1, '0', '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `cash_received_from_deliverymen`
--

CREATE TABLE `cash_received_from_deliverymen` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `hub_id` bigint(20) UNSIGNED DEFAULT NULL,
  `account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `delivery_man_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(16,2) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `receipt` bigint(20) UNSIGNED DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categorys`
--

CREATE TABLE `categorys` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `slug` varchar(191) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `configs`
--

CREATE TABLE `configs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `key` varchar(191) DEFAULT NULL,
  `value` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `configs`
--

INSERT INTO `configs` (`id`, `company_id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 2, 'fragile_liquid_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(2, 2, 'fragile_liquid_charge', '20', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(3, 2, 'same_day', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(4, 2, 'next_day', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(5, 2, 'sub_city', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(6, 2, 'outside_City', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `courier_statements`
--

CREATE TABLE `courier_statements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `income_id` bigint(20) UNSIGNED DEFAULT NULL,
  `expense_id` bigint(20) DEFAULT NULL,
  `parcel_id` bigint(20) UNSIGNED DEFAULT NULL,
  `delivery_man_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` tinyint(3) UNSIGNED DEFAULT NULL COMMENT 'income=1,expense=2',
  `amount` decimal(16,2) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `currencies`
--

CREATE TABLE `currencies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `country` varchar(191) DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `symbol` varchar(191) DEFAULT NULL,
  `code` varchar(191) DEFAULT NULL,
  `exchange_rate` decimal(16,2) DEFAULT NULL,
  `position` varchar(191) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1= Active, 0= Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `currencies`
--

INSERT INTO `currencies` (`id`, `country`, `name`, `symbol`, `code`, `exchange_rate`, `position`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Albania', 'Leke', 'Lek', 'ALL', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(2, 'America', 'Dollars', '$', 'USD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(3, 'Afghanistan', 'Afghanis', '؋', 'AF', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(4, 'Argentina', 'Pesos', '$', 'ARS', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(5, 'Aruba', 'Guilders', 'ƒ', 'AWG', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(6, 'Australia', 'Dollars', '$', 'AUD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(7, 'Azerbaijan', 'New Manats', 'ман', 'AZ', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(8, 'Bahamas', 'Dollars', '$', 'BSD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(9, 'Barbados', 'Dollars', '$', 'BBD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(10, 'Belarus', 'Rubles', 'p.', 'BYR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(11, 'Belgium', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(12, 'Beliz', 'Dollars', 'BZ$', 'BZD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(13, 'Bermuda', 'Dollars', '$', 'BMD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(14, 'Bolivia', 'Bolivianos', '$b', 'BOB', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(15, 'Bosnia and Herzegovina', 'Convertible Marka', 'KM', 'BAM', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(16, 'Botswana', 'Pula\'s', 'P', 'BWP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(17, 'Bulgaria', 'Leva', 'лв', 'BG', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(18, 'Brazil', 'Reais', 'R$', 'BRL', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(19, 'Britain [United Kingdom]', 'Pounds', '£', 'GBP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(20, 'Brunei Darussalam', 'Dollars', '$', 'BND', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(21, 'Cambodia', 'Riels', '៛', 'KHR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(22, 'Canada', 'Dollars', '$', 'CAD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(23, 'Cayman Islands', 'Dollars', '$', 'KYD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(24, 'Chile', 'Pesos', '$', 'CLP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(25, 'China', 'Yuan Renminbi', '¥', 'CNY', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(26, 'Colombia', 'Pesos', '$', 'COP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(27, 'Costa Rica', 'Colón', '₡', 'CRC', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(28, 'Croatia', 'Kuna', 'kn', 'HRK', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(29, 'Cuba', 'Pesos', '₱', 'CUP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(30, 'Cyprus', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(31, 'Czech Republic', 'Koruny', 'Kč', 'CZK', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(32, 'Denmark', 'Kroner', 'kr', 'DKK', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(33, 'Dominican Republic', 'Pesos', 'RD$', 'DOP ', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(34, 'East Caribbean', 'Dollars', '$', 'XCD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(35, 'Egypt', 'Pounds', '£', 'EGP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(36, 'El Salvador', 'Colones', '$', 'SVC', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(37, 'England [United Kingdom]', 'Pounds', '£', 'GBP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(38, 'Euro', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(39, 'Falkland Islands', 'Pounds', '£', 'FKP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(40, 'Fiji', 'Dollars', '$', 'FJD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(41, 'France', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(42, 'Ghana', 'Cedis', '¢', 'GHS', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(43, 'Gibraltar', 'Pounds', '£', 'GIP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(44, 'Greece', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(45, 'Guatemala', 'Quetzales', 'Q', 'GTQ', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(46, 'Guernsey', 'Pounds', '£', 'GGP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(47, 'Guyana', 'Dollars', '$', 'GYD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(48, 'Holland [Netherlands]', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(49, 'Honduras', 'Lempiras', 'L', 'HNL', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(50, 'Hong Kong', 'Dollars', '$', 'HKD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(51, 'Hungary', 'Forint', 'Ft', 'HUF', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(52, 'Iceland', 'Kronur', 'kr', 'ISK', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(53, 'India', 'Rupees', '₹', 'INR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(54, 'Indonesia', 'Rupiahs', 'Rp', 'IDR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(55, 'Iran', 'Rials', '﷼', 'IRR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(56, 'Ireland', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(57, 'Isle of Man', 'Pounds', '£', 'IMP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(58, 'Israel', 'New Shekels', '₪', 'ILS', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(59, 'Italy', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(60, 'Jamaica', 'Dollars', 'J$', 'JMD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(61, 'Japan', 'Yen', '¥', 'JPY', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(62, 'Jersey', 'Pounds', '£', 'JEP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(63, 'Kazakhstan', 'Tenge', 'лв', 'KZT', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(64, 'Korea [North]', 'Won', '₩', 'KPW', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(65, 'Korea [South]', 'Won', '₩', 'KRW', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(66, 'Kyrgyzstan', 'Soms', 'лв', 'KGS', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(67, 'Laos', 'Kips', '₭', 'LAK', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(68, 'Latvia', 'Lati', 'Ls', 'LVL', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(69, 'Lebanon', 'Pounds', '£', 'LBP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(70, 'Liberia', 'Dollars', '$', 'LRD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(71, 'Liechtenstein', 'Switzerland Francs', 'CHF', 'CHF', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(72, 'Lithuania', 'Litai', 'Lt', 'LTL', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(73, 'Luxembourg', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(74, 'Macedonia', 'Denars', 'ден', 'MKD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(75, 'Malaysia', 'Ringgits', 'RM', 'MYR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(76, 'Malta', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(77, 'Mauritius', 'Rupees', '₨', 'MUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(78, 'Mexico', 'Pesos', '$', 'MXN', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(79, 'Mongolia', 'Tugriks', '₮', 'MNT', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(80, 'Mozambique', 'Meticais', 'MT', 'MZ', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(81, 'Namibia', 'Dollars', '$', 'NAD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(82, 'Nepal', 'Rupees', '₨', 'NPR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(83, 'Netherlands Antilles', 'Guilders', 'ƒ', 'ANG', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(84, 'Netherlands', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(85, 'New Zealand', 'Dollars', '$', 'NZD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(86, 'Nicaragua', 'Cordobas', 'C$', 'NIO', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(87, 'Nigeria', 'Nairas', '₦', 'NGN', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(88, 'North Korea', 'Won', '₩', 'KPW', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(89, 'Norway', 'Krone', 'kr', 'NOK', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(90, 'Oman', 'Rials', '﷼', 'OMR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(91, 'Pakistan', 'Rupees', '₨', 'PKR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(92, 'Panama', 'Balboa', 'B/.', 'PAB', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(93, 'Paraguay', 'Guarani', 'Gs', 'PYG', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(94, 'Peru', 'Nuevos Soles', 'S/.', 'PE', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(95, 'Philippines', 'Pesos', 'Php', 'PHP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(96, 'Poland', 'Zlotych', 'zł', 'PL', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(97, 'Qatar', 'Rials', '﷼', 'QAR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(98, 'Romania', 'New Lei', 'lei', 'RO', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(99, 'Russia', 'Rubles', 'руб', 'RUB', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(100, 'Saint Helena', 'Pounds', '£', 'SHP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(101, 'Saudi Arabia', 'Riyals', '﷼', 'SAR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(102, 'Serbia', 'Dinars', 'Дин.', 'RSD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(103, 'Seychelles', 'Rupees', '₨', 'SCR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(104, 'Singapore', 'Dollars', '$', 'SGD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(105, 'Slovenia', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(106, 'Solomon Islands', 'Dollars', '$', 'SBD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(107, 'Somalia', 'Shillings', 'S', 'SOS', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(108, 'South Africa', 'Rand', 'R', 'ZAR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(109, 'South Korea', 'Won', '₩', 'KRW', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(110, 'Spain', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(111, 'Sri Lanka', 'Rupees', '₨', 'LKR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(112, 'Sweden', 'Kronor', 'kr', 'SEK', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(113, 'Switzerland', 'Francs', 'CHF', 'CHF', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(114, 'Suriname', 'Dollars', '$', 'SRD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(115, 'Syria', 'Pounds', '£', 'SYP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(116, 'Taiwan', 'New Dollars', 'NT$', 'TWD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(117, 'Thailand', 'Baht', '฿', 'THB', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(118, 'Trinidad and Tobago', 'Dollars', 'TT$', 'TTD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(119, 'Turkey', 'Lira', 'TL', 'TRY', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(120, 'Turkey', 'Liras', '£', 'TRL', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(121, 'Tuvalu', 'Dollars', '$', 'TVD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(122, 'Ukraine', 'Hryvnia', '₴', 'UAH', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(123, 'United Kingdom', 'Pounds', '£', 'GBP', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(124, 'United States of America', 'Dollars', '$', 'USD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(125, 'Uruguay', 'Pesos', '$U', 'UYU', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(126, 'Uzbekistan', 'Sums', 'лв', 'UZS', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(127, 'Vatican City', 'Euro', '€', 'EUR', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(128, 'Venezuela', 'Bolivares Fuertes', 'Bs', 'VEF', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(129, 'Vietnam', 'Dong', '₫', 'VND', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(130, 'Yemen', 'Rials', '﷼', 'YER', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(131, 'Zimbabwe', 'Zimbabwe Dollars', 'Z$', 'ZWD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(132, 'Iraq', 'Iraqi dinar', 'د.ع', 'IQD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(133, 'Kenya', 'Kenyan shilling', 'KSh', 'KES', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(134, 'Bangladesh', 'Taka', '৳', 'BDT', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(135, 'Algerie', 'Algerian dinar', 'د.ج', 'DZD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(136, 'United Arab Emirates', 'United Arab Emirates dirham', 'د.إ', 'AED', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(137, 'Uganda', 'Uganda shillings', 'USh', 'UGX', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(138, 'Tanzania', 'Tanzanian shilling', 'TSh', 'TZS', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(139, 'Angola', 'Kwanza', 'Kz', 'AOA', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(140, 'Kuwait', 'Kuwaiti dinar', 'KD', 'KWD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09'),
(141, 'Bahrain', 'Bahraini dinar', 'BD', 'BHD', NULL, NULL, 1, '2022-12-14 08:30:09', '2022-12-14 08:30:09');

-- --------------------------------------------------------

--
-- Table structure for table `customer_domains`
--

CREATE TABLE `customer_domains` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `domain` varchar(191) DEFAULT NULL,
  `purchase_code` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `deliverycategories`
--

CREATE TABLE `deliverycategories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(191) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `position` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `deliverycategories`
--

INSERT INTO `deliverycategories` (`id`, `company_id`, `title`, `status`, `position`, `created_at`, `updated_at`) VALUES
(1, NULL, 'KG', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, NULL, 'Mobile', 1, 2, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, NULL, 'Laptop', 1, 3, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, NULL, 'Tabs', 1, 4, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, NULL, 'Gaming Kybord', 1, 5, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, NULL, 'Cosmetices', 1, 6, '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `deliveryman_statements`
--

CREATE TABLE `deliveryman_statements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `expense_id` bigint(20) DEFAULT NULL,
  `parcel_id` bigint(20) UNSIGNED DEFAULT NULL,
  `delivery_man_id` bigint(20) UNSIGNED DEFAULT NULL,
  `hub_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` tinyint(3) UNSIGNED DEFAULT NULL COMMENT 'income=1,expense=2',
  `amount` decimal(16,2) DEFAULT NULL,
  `cash_collection` tinyint(3) UNSIGNED DEFAULT 0 COMMENT 'true=1,false=0',
  `date` date DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `delivery_charges`
--

CREATE TABLE `delivery_charges` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `weight` tinyint(4) NOT NULL DEFAULT 0,
  `same_day` decimal(16,2) NOT NULL DEFAULT 0.00,
  `next_day` decimal(16,2) NOT NULL DEFAULT 0.00,
  `sub_city` decimal(16,2) NOT NULL DEFAULT 0.00,
  `outside_city` decimal(16,2) NOT NULL DEFAULT 0.00,
  `position` int(11) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `delivery_charges`
--

INSERT INTO `delivery_charges` (`id`, `company_id`, `category_id`, `weight`, `same_day`, `next_day`, `sub_city`, `outside_city`, `position`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 1, 50.00, 60.00, 70.00, 80.00, 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 2, 1, 2, 90.00, 100.00, 110.00, 120.00, 2, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 2, 1, 3, 130.00, 140.00, 150.00, 160.00, 3, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 2, 1, 4, 170.00, 180.00, 190.00, 200.00, 4, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 2, 1, 5, 210.00, 220.00, 230.00, 240.00, 5, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, 2, 1, 6, 250.00, 260.00, 270.00, 280.00, 6, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(7, 2, 1, 7, 290.00, 300.00, 310.00, 320.00, 7, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(8, 2, 1, 8, 340.00, 350.00, 360.00, 370.00, 8, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(9, 2, 1, 9, 380.00, 390.00, 400.00, 410.00, 9, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(10, 2, 1, 10, 420.00, 430.00, 440.00, 450.00, 10, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `delivery_man`
--

CREATE TABLE `delivery_man` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `delivery_lat` varchar(191) DEFAULT NULL,
  `delivery_long` varchar(191) DEFAULT NULL,
  `delivery_charge` decimal(13,2) NOT NULL DEFAULT 0.00,
  `pickup_charge` decimal(13,2) NOT NULL DEFAULT 0.00,
  `return_charge` decimal(13,2) NOT NULL DEFAULT 0.00,
  `current_balance` decimal(13,2) NOT NULL DEFAULT 0.00,
  `opening_balance` decimal(13,2) NOT NULL DEFAULT 0.00,
  `driving_license_image_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `delivery_man`
--

INSERT INTO `delivery_man` (`id`, `company_id`, `user_id`, `status`, `delivery_lat`, `delivery_long`, `delivery_charge`, `pickup_charge`, `return_charge`, `current_balance`, `opening_balance`, `driving_license_image_id`, `created_at`, `updated_at`) VALUES
(1, 2, 4, 1, NULL, NULL, 30.00, 20.00, 10.00, 0.00, 0.00, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) DEFAULT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `title`, `company_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'General Management', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 'Marketing', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 'Operations', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 'Finance', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 'Sales', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, 'Human Resource', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(7, 'Purchase', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `designations`
--

CREATE TABLE `designations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) DEFAULT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `designations`
--

INSERT INTO `designations` (`id`, `title`, `company_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Chief Executive Officer (CEO)', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 'Chief Operating Officer (COO)', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 'Chief Financial Officer (CFO)', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 'Chief Technology Officer (CTO)', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 'Chief Legal Officer (CLO)', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, 'Chief Marketing Officer (CMO)', 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `domains`
--

CREATE TABLE `domains` (
  `id` int(10) UNSIGNED NOT NULL,
  `domain` varchar(255) NOT NULL,
  `tenant_id` varchar(191) NOT NULL,
  `domain_name` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `domains`
--

INSERT INTO `domains` (`id`, `domain`, `tenant_id`, `domain_name`, `created_at`, `updated_at`) VALUES
(1, 'company.demo.mcw24.top', 'company', 'company', '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `account_head_id` bigint(20) UNSIGNED DEFAULT NULL,
  `merchant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `delivery_man_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `parcel_id` bigint(20) UNSIGNED DEFAULT NULL,
  `account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(16,2) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `receipt` bigint(20) UNSIGNED DEFAULT NULL,
  `note` text DEFAULT NULL,
  `title` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(191) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `question` varchar(191) DEFAULT NULL,
  `answer` longtext DEFAULT NULL,
  `position` varchar(191) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1= Active, 0= Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `company_id`, `question`, `answer`, `position`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 'What is wecourier Delivery?', 'Aut nisi iste adipisci quo suscipit doloribus eveniet velit molestias possimus dolor eaque expedita repellat hic facilis voluptatum excepturi aspernatur eos dolore et et dicta aperiam sed libero animi consequuntur non veritatis molestias assumenda saepe debitis sit nemo iusto error.', '1', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 2, 'How do I contact you?', 'Perspiciatis aut et sint autem totam in enim voluptatum molestiae expedita quis corrupti natus et a suscipit error quisquam dolor illo voluptates in autem qui quidem similique quas qui consequatur dolorum.', '2', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 2, 'How can a merchant track their parcel delivery?', 'Saepe praesentium fuga rerum qui animi quas odio sint reiciendis beatae nostrum tempora quidem et fuga nobis dolorem sunt sed nostrum sit voluptatem minus qui tempora qui qui beatae voluptatum labore autem ad voluptatibus voluptatem nobis.', '3', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 2, 'How do I send a product/ courier via wecourier Delivery?', 'Similique occaecati qui incidunt deleniti distinctio facilis velit unde autem quo excepturi amet unde qui magnam doloremque officia minima sunt nesciunt qui occaecati cupiditate suscipit distinctio deleniti officia.', '4', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 2, 'I want to hold a parcel for more than 3 days before home delivery. Is it possible?', 'Sit sequi porro optio mollitia ut alias sunt esse quia accusamus officiis aspernatur aut totam et aut est sed sed qui explicabo dolores.', '5', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, 2, 'Can you do product exchange from customers?', 'Aut voluptate quasi impedit repudiandae nihil doloribus occaecati quo dolor sed odio sint nemo consectetur consectetur voluptatum aut quod delectus rerum ea recusandae nostrum maiores repellat consequatur distinctio consequatur ipsum aliquid accusamus sint ut illum aut corporis est animi occaecati non libero.', '6', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(7, 2, 'Can you deliver to addresses inside Cantonment or other restricted areas?', 'Est ullam eum placeat deserunt est possimus sequi doloribus autem aspernatur distinctio laudantium rem distinctio aperiam ut aliquam enim ex est temporibus et vitae illum sunt sit sunt ab officiis quia minima rerum aliquam facere sed asperiores dolores dolor ratione dolor.', '7', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(8, 2, 'I do not have a Facebook page, can I register as a merchant?', 'Enim ipsum eveniet nihil laudantium ducimus voluptates possimus voluptatibus perspiciatis quia distinctio illo a animi aut suscipit odio earum vel quasi et eos cupiditate sunt et qui quis inventore quaerat culpa sint et voluptatem.', '8', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(9, 2, 'What kind of products does wecourier deliver?', 'Perspiciatis debitis velit dolorem nihil corrupti suscipit autem cumque maxime est omnis dolorem delectus et maxime cupiditate est ut voluptatum expedita ut accusantium laborum ab recusandae odio quia omnis quaerat ad.', '9', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(10, 1, 'What is wecourier Delivery?', 'Eum qui quisquam hic nobis et ullam sunt aut vero consectetur qui omnis qui consequatur sunt saepe sit et consectetur placeat repellendus rerum debitis rem.', '1', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(11, 1, 'How do I contact you?', 'Nihil aut est repudiandae dolor aliquam ea tempore repellat ut sapiente consequatur nam et vel modi dolore ut quis magni est aut corrupti ex incidunt quos.', '2', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(12, 1, 'How can a merchant track their parcel delivery?', 'A est veniam minus dolores fuga voluptas doloribus nulla ut id molestiae voluptatum quod repellat exercitationem quos velit veniam ut dolorum.', '3', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(13, 1, 'How do I send a product/ courier via wecourier Delivery?', 'Animi et rem qui aut illum nostrum accusamus eum sunt voluptatem provident quisquam libero consequatur nulla non excepturi sint.', '4', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(14, 1, 'I want to hold a parcel for more than 3 days before home delivery. Is it possible?', 'Nobis soluta iusto et omnis animi sint et necessitatibus debitis dolorem aut aut quis nihil deserunt qui et quaerat qui repellat autem vel architecto quos omnis ex sapiente corporis quas alias.', '5', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(15, 1, 'Can you do product exchange from customers?', 'Sequi deleniti nesciunt maiores labore tenetur a ratione eum in et dicta tenetur non voluptatem sit porro nihil assumenda nihil nihil.', '6', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(16, 1, 'Can you deliver to addresses inside Cantonment or other restricted areas?', 'Voluptatem reprehenderit repudiandae tempore in quasi sint quasi nam in enim odit et sed sint est voluptatem sit aut impedit occaecati dolores non perspiciatis.', '7', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(17, 1, 'I do not have a Facebook page, can I register as a merchant?', 'Eius sunt optio et distinctio mollitia dolore perferendis ducimus aut aspernatur amet sit totam eveniet vitae hic ipsum fugiat iure facilis necessitatibus repellendus consequatur corporis ratione molestias quod porro molestiae amet quae vitae.', '8', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(18, 1, 'What kind of products does wecourier deliver?', 'Et temporibus aspernatur officiis aperiam quia perspiciatis quasi magni quibusdam minima vel quas ex et quia eos quia ab consequatur nihil quos quo tempora recusandae consequatur aut quibusdam unde qui impedit laudantium rerum.', '9', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `frauds`
--

CREATE TABLE `frauds` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `tracking_id` varchar(191) DEFAULT NULL,
  `details` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fund_transfers`
--

CREATE TABLE `fund_transfers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `from_account` bigint(20) UNSIGNED DEFAULT NULL,
  `to_account` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(16,2) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `general_settings`
--

CREATE TABLE `general_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `address` longtext DEFAULT NULL,
  `currency` varchar(191) DEFAULT NULL,
  `copyright` varchar(191) DEFAULT NULL,
  `logo` int(11) DEFAULT NULL,
  `light_logo` int(11) DEFAULT NULL,
  `favicon` int(11) DEFAULT NULL,
  `current_version` varchar(191) DEFAULT NULL,
  `par_track_prefix` varchar(191) DEFAULT NULL,
  `invoice_prefix` varchar(191) DEFAULT NULL,
  `primary_color` varchar(191) DEFAULT '#f37208',
  `text_color` varchar(191) DEFAULT '#ffffff',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `subscription_id` bigint(20) DEFAULT NULL,
  `plan_id` bigint(20) DEFAULT NULL,
  `purchase_code` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `general_settings`
--

INSERT INTO `general_settings` (`id`, `name`, `phone`, `email`, `address`, `currency`, `copyright`, `logo`, `light_logo`, `favicon`, `current_version`, `par_track_prefix`, `invoice_prefix`, `primary_color`, `text_color`, `status`, `subscription_id`, `plan_id`, `purchase_code`, `created_at`, `updated_at`) VALUES
(1, 'Yess Courier', '+8801805464340', 'yessbangla.bd@gmail.com', 'Block#A, Road#3, House#127 (Green View) (1st Floor), Mirpur#12, Dhaka#1216', '$', 'Copyright © All rights reserved. Development by YessBangla DevTeam.', 8, NULL, 9, '1', 'we', 'we', '#f37208', '#ffffff', 1, NULL, NULL, '58weoor77459743ojd83829', '2026-03-11 11:54:43', '2026-03-11 11:54:44'),
(2, 'Company', '+8801805464340', 'info@company.com', 'Mirpur 10, Dhaka, Bangladesh', '$', 'Copyright © All rights reserved. Development by Company Name.', 8, NULL, 9, '1', 'co', 'co', '#f37208', '#ffffff', 1, 1, 1, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `google_map_settings`
--

CREATE TABLE `google_map_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `map_key` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hubs`
--

CREATE TABLE `hubs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `hub_lat` varchar(191) DEFAULT NULL,
  `hub_long` varchar(191) DEFAULT NULL,
  `current_balance` decimal(16,2) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hubs`
--

INSERT INTO `hubs` (`id`, `company_id`, `name`, `phone`, `address`, `hub_lat`, `hub_long`, `current_balance`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 'Mirpur-10', '01000000001', 'Dhaka, Bangladesh', NULL, NULL, 0.00, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 2, 'Uttara', '01000000002', 'Dhaka, Bangladesh', NULL, NULL, 0.00, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 2, 'Dhanmundi', '01000000003', 'Dhaka, Bangladesh', NULL, NULL, 0.00, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 2, 'Old Dhaka', '01000000004', 'Dhaka, Bangladesh', NULL, NULL, 0.00, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 2, 'Jatrabari', '01000000005', 'Dhaka, Bangladesh', NULL, NULL, 0.00, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, 2, 'Badda', '01000000006', 'Dhaka, Bangladesh', NULL, NULL, 0.00, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `hub_incharges`
--

CREATE TABLE `hub_incharges` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `hub_id` bigint(20) UNSIGNED NOT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `hub_incharges`
--

INSERT INTO `hub_incharges` (`id`, `user_id`, `hub_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `hub_payments`
--

CREATE TABLE `hub_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `hub_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(16,2) DEFAULT NULL,
  `transaction_id` varchar(191) DEFAULT NULL,
  `from_account` bigint(20) UNSIGNED DEFAULT NULL,
  `reference_file` bigint(20) UNSIGNED DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL COMMENT '1=admin,4=incharge',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 3 COMMENT '1= Reject,2=Approved , 3= Pending,4=Process, ',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hub_statements`
--

CREATE TABLE `hub_statements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `hub_id` bigint(20) UNSIGNED DEFAULT NULL,
  `account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `delivery_man_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` tinyint(3) UNSIGNED DEFAULT NULL COMMENT 'income=1,expense=2',
  `amount` decimal(16,2) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `incomes`
--

CREATE TABLE `incomes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `account_head_id` bigint(20) UNSIGNED DEFAULT NULL,
  `from` tinyint(3) UNSIGNED DEFAULT NULL,
  `title` varchar(191) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `merchant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `delivery_man_id` bigint(20) UNSIGNED DEFAULT NULL,
  `parcel_id` bigint(20) UNSIGNED DEFAULT NULL,
  `account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `hub_id` bigint(20) UNSIGNED DEFAULT NULL,
  `hub_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `hub_user_account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(16,2) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `receipt` bigint(20) UNSIGNED DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `merchant_id` bigint(20) UNSIGNED NOT NULL,
  `invoice_id` varchar(191) DEFAULT NULL,
  `invoice_date` varchar(191) DEFAULT NULL,
  `total_charge` decimal(16,2) DEFAULT NULL,
  `cash_collection` decimal(16,2) DEFAULT NULL,
  `current_payable` decimal(16,2) DEFAULT NULL,
  `parcels_id` longtext DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 2 COMMENT ' Unpaid      = 0, Processing  = 2, Paid        = 3',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoice_parcels`
--

CREATE TABLE `invoice_parcels` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `invoice_id` bigint(20) UNSIGNED NOT NULL,
  `parcel_id` bigint(20) DEFAULT NULL,
  `parcel_status` tinyint(3) UNSIGNED DEFAULT NULL,
  `total_delivery_amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `collected_amount` decimal(16,2) DEFAULT NULL,
  `return_charge` decimal(16,2) DEFAULT NULL,
  `vat_amount` decimal(16,2) DEFAULT NULL,
  `cod_amount` decimal(16,2) DEFAULT NULL,
  `total_charge_amount` decimal(16,2) DEFAULT NULL,
  `current_payable` decimal(16,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchants`
--

CREATE TABLE `merchants` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `business_name` varchar(191) NOT NULL,
  `merchant_unique_id` varchar(191) DEFAULT NULL,
  `current_balance` decimal(16,2) NOT NULL DEFAULT 0.00,
  `opening_balance` decimal(16,2) NOT NULL DEFAULT 0.00,
  `wallet_balance` decimal(16,2) NOT NULL DEFAULT 0.00,
  `vat` decimal(16,2) NOT NULL DEFAULT 0.00,
  `cod_charges` longtext DEFAULT NULL,
  `nid_id` bigint(20) UNSIGNED DEFAULT NULL,
  `trade_license` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_period` varchar(191) NOT NULL DEFAULT '2' COMMENT '2 = 2days , after every 2days will auto payment invoice generate',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `address` longtext DEFAULT NULL,
  `wallet_use_activation` tinyint(3) UNSIGNED DEFAULT 0,
  `return_charges` decimal(16,2) NOT NULL DEFAULT 100.00 COMMENT '100 = 100%  means full charge will received courier',
  `reference_name` varchar(191) DEFAULT NULL,
  `reference_phone` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `merchants`
--

INSERT INTO `merchants` (`id`, `company_id`, `user_id`, `business_name`, `merchant_unique_id`, `current_balance`, `opening_balance`, `wallet_balance`, `vat`, `cod_charges`, `nid_id`, `trade_license`, `payment_period`, `status`, `address`, `wallet_use_activation`, `return_charges`, `reference_name`, `reference_phone`, `created_at`, `updated_at`) VALUES
(1, 2, 5, 'WemaxDevs', '2024', 0.00, 0.00, 0.00, 0.00, '{\"inside_city\":\"1\",\"sub_city\":\"2\",\"outside_city\":\"3\"}', 4, 5, '2', 1, 'Dhaka', 0, 100.00, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `merchant_delivery_charges`
--

CREATE TABLE `merchant_delivery_charges` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `merchant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `delivery_charge_id` bigint(20) UNSIGNED DEFAULT NULL,
  `weight` bigint(20) DEFAULT NULL,
  `category_id` tinyint(3) UNSIGNED DEFAULT NULL,
  `same_day` decimal(16,2) DEFAULT NULL,
  `next_day` decimal(16,2) DEFAULT NULL,
  `sub_city` decimal(16,2) DEFAULT NULL,
  `outside_city` decimal(16,2) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `merchant_delivery_charges`
--

INSERT INTO `merchant_delivery_charges` (`id`, `company_id`, `merchant_id`, `delivery_charge_id`, `weight`, `category_id`, `same_day`, `next_day`, `sub_city`, `outside_city`, `status`, `created_at`, `updated_at`) VALUES
(1, NULL, 1, 1, 1, 1, 50.00, 60.00, 70.00, 80.00, 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(2, NULL, 1, 2, 2, 1, 90.00, 100.00, 110.00, 120.00, 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(3, NULL, 1, 3, 3, 1, 130.00, 140.00, 150.00, 160.00, 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(4, NULL, 1, 4, 4, 1, 170.00, 180.00, 190.00, 200.00, 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(5, NULL, 1, 5, 5, 1, 210.00, 220.00, 230.00, 240.00, 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(6, NULL, 1, 6, 6, 1, 250.00, 260.00, 270.00, 280.00, 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(7, NULL, 1, 7, 7, 1, 290.00, 300.00, 310.00, 320.00, 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(8, NULL, 1, 8, 8, 1, 340.00, 350.00, 360.00, 370.00, 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(9, NULL, 1, 9, 9, 1, 380.00, 390.00, 400.00, 410.00, 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(10, NULL, 1, 10, 10, 1, 420.00, 430.00, 440.00, 450.00, 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `merchant_online_payments`
--

CREATE TABLE `merchant_online_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_type` tinyint(4) DEFAULT NULL,
  `account_id` bigint(20) UNSIGNED DEFAULT NULL,
  `merchant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transaction_id` varchar(191) DEFAULT NULL,
  `amount` decimal(16,2) DEFAULT NULL,
  `note` varchar(191) DEFAULT NULL,
  `status` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchant_online_payment_receiveds`
--

CREATE TABLE `merchant_online_payment_receiveds` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_type` tinyint(4) DEFAULT NULL,
  `account_id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` varchar(191) DEFAULT NULL,
  `amount` decimal(16,2) DEFAULT NULL,
  `note` varchar(191) DEFAULT NULL,
  `status` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchant_payments`
--

CREATE TABLE `merchant_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_method` varchar(191) DEFAULT NULL,
  `bank_name` varchar(191) DEFAULT NULL,
  `holder_name` varchar(191) DEFAULT NULL,
  `account_no` varchar(191) DEFAULT NULL,
  `branch_name` varchar(191) DEFAULT NULL,
  `routing_no` varchar(191) DEFAULT NULL,
  `mobile_company` varchar(191) DEFAULT NULL,
  `mobile_no` varchar(191) DEFAULT NULL,
  `account_type` varchar(191) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `merchant_settings`
--

CREATE TABLE `merchant_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `merchant_id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(191) DEFAULT NULL,
  `value` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `merchant_settings`
--

INSERT INTO `merchant_settings` (`id`, `company_id`, `merchant_id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, NULL, 1, 'stripe_publishable_key', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(2, NULL, 1, 'stripe_secret_key', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(3, NULL, 1, 'stripe_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(4, NULL, 1, 'sslcommerz_store_id', 'wemax635e0bd65804e', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(5, NULL, 1, 'sslcommerz_store_password', 'wemax635e0bd65804e@ssl', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(6, NULL, 1, 'sslcommerz_testmode', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(7, NULL, 1, 'sslcommerz_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(8, NULL, 1, 'paypal_client_id', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(9, NULL, 1, 'paypal_client_secret', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(10, NULL, 1, 'paypal_mode', 'sendbox', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(11, NULL, 1, 'paypal_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(12, NULL, 1, 'razorpay_key', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(13, NULL, 1, 'razorpay_secret', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(14, NULL, 1, 'razorpay_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(15, NULL, 1, 'skrill_merchant_email', 'demoqco@sun-fish.com', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(16, NULL, 1, 'skrill_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(17, NULL, 1, 'bkash_app_id', 'application id', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(18, NULL, 1, 'bkash_app_secret', 'application secret key', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(19, NULL, 1, 'bkash_username', 'username', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(20, NULL, 1, 'bkash_password', 'password', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(21, NULL, 1, 'bkash_test_mode', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(22, NULL, 1, 'bkash_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(23, NULL, 1, 'aamarpay_store_id', 'aamarypay', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(24, NULL, 1, 'aamarpay_signature_key', '28c78bb1f45112f5d40b956fe104645a', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(25, NULL, 1, 'aamarpay_sendbox_mode', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(26, NULL, 1, 'aamarpay_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `merchant_shops`
--

CREATE TABLE `merchant_shops` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `contact_no` varchar(191) DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `merchant_lat` varchar(191) DEFAULT NULL,
  `merchant_long` varchar(191) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `default_shop` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '1=Active, 0=Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `merchant_shops`
--

INSERT INTO `merchant_shops` (`id`, `merchant_id`, `name`, `contact_no`, `address`, `merchant_lat`, `merchant_long`, `status`, `default_shop`, `created_at`, `updated_at`) VALUES
(1, 1, 'Shop 1', '+88013000000', 'Wemaxdevs,Dhaka', NULL, NULL, 1, 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(2, 1, 'Shop 2', '+88013000000', 'Wemaxdevs,Dhaka', NULL, NULL, 1, 0, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(3, 1, 'Shop 3', '+88013000000', 'Wemaxdevs,Dhaka', NULL, NULL, 1, 0, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(4, 1, 'Shop 4', '+88013000000', 'Wemaxdevs,Dhaka', NULL, NULL, 1, 0, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(5, 1, 'Shop 5', '+88013000000', 'Wemaxdevs,Dhaka', NULL, NULL, 1, 0, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `merchant_statements`
--

CREATE TABLE `merchant_statements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `expense_id` bigint(20) DEFAULT NULL,
  `parcel_id` bigint(20) UNSIGNED DEFAULT NULL,
  `merchant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `delivery_man_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` tinyint(3) UNSIGNED DEFAULT NULL COMMENT 'income=1,expense=2',
  `amount` decimal(16,2) DEFAULT NULL,
  `date` date DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(191) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_05_31_094551_create_general_settings_table', 1),
(2, '2014_09_12_000000_create_hubs_table', 1),
(3, '2014_09_12_000000_create_uploads_table', 1),
(4, '2014_10_10_040240_create_roles_table', 1),
(5, '2014_10_11_000000_create_deliverycategories_table', 1),
(6, '2014_10_11_000000_create_departments_table', 1),
(7, '2014_10_11_000000_create_designations_table', 1),
(8, '2014_10_11_000000_create_packagings_table', 1),
(9, '2014_10_11_000000_create_users_table', 1),
(10, '2014_10_11_000001_create_merchants_table', 1),
(11, '2014_10_12_100000_create_password_resets_table', 1),
(12, '2019_08_19_000000_create_failed_jobs_table', 1),
(13, '2019_09_15_000010_create_tenants_table', 1),
(14, '2019_09_15_000020_create_domains_table', 1),
(15, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(16, '2022_02_15_122629_create_push_notifications_table', 1),
(17, '2022_03_20_060621_create_categories_table', 1),
(18, '2022_03_24_042455_create_activity_log_table', 1),
(19, '2022_03_24_042456_add_event_column_to_activity_log_table', 1),
(20, '2022_03_24_042457_add_batch_uuid_column_to_activity_log_table', 1),
(21, '2022_04_04_142330_create_delivery_man_table', 1),
(22, '2022_04_04_142330_create_hub_incharges_table', 1),
(23, '2022_04_04_142330_create_parcels_table', 1),
(24, '2022_04_09_101126_create_delivery_charges_table', 1),
(25, '2022_04_09_101126_create_merchant_delivery_charges_table', 1),
(26, '2022_04_10_050353_create_merchant_shops_table', 1),
(27, '2022_04_13_034848_create_merchant_payments_table', 1),
(28, '2022_04_13_054047_create_accounts_table', 1),
(29, '2022_04_14_045839_create_fund_transfers_table', 1),
(30, '2022_04_14_063624_create_payments_table', 1),
(31, '2022_04_17_061311_create_payment_accounts_table', 1),
(32, '2022_04_19_035758_create_configs_table', 1),
(33, '2022_04_20_053011_create_sessions_table', 1),
(34, '2022_04_23_032024_create_permissions_table', 1),
(35, '2022_04_24_045606_create_parcel_logs_table', 1),
(36, '2022_04_27_123343_create_parcel_events_table', 1),
(37, '2022_05_14_112714_create_account_heads_table', 1),
(38, '2022_05_14_112715_create_expenses_table', 1),
(39, '2022_05_14_112717_create_deliveryman_statements_table', 1),
(40, '2022_05_15_102801_create_merchant_statements_table', 1),
(41, '2022_05_17_124213_create_incomes_table', 1),
(42, '2022_05_17_132716_create_courier_statements_table', 1),
(43, '2022_05_18_113259_create_to_dos_table', 1),
(44, '2022_05_23_111055_create_supports_table', 1),
(45, '2022_05_23_122723_create_sms_send_settings_table', 1),
(46, '2022_05_23_122723_create_sms_settings_table', 1),
(47, '2022_05_24_141546_create_vat_statements_table', 1),
(48, '2022_05_26_093710_create_bank_transactions_table', 1),
(49, '2022_05_31_094551_create_notification_settings_table', 1),
(50, '2022_05_31_122026_create_assets_table', 1),
(51, '2022_05_31_122655_create_assetcategories_table', 1),
(52, '2022_05_31_150039_create_salaries_table', 1),
(53, '2022_05_6_063624_create_hub_payments_table', 1),
(54, '2022_06_01_144229_create_news_offers_table', 1),
(55, '2022_06_02_125218_create_support_chats_table', 1),
(56, '2022_06_04_104751_create_hub_statements_table', 1),
(57, '2022_06_05_093107_create_frauds_table', 1),
(58, '2022_06_05_140650_create_cash_received_from_deliverymen_table', 1),
(59, '2022_06_12_111844_create_salary_generates_table', 1),
(60, '2022_08_17_145916_create_subscribes_table', 1),
(61, '2022_09_08_102027_create_pickup_requests_table', 1),
(62, '2022_10_11_121745_create_invoices_table', 1),
(63, '2022_10_17_102458_create_settings_table', 1),
(64, '2022_10_30_135339_create_merchant_online_payments_table', 1),
(65, '2022_11_02_105821_create_merchant_online_payment_receiveds_table', 1),
(66, '2022_11_02_113430_create_merchant_settings_table', 1),
(67, '2022_12_08_104319_create_addons_table', 1),
(68, '2022_12_08_104319_create_currencies_table', 1),
(69, '2023_06_11_172412_create_social_links_table', 1),
(70, '2023_06_12_144849_create_services_table', 1),
(71, '2023_06_13_111335_create_why_couriers_table', 1),
(72, '2023_06_13_122133_create_faqs_table', 1),
(73, '2023_06_13_133544_create_partners_table', 1),
(74, '2023_06_13_154945_create_blogs_table', 1),
(75, '2023_06_13_164933_create_pages_table', 1),
(76, '2023_06_13_180141_create_sections_table', 1),
(77, '2023_10_17_122352_create_wallets_table', 1),
(78, '2023_10_8_094551_create_google_map_settings_table', 1),
(79, '2023_12_24_102349_create_plans_table', 1),
(80, '2023_12_24_115931_create_super_admin_permissions_table', 1),
(81, '2023_12_28_090620_create_subscriptions_table', 1),
(82, '2024_01_02_105814_create_password_reset_tokens_table', 1),
(83, '2024_02_04_111809_create_customer_domains_table', 1),
(84, '2024_09_04_063833_create_invoice_parcels_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `news_offers`
--

CREATE TABLE `news_offers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `author` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(191) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `file` bigint(20) UNSIGNED DEFAULT NULL,
  `date` date DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT 'active       = 1,\r\n                inactive      = 0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notification_settings`
--

CREATE TABLE `notification_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `fcm_secret_key` longtext DEFAULT NULL,
  `fcm_topic` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notification_settings`
--

INSERT INTO `notification_settings` (`id`, `company_id`, `fcm_secret_key`, `fcm_topic`, `created_at`, `updated_at`) VALUES
(1, 1, '', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `packagings`
--

CREATE TABLE `packagings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `price` decimal(16,2) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `position` varchar(191) DEFAULT NULL,
  `photo` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `packagings`
--

INSERT INTO `packagings` (`id`, `company_id`, `name`, `price`, `status`, `position`, `photo`, `created_at`, `updated_at`) VALUES
(1, NULL, 'Poly', 10.00, 1, '1', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(2, NULL, 'Bubble Poly', 20.00, 1, '2', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(3, NULL, 'Box', 30.00, 1, '3', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(4, NULL, 'Box Poly', 40.00, 1, '4', NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `page` varchar(191) DEFAULT NULL,
  `title` varchar(191) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1= Active, 0= Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `company_id`, `page`, `title`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 'privacy_policy', 'Privacy & Policy', 'Deleniti magnam dignissimos similique a dolorem magni culpa vero voluptatem quia nostrum officia itaque velit reiciendis corporis quia officia labore odit maiores dolor aspernatur eum beatae alias sed et tempore dignissimos nesciunt iusto iste facere tenetur quod adipisci natus sint cumque quia cupiditate vitae rerum velit rerum quibusdam consequatur sed sequi aut qui incidunt qui repudiandae mollitia tenetur fuga inventore assumenda qui vitae molestiae consequatur aut et libero similique quidem eligendi vero mollitia dolores quos aut dolores molestias repellat quod tenetur voluptas impedit illo tempora voluptatem enim nulla voluptate qui est quo temporibus aperiam blanditiis commodi et et ut id quisquam ut suscipit cumque atque voluptas veritatis aut eligendi atque ut sunt tempora consequatur et soluta maxime nesciunt molestias est quam atque doloremque in quia aut est quasi qui minima modi explicabo sunt sit ipsa sit ipsum ipsum et quos beatae molestiae voluptas aliquid distinctio aut earum laborum libero omnis dolor voluptatem nobis aut ut ullam voluptatem labore magnam veniam voluptatum blanditiis eum unde laudantium atque aperiam a perspiciatis excepturi aperiam in quo ea ut sequi iste cumque illo iste natus rerum velit labore eum odit non eum voluptate voluptas expedita cupiditate a dolorem nulla rerum facilis illum officiis repellendus sed quis officiis rerum inventore molestias voluptatem expedita quia enim quo neque labore architecto quos vel in omnis saepe optio et et et nobis odio id suscipit vero nisi maxime ab magni est quos voluptatem adipisci illum quaerat delectus explicabo est laboriosam pariatur qui deleniti error aut aliquid et molestias animi facilis et perspiciatis ut ab incidunt incidunt maxime vel deleniti impedit voluptas labore et delectus id ipsam deleniti maiores excepturi esse aut iure ipsam vero officia fuga repellat molestias dolorem molestiae laboriosam repellendus nemo qui pariatur libero nisi recusandae aspernatur neque dolorum voluptatem magni quo quia sequi distinctio itaque cupiditate reiciendis ea quisquam nam ut vero ut non velit eveniet fuga voluptatibus molestias velit tenetur eos ex quam voluptatibus officiis dolorem non sit dolorem temporibus accusamus magni corrupti quia a saepe qui nam rerum culpa dicta quia et veniam cupiditate ut maiores aliquid eaque odio sint quia tempore ut nemo doloremque omnis expedita qui molestias deserunt repudiandae esse beatae et est eum praesentium dolor omnis cum laboriosam ipsa sit eos id sint minima alias molestiae sint voluptate exercitationem excepturi molestiae accusamus quia minima enim sunt nulla accusantium dolor voluptas nostrum et velit veritatis sunt cupiditate possimus quibusdam itaque repellendus eos officiis ipsum iusto qui cupiditate repellendus quod unde accusamus voluptatem sunt soluta eius molestiae neque ipsa molestiae dicta dolor placeat non sunt quidem molestiae aperiam sunt suscipit placeat ut sapiente molestiae suscipit velit aliquam dolores dolorem ex beatae ut aliquid quae repudiandae consequatur laudantium minima ut voluptatem dolorum iusto ea explicabo suscipit et at voluptatem autem mollitia fugiat modi sequi eum reiciendis aut quam suscipit ut aut cupiditate non non dolores dolorem tempore ut dolorem ex fugit est fugiat nesciunt fugit corrupti consequatur ut sit aliquid expedita illum quis quos necessitatibus voluptatem hic dolorum autem aut laborum quam fugiat veritatis mollitia voluptatem culpa ut consequuntur perferendis rerum sit nihil rerum voluptatem voluptatem sit autem hic omnis totam inventore incidunt laborum doloribus cumque esse consequuntur sed tempora vel dolor quisquam qui quaerat voluptas architecto sunt saepe at assumenda quisquam facere et dolorem accusamus quia aliquid dignissimos quis adipisci veniam nemo aut aperiam eum qui molestias voluptates ipsam illum quis accusamus qui illum illum illum possimus odit eius officiis perspiciatis quis soluta ad voluptatem odio sint nulla eum consectetur ut voluptatem veritatis fuga aut iusto repudiandae tempore qui qui sed molestias in aliquam dignissimos sint recusandae ab architecto voluptatem qui mollitia quae sed velit et corporis odit numquam nesciunt quis et et laudantium laboriosam quasi iure animi sit fugit temporibus dolorem alias reiciendis quibusdam nobis quaerat et quam aspernatur ullam laboriosam nesciunt nemo aut tempora consequatur rerum architecto quam maiores itaque necessitatibus molestias quisquam voluptas ut deleniti dolor reprehenderit aut voluptate aut voluptatem porro qui enim beatae minus aperiam qui accusamus cumque aspernatur est dignissimos illum alias quaerat ut earum qui expedita aut placeat hic ut repudiandae earum deleniti ut debitis autem tempora molestiae ea nostrum recusandae aliquid dignissimos qui est ut error laboriosam accusantium enim qui exercitationem illum commodi est quia sunt sit quia dolorem magni repudiandae ratione doloremque blanditiis reiciendis rerum qui fugit repudiandae debitis corrupti omnis maiores vel perspiciatis aliquid vero praesentium et qui ipsam non aliquam dolor incidunt quae eaque nostrum sit doloremque corrupti et nemo eius atque eos enim laborum ea et qui quia quia magni aut odit alias ullam quasi libero quisquam et aut architecto magni sit necessitatibus sint iusto omnis nisi atque voluptas animi natus laborum quia veritatis qui maxime itaque consequatur sapiente quas architecto rerum minus totam est non id quam repellat qui est animi ut omnis consectetur perferendis modi et vel et accusamus similique corporis ea sed est eveniet totam et sunt hic est consequatur repudiandae natus doloribus voluptas recusandae est nisi veniam esse itaque vitae molestiae perferendis fuga dicta nemo cum velit eos at maiores architecto et ducimus consequatur ut aliquid voluptatem nostrum quas exercitationem sed sed atque dolorem vel qui at est in esse et voluptate nemo necessitatibus sunt quia ut accusantium qui odit ex est et autem ex rerum quae sit quasi sit ducimus ipsa est dolores esse pariatur doloribus voluptates quam quaerat et quo accusantium rerum laudantium doloribus voluptatem nulla architecto quibusdam optio non earum a in ipsam adipisci ab aut laboriosam natus alias recusandae quia iure enim expedita in dolorem sint ab rem quia perferendis id soluta voluptatum est modi repudiandae incidunt exercitationem autem fugit itaque voluptatem doloribus aut reprehenderit unde repudiandae quasi aliquam ut impedit dolores in inventore odit deleniti voluptate perferendis quasi cum cumque eligendi corrupti ex quibusdam nulla ut modi modi omnis perferendis numquam qui sit dolorum ipsa sed vel fugiat molestiae architecto ut et voluptatem provident explicabo non autem blanditiis officiis qui occaecati qui in dolor illo voluptas dolore voluptatibus hic sapiente quis quaerat corrupti sequi dolorem illo odio dolore et iusto in sit in aliquam dicta esse sunt a eaque magnam quasi minus quasi a quidem est et excepturi et id nisi dolore ut et laboriosam quasi perspiciatis vitae expedita id quos reiciendis quod est qui numquam hic veniam incidunt qui dolorem aut iure nisi necessitatibus vel quia laudantium et cumque quas tempore totam ex suscipit sunt nulla eos at iusto saepe amet ad unde autem facere ullam nulla sed quidem tempora similique pariatur error ad est ullam voluptatum repudiandae quis aut aut dolorem odit commodi sequi culpa inventore doloribus voluptas molestiae sed aliquam molestias atque nulla animi modi eum ipsam magnam eligendi animi ducimus maxime eius totam et ex eius quis unde corrupti neque sequi eum quia impedit consequatur magni consequatur dolor officia quis praesentium quia veniam earum porro dolores quis quae fuga amet sit enim tenetur vero aut pariatur repellat voluptas consequatur perferendis eum odit vel adipisci explicabo dicta sit enim perferendis minus velit necessitatibus magni deserunt perspiciatis aut quae amet cumque voluptatibus earum doloremque neque esse maiores sed voluptates id magnam ipsa incidunt repellat officiis dolorem nulla mollitia et placeat perspiciatis sed enim harum quis ut nisi facilis architecto nobis et natus fuga dignissimos dignissimos adipisci quisquam molestias ex placeat sint magnam non autem laborum autem nihil quia est architecto tempora earum odit quos hic repellat beatae repudiandae suscipit numquam sapiente maxime laboriosam quia numquam et ea fugit numquam voluptatum sit dicta eum omnis recusandae nobis esse maiores architecto magnam rerum alias et et excepturi cupiditate autem et aut aspernatur reiciendis excepturi iusto sit natus dolores voluptatibus id numquam dolorum provident minima eligendi eum fuga nulla non enim iusto ullam id eum ratione dolores saepe beatae atque voluptatum quis earum perferendis aut accusantium omnis est quibusdam ipsum est voluptas provident.', 1, '2023-06-13 10:57:18', '2023-06-13 10:57:18'),
(2, 2, 'terms_conditions', 'Terms & Conditions', 'Deleniti magnam dignissimos similique a dolorem magni culpa vero voluptatem quia nostrum officia itaque velit reiciendis corporis quia officia labore odit maiores dolor aspernatur eum beatae alias sed et tempore dignissimos nesciunt iusto iste facere tenetur quod adipisci natus sint cumque quia cupiditate vitae rerum velit rerum quibusdam consequatur sed sequi aut qui incidunt qui repudiandae mollitia tenetur fuga inventore assumenda qui vitae molestiae consequatur aut et libero similique quidem eligendi vero mollitia dolores quos aut dolores molestias repellat quod tenetur voluptas impedit illo tempora voluptatem enim nulla voluptate qui est quo temporibus aperiam blanditiis commodi et et ut id quisquam ut suscipit cumque atque voluptas veritatis aut eligendi atque ut sunt tempora consequatur et soluta maxime nesciunt molestias est quam atque doloremque in quia aut est quasi qui minima modi explicabo sunt sit ipsa sit ipsum ipsum et quos beatae molestiae voluptas aliquid distinctio aut earum laborum libero omnis dolor voluptatem nobis aut ut ullam voluptatem labore magnam veniam voluptatum blanditiis eum unde laudantium atque aperiam a perspiciatis excepturi aperiam in quo ea ut sequi iste cumque illo iste natus rerum velit labore eum odit non eum voluptate voluptas expedita cupiditate a dolorem nulla rerum facilis illum officiis repellendus sed quis officiis rerum inventore molestias voluptatem expedita quia enim quo neque labore architecto quos vel in omnis saepe optio et et et nobis odio id suscipit vero nisi maxime ab magni est quos voluptatem adipisci illum quaerat delectus explicabo est laboriosam pariatur qui deleniti error aut aliquid et molestias animi facilis et perspiciatis ut ab incidunt incidunt maxime vel deleniti impedit voluptas labore et delectus id ipsam deleniti maiores excepturi esse aut iure ipsam vero officia fuga repellat molestias dolorem molestiae laboriosam repellendus nemo qui pariatur libero nisi recusandae aspernatur neque dolorum voluptatem magni quo quia sequi distinctio itaque cupiditate reiciendis ea quisquam nam ut vero ut non velit eveniet fuga voluptatibus molestias velit tenetur eos ex quam voluptatibus officiis dolorem non sit dolorem temporibus accusamus magni corrupti quia a saepe qui nam rerum culpa dicta quia et veniam cupiditate ut maiores aliquid eaque odio sint quia tempore ut nemo doloremque omnis expedita qui molestias deserunt repudiandae esse beatae et est eum praesentium dolor omnis cum laboriosam ipsa sit eos id sint minima alias molestiae sint voluptate exercitationem excepturi molestiae accusamus quia minima enim sunt nulla accusantium dolor voluptas nostrum et velit veritatis sunt cupiditate possimus quibusdam itaque repellendus eos officiis ipsum iusto qui cupiditate repellendus quod unde accusamus voluptatem sunt soluta eius molestiae neque ipsa molestiae dicta dolor placeat non sunt quidem molestiae aperiam sunt suscipit placeat ut sapiente molestiae suscipit velit aliquam dolores dolorem ex beatae ut aliquid quae repudiandae consequatur laudantium minima ut voluptatem dolorum iusto ea explicabo suscipit et at voluptatem autem mollitia fugiat modi sequi eum reiciendis aut quam suscipit ut aut cupiditate non non dolores dolorem tempore ut dolorem ex fugit est fugiat nesciunt fugit corrupti consequatur ut sit aliquid expedita illum quis quos necessitatibus voluptatem hic dolorum autem aut laborum quam fugiat veritatis mollitia voluptatem culpa ut consequuntur perferendis rerum sit nihil rerum voluptatem voluptatem sit autem hic omnis totam inventore incidunt laborum doloribus cumque esse consequuntur sed tempora vel dolor quisquam qui quaerat voluptas architecto sunt saepe at assumenda quisquam facere et dolorem accusamus quia aliquid dignissimos quis adipisci veniam nemo aut aperiam eum qui molestias voluptates ipsam illum quis accusamus qui illum illum illum possimus odit eius officiis perspiciatis quis soluta ad voluptatem odio sint nulla eum consectetur ut voluptatem veritatis fuga aut iusto repudiandae tempore qui qui sed molestias in aliquam dignissimos sint recusandae ab architecto voluptatem qui mollitia quae sed velit et corporis odit numquam nesciunt quis et et laudantium laboriosam quasi iure animi sit fugit temporibus dolorem alias reiciendis quibusdam nobis quaerat et quam aspernatur ullam laboriosam nesciunt nemo aut tempora consequatur rerum architecto quam maiores itaque necessitatibus molestias quisquam voluptas ut deleniti dolor reprehenderit aut voluptate aut voluptatem porro qui enim beatae minus aperiam qui accusamus cumque aspernatur est dignissimos illum alias quaerat ut earum qui expedita aut placeat hic ut repudiandae earum deleniti ut debitis autem tempora molestiae ea nostrum recusandae aliquid dignissimos qui est ut error laboriosam accusantium enim qui exercitationem illum commodi est quia sunt sit quia dolorem magni repudiandae ratione doloremque blanditiis reiciendis rerum qui fugit repudiandae debitis corrupti omnis maiores vel perspiciatis aliquid vero praesentium et qui ipsam non aliquam dolor incidunt quae eaque nostrum sit doloremque corrupti et nemo eius atque eos enim laborum ea et qui quia quia magni aut odit alias ullam quasi libero quisquam et aut architecto magni sit necessitatibus sint iusto omnis nisi atque voluptas animi natus laborum quia veritatis qui maxime itaque consequatur sapiente quas architecto rerum minus totam est non id quam repellat qui est animi ut omnis consectetur perferendis modi et vel et accusamus similique corporis ea sed est eveniet totam et sunt hic est consequatur repudiandae natus doloribus voluptas recusandae est nisi veniam esse itaque vitae molestiae perferendis fuga dicta nemo cum velit eos at maiores architecto et ducimus consequatur ut aliquid voluptatem nostrum quas exercitationem sed sed atque dolorem vel qui at est in esse et voluptate nemo necessitatibus sunt quia ut accusantium qui odit ex est et autem ex rerum quae sit quasi sit ducimus ipsa est dolores esse pariatur doloribus voluptates quam quaerat et quo accusantium rerum laudantium doloribus voluptatem nulla architecto quibusdam optio non earum a in ipsam adipisci ab aut laboriosam natus alias recusandae quia iure enim expedita in dolorem sint ab rem quia perferendis id soluta voluptatum est modi repudiandae incidunt exercitationem autem fugit itaque voluptatem doloribus aut reprehenderit unde repudiandae quasi aliquam ut impedit dolores in inventore odit deleniti voluptate perferendis quasi cum cumque eligendi corrupti ex quibusdam nulla ut modi modi omnis perferendis numquam qui sit dolorum ipsa sed vel fugiat molestiae architecto ut et voluptatem provident explicabo non autem blanditiis officiis qui occaecati qui in dolor illo voluptas dolore voluptatibus hic sapiente quis quaerat corrupti sequi dolorem illo odio dolore et iusto in sit in aliquam dicta esse sunt a eaque magnam quasi minus quasi a quidem est et excepturi et id nisi dolore ut et laboriosam quasi perspiciatis vitae expedita id quos reiciendis quod est qui numquam hic veniam incidunt qui dolorem aut iure nisi necessitatibus vel quia laudantium et cumque quas tempore totam ex suscipit sunt nulla eos at iusto saepe amet ad unde autem facere ullam nulla sed quidem tempora similique pariatur error ad est ullam voluptatum repudiandae quis aut aut dolorem odit commodi sequi culpa inventore doloribus voluptas molestiae sed aliquam molestias atque nulla animi modi eum ipsam magnam eligendi animi ducimus maxime eius totam et ex eius quis unde corrupti neque sequi eum quia impedit consequatur magni consequatur dolor officia quis praesentium quia veniam earum porro dolores quis quae fuga amet sit enim tenetur vero aut pariatur repellat voluptas consequatur perferendis eum odit vel adipisci explicabo dicta sit enim perferendis minus velit necessitatibus magni deserunt perspiciatis aut quae amet cumque voluptatibus earum doloremque neque esse maiores sed voluptates id magnam ipsa incidunt repellat officiis dolorem nulla mollitia et placeat perspiciatis sed enim harum quis ut nisi facilis architecto nobis et natus fuga dignissimos dignissimos adipisci quisquam molestias ex placeat sint magnam non autem laborum autem nihil quia est architecto tempora earum odit quos hic repellat beatae repudiandae suscipit numquam sapiente maxime laboriosam quia numquam et ea fugit numquam voluptatum sit dicta eum omnis recusandae nobis esse maiores architecto magnam rerum alias et et excepturi cupiditate autem et aut aspernatur reiciendis excepturi iusto sit natus dolores voluptatibus id numquam dolorum provident minima eligendi eum fuga nulla non enim iusto ullam id eum ratione dolores saepe beatae atque voluptatum quis earum perferendis aut accusantium omnis est quibusdam ipsum est voluptas provident.', 1, '2023-06-13 10:57:18', '2023-06-13 10:57:18'),
(3, 2, 'about_us', 'About Us', 'Deleniti magnam dignissimos similique a dolorem magni culpa vero voluptatem quia nostrum officia itaque velit reiciendis corporis quia officia labore odit maiores dolor aspernatur eum beatae alias sed et tempore dignissimos nesciunt iusto iste facere tenetur quod adipisci natus sint cumque quia cupiditate vitae rerum velit rerum quibusdam consequatur sed sequi aut qui incidunt qui repudiandae mollitia tenetur fuga inventore assumenda qui vitae molestiae consequatur aut et libero similique quidem eligendi vero mollitia dolores quos aut dolores molestias repellat quod tenetur voluptas impedit illo tempora voluptatem enim nulla voluptate qui est quo temporibus aperiam blanditiis commodi et et ut id quisquam ut suscipit cumque atque voluptas veritatis aut eligendi atque ut sunt tempora consequatur et soluta maxime nesciunt molestias est quam atque doloremque in quia aut est quasi qui minima modi explicabo sunt sit ipsa sit ipsum ipsum et quos beatae molestiae voluptas aliquid distinctio aut earum laborum libero omnis dolor voluptatem nobis aut ut ullam voluptatem labore magnam veniam voluptatum blanditiis eum unde laudantium atque aperiam a perspiciatis excepturi aperiam in quo ea ut sequi iste cumque illo iste natus rerum velit labore eum odit non eum voluptate voluptas expedita cupiditate a dolorem nulla rerum facilis illum officiis repellendus sed quis officiis rerum inventore molestias voluptatem expedita quia enim quo neque labore architecto quos vel in omnis saepe optio et et et nobis odio id suscipit vero nisi maxime ab magni est quos voluptatem adipisci illum quaerat delectus explicabo est laboriosam pariatur qui deleniti error aut aliquid et molestias animi facilis et perspiciatis ut ab incidunt incidunt maxime vel deleniti impedit voluptas labore et delectus id ipsam deleniti maiores excepturi esse aut iure ipsam vero officia fuga repellat molestias dolorem molestiae laboriosam repellendus nemo qui pariatur libero nisi recusandae aspernatur neque dolorum voluptatem magni quo quia sequi distinctio itaque cupiditate reiciendis ea quisquam nam ut vero ut non velit eveniet fuga voluptatibus molestias velit tenetur eos ex quam voluptatibus officiis dolorem non sit dolorem temporibus accusamus magni corrupti quia a saepe qui nam rerum culpa dicta quia et veniam cupiditate ut maiores aliquid eaque odio sint quia tempore ut nemo doloremque omnis expedita qui molestias deserunt repudiandae esse beatae et est eum praesentium dolor omnis cum laboriosam ipsa sit eos id sint minima alias molestiae sint voluptate exercitationem excepturi molestiae accusamus quia minima enim sunt nulla accusantium dolor voluptas nostrum et velit veritatis sunt cupiditate possimus quibusdam itaque repellendus eos officiis ipsum iusto qui cupiditate repellendus quod unde accusamus voluptatem sunt soluta eius molestiae neque ipsa molestiae dicta dolor placeat non sunt quidem molestiae aperiam sunt suscipit placeat ut sapiente molestiae suscipit velit aliquam dolores dolorem ex beatae ut aliquid quae repudiandae consequatur laudantium minima ut voluptatem dolorum iusto ea explicabo suscipit et at voluptatem autem mollitia fugiat modi sequi eum reiciendis aut quam suscipit ut aut cupiditate non non dolores dolorem tempore ut dolorem ex fugit est fugiat nesciunt fugit corrupti consequatur ut sit aliquid expedita illum quis quos necessitatibus voluptatem hic dolorum autem aut laborum quam fugiat veritatis mollitia voluptatem culpa ut consequuntur perferendis rerum sit nihil rerum voluptatem voluptatem sit autem hic omnis totam inventore incidunt laborum doloribus cumque esse consequuntur sed tempora vel dolor quisquam qui quaerat voluptas architecto sunt saepe at assumenda quisquam facere et dolorem accusamus quia aliquid dignissimos quis adipisci veniam nemo aut aperiam eum qui molestias voluptates ipsam illum quis accusamus qui illum illum illum possimus odit eius officiis perspiciatis quis soluta ad voluptatem odio sint nulla eum consectetur ut voluptatem veritatis fuga aut iusto repudiandae tempore qui qui sed molestias in aliquam dignissimos sint recusandae ab architecto voluptatem qui mollitia quae sed velit et corporis odit numquam nesciunt quis et et laudantium laboriosam quasi iure animi sit fugit temporibus dolorem alias reiciendis quibusdam nobis quaerat et quam aspernatur ullam laboriosam nesciunt nemo aut tempora consequatur rerum architecto quam maiores itaque necessitatibus molestias quisquam voluptas ut deleniti dolor reprehenderit aut voluptate aut voluptatem porro qui enim beatae minus aperiam qui accusamus cumque aspernatur est dignissimos illum alias quaerat ut earum qui expedita aut placeat hic ut repudiandae earum deleniti ut debitis autem tempora molestiae ea nostrum recusandae aliquid dignissimos qui est ut error laboriosam accusantium enim qui exercitationem illum commodi est quia sunt sit quia dolorem magni repudiandae ratione doloremque blanditiis reiciendis rerum qui fugit repudiandae debitis corrupti omnis maiores vel perspiciatis aliquid vero praesentium et qui ipsam non aliquam dolor incidunt quae eaque nostrum sit doloremque corrupti et nemo eius atque eos enim laborum ea et qui quia quia magni aut odit alias ullam quasi libero quisquam et aut architecto magni sit necessitatibus sint iusto omnis nisi atque voluptas animi natus laborum quia veritatis qui maxime itaque consequatur sapiente quas architecto rerum minus totam est non id quam repellat qui est animi ut omnis consectetur perferendis modi et vel et accusamus similique corporis ea sed est eveniet totam et sunt hic est consequatur repudiandae natus doloribus voluptas recusandae est nisi veniam esse itaque vitae molestiae perferendis fuga dicta nemo cum velit eos at maiores architecto et ducimus consequatur ut aliquid voluptatem nostrum quas exercitationem sed sed atque dolorem vel qui at est in esse et voluptate nemo necessitatibus sunt quia ut accusantium qui odit ex est et autem ex rerum quae sit quasi sit ducimus ipsa est dolores esse pariatur doloribus voluptates quam quaerat et quo accusantium rerum laudantium doloribus voluptatem nulla architecto quibusdam optio non earum a in ipsam adipisci ab aut laboriosam natus alias recusandae quia iure enim expedita in dolorem sint ab rem quia perferendis id soluta voluptatum est modi repudiandae incidunt exercitationem autem fugit itaque voluptatem doloribus aut reprehenderit unde repudiandae quasi aliquam ut impedit dolores in inventore odit deleniti voluptate perferendis quasi cum cumque eligendi corrupti ex quibusdam nulla ut modi modi omnis perferendis numquam qui sit dolorum ipsa sed vel fugiat molestiae architecto ut et voluptatem provident explicabo non autem blanditiis officiis qui occaecati qui in dolor illo voluptas dolore voluptatibus hic sapiente quis quaerat corrupti sequi dolorem illo odio dolore et iusto in sit in aliquam dicta esse sunt a eaque magnam quasi minus quasi a quidem est et excepturi et id nisi dolore ut et laboriosam quasi perspiciatis vitae expedita id quos reiciendis quod est qui numquam hic veniam incidunt qui dolorem aut iure nisi necessitatibus vel quia laudantium et cumque quas tempore totam ex suscipit sunt nulla eos at iusto saepe amet ad unde autem facere ullam nulla sed quidem tempora similique pariatur error ad est ullam voluptatum repudiandae quis aut aut dolorem odit commodi sequi culpa inventore doloribus voluptas molestiae sed aliquam molestias atque nulla animi modi eum ipsam magnam eligendi animi ducimus maxime eius totam et ex eius quis unde corrupti neque sequi eum quia impedit consequatur magni consequatur dolor officia quis praesentium quia veniam earum porro dolores quis quae fuga amet sit enim tenetur vero aut pariatur repellat voluptas consequatur perferendis eum odit vel adipisci explicabo dicta sit enim perferendis minus velit necessitatibus magni deserunt perspiciatis aut quae amet cumque voluptatibus earum doloremque neque esse maiores sed voluptates id magnam ipsa incidunt repellat officiis dolorem nulla mollitia et placeat perspiciatis sed enim harum quis ut nisi facilis architecto nobis et natus fuga dignissimos dignissimos adipisci quisquam molestias ex placeat sint magnam non autem laborum autem nihil quia est architecto tempora earum odit quos hic repellat beatae repudiandae suscipit numquam sapiente maxime laboriosam quia numquam et ea fugit numquam voluptatum sit dicta eum omnis recusandae nobis esse maiores architecto magnam rerum alias et et excepturi cupiditate autem et aut aspernatur reiciendis excepturi iusto sit natus dolores voluptatibus id numquam dolorum provident minima eligendi eum fuga nulla non enim iusto ullam id eum ratione dolores saepe beatae atque voluptatum quis earum perferendis aut accusantium omnis est quibusdam ipsum est voluptas provident.', 1, '2023-06-13 10:57:18', '2023-06-13 10:57:18'),
(4, 2, 'faq', 'Have Question', 'Take a look at the most commonly asked questions.', 1, '2023-06-13 10:57:18', '2023-06-13 10:57:18'),
(5, 2, 'contact', 'Contact Us', 'Take a look at the most commonly asked questions.', 1, '2023-06-13 10:57:18', '2023-06-13 10:57:18'),
(6, 1, 'privacy_policy', 'Privacy & Policy', 'Deleniti magnam dignissimos similique a dolorem magni culpa vero voluptatem quia nostrum officia itaque velit reiciendis corporis quia officia labore odit maiores dolor aspernatur eum beatae alias sed et tempore dignissimos nesciunt iusto iste facere tenetur quod adipisci natus sint cumque quia cupiditate vitae rerum velit rerum quibusdam consequatur sed sequi aut qui incidunt qui repudiandae mollitia tenetur fuga inventore assumenda qui vitae molestiae consequatur aut et libero similique quidem eligendi vero mollitia dolores quos aut dolores molestias repellat quod tenetur voluptas impedit illo tempora voluptatem enim nulla voluptate qui est quo temporibus aperiam blanditiis commodi et et ut id quisquam ut suscipit cumque atque voluptas veritatis aut eligendi atque ut sunt tempora consequatur et soluta maxime nesciunt molestias est quam atque doloremque in quia aut est quasi qui minima modi explicabo sunt sit ipsa sit ipsum ipsum et quos beatae molestiae voluptas aliquid distinctio aut earum laborum libero omnis dolor voluptatem nobis aut ut ullam voluptatem labore magnam veniam voluptatum blanditiis eum unde laudantium atque aperiam a perspiciatis excepturi aperiam in quo ea ut sequi iste cumque illo iste natus rerum velit labore eum odit non eum voluptate voluptas expedita cupiditate a dolorem nulla rerum facilis illum officiis repellendus sed quis officiis rerum inventore molestias voluptatem expedita quia enim quo neque labore architecto quos vel in omnis saepe optio et et et nobis odio id suscipit vero nisi maxime ab magni est quos voluptatem adipisci illum quaerat delectus explicabo est laboriosam pariatur qui deleniti error aut aliquid et molestias animi facilis et perspiciatis ut ab incidunt incidunt maxime vel deleniti impedit voluptas labore et delectus id ipsam deleniti maiores excepturi esse aut iure ipsam vero officia fuga repellat molestias dolorem molestiae laboriosam repellendus nemo qui pariatur libero nisi recusandae aspernatur neque dolorum voluptatem magni quo quia sequi distinctio itaque cupiditate reiciendis ea quisquam nam ut vero ut non velit eveniet fuga voluptatibus molestias velit tenetur eos ex quam voluptatibus officiis dolorem non sit dolorem temporibus accusamus magni corrupti quia a saepe qui nam rerum culpa dicta quia et veniam cupiditate ut maiores aliquid eaque odio sint quia tempore ut nemo doloremque omnis expedita qui molestias deserunt repudiandae esse beatae et est eum praesentium dolor omnis cum laboriosam ipsa sit eos id sint minima alias molestiae sint voluptate exercitationem excepturi molestiae accusamus quia minima enim sunt nulla accusantium dolor voluptas nostrum et velit veritatis sunt cupiditate possimus quibusdam itaque repellendus eos officiis ipsum iusto qui cupiditate repellendus quod unde accusamus voluptatem sunt soluta eius molestiae neque ipsa molestiae dicta dolor placeat non sunt quidem molestiae aperiam sunt suscipit placeat ut sapiente molestiae suscipit velit aliquam dolores dolorem ex beatae ut aliquid quae repudiandae consequatur laudantium minima ut voluptatem dolorum iusto ea explicabo suscipit et at voluptatem autem mollitia fugiat modi sequi eum reiciendis aut quam suscipit ut aut cupiditate non non dolores dolorem tempore ut dolorem ex fugit est fugiat nesciunt fugit corrupti consequatur ut sit aliquid expedita illum quis quos necessitatibus voluptatem hic dolorum autem aut laborum quam fugiat veritatis mollitia voluptatem culpa ut consequuntur perferendis rerum sit nihil rerum voluptatem voluptatem sit autem hic omnis totam inventore incidunt laborum doloribus cumque esse consequuntur sed tempora vel dolor quisquam qui quaerat voluptas architecto sunt saepe at assumenda quisquam facere et dolorem accusamus quia aliquid dignissimos quis adipisci veniam nemo aut aperiam eum qui molestias voluptates ipsam illum quis accusamus qui illum illum illum possimus odit eius officiis perspiciatis quis soluta ad voluptatem odio sint nulla eum consectetur ut voluptatem veritatis fuga aut iusto repudiandae tempore qui qui sed molestias in aliquam dignissimos sint recusandae ab architecto voluptatem qui mollitia quae sed velit et corporis odit numquam nesciunt quis et et laudantium laboriosam quasi iure animi sit fugit temporibus dolorem alias reiciendis quibusdam nobis quaerat et quam aspernatur ullam laboriosam nesciunt nemo aut tempora consequatur rerum architecto quam maiores itaque necessitatibus molestias quisquam voluptas ut deleniti dolor reprehenderit aut voluptate aut voluptatem porro qui enim beatae minus aperiam qui accusamus cumque aspernatur est dignissimos illum alias quaerat ut earum qui expedita aut placeat hic ut repudiandae earum deleniti ut debitis autem tempora molestiae ea nostrum recusandae aliquid dignissimos qui est ut error laboriosam accusantium enim qui exercitationem illum commodi est quia sunt sit quia dolorem magni repudiandae ratione doloremque blanditiis reiciendis rerum qui fugit repudiandae debitis corrupti omnis maiores vel perspiciatis aliquid vero praesentium et qui ipsam non aliquam dolor incidunt quae eaque nostrum sit doloremque corrupti et nemo eius atque eos enim laborum ea et qui quia quia magni aut odit alias ullam quasi libero quisquam et aut architecto magni sit necessitatibus sint iusto omnis nisi atque voluptas animi natus laborum quia veritatis qui maxime itaque consequatur sapiente quas architecto rerum minus totam est non id quam repellat qui est animi ut omnis consectetur perferendis modi et vel et accusamus similique corporis ea sed est eveniet totam et sunt hic est consequatur repudiandae natus doloribus voluptas recusandae est nisi veniam esse itaque vitae molestiae perferendis fuga dicta nemo cum velit eos at maiores architecto et ducimus consequatur ut aliquid voluptatem nostrum quas exercitationem sed sed atque dolorem vel qui at est in esse et voluptate nemo necessitatibus sunt quia ut accusantium qui odit ex est et autem ex rerum quae sit quasi sit ducimus ipsa est dolores esse pariatur doloribus voluptates quam quaerat et quo accusantium rerum laudantium doloribus voluptatem nulla architecto quibusdam optio non earum a in ipsam adipisci ab aut laboriosam natus alias recusandae quia iure enim expedita in dolorem sint ab rem quia perferendis id soluta voluptatum est modi repudiandae incidunt exercitationem autem fugit itaque voluptatem doloribus aut reprehenderit unde repudiandae quasi aliquam ut impedit dolores in inventore odit deleniti voluptate perferendis quasi cum cumque eligendi corrupti ex quibusdam nulla ut modi modi omnis perferendis numquam qui sit dolorum ipsa sed vel fugiat molestiae architecto ut et voluptatem provident explicabo non autem blanditiis officiis qui occaecati qui in dolor illo voluptas dolore voluptatibus hic sapiente quis quaerat corrupti sequi dolorem illo odio dolore et iusto in sit in aliquam dicta esse sunt a eaque magnam quasi minus quasi a quidem est et excepturi et id nisi dolore ut et laboriosam quasi perspiciatis vitae expedita id quos reiciendis quod est qui numquam hic veniam incidunt qui dolorem aut iure nisi necessitatibus vel quia laudantium et cumque quas tempore totam ex suscipit sunt nulla eos at iusto saepe amet ad unde autem facere ullam nulla sed quidem tempora similique pariatur error ad est ullam voluptatum repudiandae quis aut aut dolorem odit commodi sequi culpa inventore doloribus voluptas molestiae sed aliquam molestias atque nulla animi modi eum ipsam magnam eligendi animi ducimus maxime eius totam et ex eius quis unde corrupti neque sequi eum quia impedit consequatur magni consequatur dolor officia quis praesentium quia veniam earum porro dolores quis quae fuga amet sit enim tenetur vero aut pariatur repellat voluptas consequatur perferendis eum odit vel adipisci explicabo dicta sit enim perferendis minus velit necessitatibus magni deserunt perspiciatis aut quae amet cumque voluptatibus earum doloremque neque esse maiores sed voluptates id magnam ipsa incidunt repellat officiis dolorem nulla mollitia et placeat perspiciatis sed enim harum quis ut nisi facilis architecto nobis et natus fuga dignissimos dignissimos adipisci quisquam molestias ex placeat sint magnam non autem laborum autem nihil quia est architecto tempora earum odit quos hic repellat beatae repudiandae suscipit numquam sapiente maxime laboriosam quia numquam et ea fugit numquam voluptatum sit dicta eum omnis recusandae nobis esse maiores architecto magnam rerum alias et et excepturi cupiditate autem et aut aspernatur reiciendis excepturi iusto sit natus dolores voluptatibus id numquam dolorum provident minima eligendi eum fuga nulla non enim iusto ullam id eum ratione dolores saepe beatae atque voluptatum quis earum perferendis aut accusantium omnis est quibusdam ipsum est voluptas provident.', 1, '2023-06-13 10:57:18', '2023-06-13 10:57:18'),
(7, 1, 'terms_conditions', 'Terms & Conditions', 'Deleniti magnam dignissimos similique a dolorem magni culpa vero voluptatem quia nostrum officia itaque velit reiciendis corporis quia officia labore odit maiores dolor aspernatur eum beatae alias sed et tempore dignissimos nesciunt iusto iste facere tenetur quod adipisci natus sint cumque quia cupiditate vitae rerum velit rerum quibusdam consequatur sed sequi aut qui incidunt qui repudiandae mollitia tenetur fuga inventore assumenda qui vitae molestiae consequatur aut et libero similique quidem eligendi vero mollitia dolores quos aut dolores molestias repellat quod tenetur voluptas impedit illo tempora voluptatem enim nulla voluptate qui est quo temporibus aperiam blanditiis commodi et et ut id quisquam ut suscipit cumque atque voluptas veritatis aut eligendi atque ut sunt tempora consequatur et soluta maxime nesciunt molestias est quam atque doloremque in quia aut est quasi qui minima modi explicabo sunt sit ipsa sit ipsum ipsum et quos beatae molestiae voluptas aliquid distinctio aut earum laborum libero omnis dolor voluptatem nobis aut ut ullam voluptatem labore magnam veniam voluptatum blanditiis eum unde laudantium atque aperiam a perspiciatis excepturi aperiam in quo ea ut sequi iste cumque illo iste natus rerum velit labore eum odit non eum voluptate voluptas expedita cupiditate a dolorem nulla rerum facilis illum officiis repellendus sed quis officiis rerum inventore molestias voluptatem expedita quia enim quo neque labore architecto quos vel in omnis saepe optio et et et nobis odio id suscipit vero nisi maxime ab magni est quos voluptatem adipisci illum quaerat delectus explicabo est laboriosam pariatur qui deleniti error aut aliquid et molestias animi facilis et perspiciatis ut ab incidunt incidunt maxime vel deleniti impedit voluptas labore et delectus id ipsam deleniti maiores excepturi esse aut iure ipsam vero officia fuga repellat molestias dolorem molestiae laboriosam repellendus nemo qui pariatur libero nisi recusandae aspernatur neque dolorum voluptatem magni quo quia sequi distinctio itaque cupiditate reiciendis ea quisquam nam ut vero ut non velit eveniet fuga voluptatibus molestias velit tenetur eos ex quam voluptatibus officiis dolorem non sit dolorem temporibus accusamus magni corrupti quia a saepe qui nam rerum culpa dicta quia et veniam cupiditate ut maiores aliquid eaque odio sint quia tempore ut nemo doloremque omnis expedita qui molestias deserunt repudiandae esse beatae et est eum praesentium dolor omnis cum laboriosam ipsa sit eos id sint minima alias molestiae sint voluptate exercitationem excepturi molestiae accusamus quia minima enim sunt nulla accusantium dolor voluptas nostrum et velit veritatis sunt cupiditate possimus quibusdam itaque repellendus eos officiis ipsum iusto qui cupiditate repellendus quod unde accusamus voluptatem sunt soluta eius molestiae neque ipsa molestiae dicta dolor placeat non sunt quidem molestiae aperiam sunt suscipit placeat ut sapiente molestiae suscipit velit aliquam dolores dolorem ex beatae ut aliquid quae repudiandae consequatur laudantium minima ut voluptatem dolorum iusto ea explicabo suscipit et at voluptatem autem mollitia fugiat modi sequi eum reiciendis aut quam suscipit ut aut cupiditate non non dolores dolorem tempore ut dolorem ex fugit est fugiat nesciunt fugit corrupti consequatur ut sit aliquid expedita illum quis quos necessitatibus voluptatem hic dolorum autem aut laborum quam fugiat veritatis mollitia voluptatem culpa ut consequuntur perferendis rerum sit nihil rerum voluptatem voluptatem sit autem hic omnis totam inventore incidunt laborum doloribus cumque esse consequuntur sed tempora vel dolor quisquam qui quaerat voluptas architecto sunt saepe at assumenda quisquam facere et dolorem accusamus quia aliquid dignissimos quis adipisci veniam nemo aut aperiam eum qui molestias voluptates ipsam illum quis accusamus qui illum illum illum possimus odit eius officiis perspiciatis quis soluta ad voluptatem odio sint nulla eum consectetur ut voluptatem veritatis fuga aut iusto repudiandae tempore qui qui sed molestias in aliquam dignissimos sint recusandae ab architecto voluptatem qui mollitia quae sed velit et corporis odit numquam nesciunt quis et et laudantium laboriosam quasi iure animi sit fugit temporibus dolorem alias reiciendis quibusdam nobis quaerat et quam aspernatur ullam laboriosam nesciunt nemo aut tempora consequatur rerum architecto quam maiores itaque necessitatibus molestias quisquam voluptas ut deleniti dolor reprehenderit aut voluptate aut voluptatem porro qui enim beatae minus aperiam qui accusamus cumque aspernatur est dignissimos illum alias quaerat ut earum qui expedita aut placeat hic ut repudiandae earum deleniti ut debitis autem tempora molestiae ea nostrum recusandae aliquid dignissimos qui est ut error laboriosam accusantium enim qui exercitationem illum commodi est quia sunt sit quia dolorem magni repudiandae ratione doloremque blanditiis reiciendis rerum qui fugit repudiandae debitis corrupti omnis maiores vel perspiciatis aliquid vero praesentium et qui ipsam non aliquam dolor incidunt quae eaque nostrum sit doloremque corrupti et nemo eius atque eos enim laborum ea et qui quia quia magni aut odit alias ullam quasi libero quisquam et aut architecto magni sit necessitatibus sint iusto omnis nisi atque voluptas animi natus laborum quia veritatis qui maxime itaque consequatur sapiente quas architecto rerum minus totam est non id quam repellat qui est animi ut omnis consectetur perferendis modi et vel et accusamus similique corporis ea sed est eveniet totam et sunt hic est consequatur repudiandae natus doloribus voluptas recusandae est nisi veniam esse itaque vitae molestiae perferendis fuga dicta nemo cum velit eos at maiores architecto et ducimus consequatur ut aliquid voluptatem nostrum quas exercitationem sed sed atque dolorem vel qui at est in esse et voluptate nemo necessitatibus sunt quia ut accusantium qui odit ex est et autem ex rerum quae sit quasi sit ducimus ipsa est dolores esse pariatur doloribus voluptates quam quaerat et quo accusantium rerum laudantium doloribus voluptatem nulla architecto quibusdam optio non earum a in ipsam adipisci ab aut laboriosam natus alias recusandae quia iure enim expedita in dolorem sint ab rem quia perferendis id soluta voluptatum est modi repudiandae incidunt exercitationem autem fugit itaque voluptatem doloribus aut reprehenderit unde repudiandae quasi aliquam ut impedit dolores in inventore odit deleniti voluptate perferendis quasi cum cumque eligendi corrupti ex quibusdam nulla ut modi modi omnis perferendis numquam qui sit dolorum ipsa sed vel fugiat molestiae architecto ut et voluptatem provident explicabo non autem blanditiis officiis qui occaecati qui in dolor illo voluptas dolore voluptatibus hic sapiente quis quaerat corrupti sequi dolorem illo odio dolore et iusto in sit in aliquam dicta esse sunt a eaque magnam quasi minus quasi a quidem est et excepturi et id nisi dolore ut et laboriosam quasi perspiciatis vitae expedita id quos reiciendis quod est qui numquam hic veniam incidunt qui dolorem aut iure nisi necessitatibus vel quia laudantium et cumque quas tempore totam ex suscipit sunt nulla eos at iusto saepe amet ad unde autem facere ullam nulla sed quidem tempora similique pariatur error ad est ullam voluptatum repudiandae quis aut aut dolorem odit commodi sequi culpa inventore doloribus voluptas molestiae sed aliquam molestias atque nulla animi modi eum ipsam magnam eligendi animi ducimus maxime eius totam et ex eius quis unde corrupti neque sequi eum quia impedit consequatur magni consequatur dolor officia quis praesentium quia veniam earum porro dolores quis quae fuga amet sit enim tenetur vero aut pariatur repellat voluptas consequatur perferendis eum odit vel adipisci explicabo dicta sit enim perferendis minus velit necessitatibus magni deserunt perspiciatis aut quae amet cumque voluptatibus earum doloremque neque esse maiores sed voluptates id magnam ipsa incidunt repellat officiis dolorem nulla mollitia et placeat perspiciatis sed enim harum quis ut nisi facilis architecto nobis et natus fuga dignissimos dignissimos adipisci quisquam molestias ex placeat sint magnam non autem laborum autem nihil quia est architecto tempora earum odit quos hic repellat beatae repudiandae suscipit numquam sapiente maxime laboriosam quia numquam et ea fugit numquam voluptatum sit dicta eum omnis recusandae nobis esse maiores architecto magnam rerum alias et et excepturi cupiditate autem et aut aspernatur reiciendis excepturi iusto sit natus dolores voluptatibus id numquam dolorum provident minima eligendi eum fuga nulla non enim iusto ullam id eum ratione dolores saepe beatae atque voluptatum quis earum perferendis aut accusantium omnis est quibusdam ipsum est voluptas provident.', 1, '2023-06-13 10:57:18', '2023-06-13 10:57:18');
INSERT INTO `pages` (`id`, `company_id`, `page`, `title`, `description`, `status`, `created_at`, `updated_at`) VALUES
(8, 1, 'about_us', 'About Us', 'Deleniti magnam dignissimos similique a dolorem magni culpa vero voluptatem quia nostrum officia itaque velit reiciendis corporis quia officia labore odit maiores dolor aspernatur eum beatae alias sed et tempore dignissimos nesciunt iusto iste facere tenetur quod adipisci natus sint cumque quia cupiditate vitae rerum velit rerum quibusdam consequatur sed sequi aut qui incidunt qui repudiandae mollitia tenetur fuga inventore assumenda qui vitae molestiae consequatur aut et libero similique quidem eligendi vero mollitia dolores quos aut dolores molestias repellat quod tenetur voluptas impedit illo tempora voluptatem enim nulla voluptate qui est quo temporibus aperiam blanditiis commodi et et ut id quisquam ut suscipit cumque atque voluptas veritatis aut eligendi atque ut sunt tempora consequatur et soluta maxime nesciunt molestias est quam atque doloremque in quia aut est quasi qui minima modi explicabo sunt sit ipsa sit ipsum ipsum et quos beatae molestiae voluptas aliquid distinctio aut earum laborum libero omnis dolor voluptatem nobis aut ut ullam voluptatem labore magnam veniam voluptatum blanditiis eum unde laudantium atque aperiam a perspiciatis excepturi aperiam in quo ea ut sequi iste cumque illo iste natus rerum velit labore eum odit non eum voluptate voluptas expedita cupiditate a dolorem nulla rerum facilis illum officiis repellendus sed quis officiis rerum inventore molestias voluptatem expedita quia enim quo neque labore architecto quos vel in omnis saepe optio et et et nobis odio id suscipit vero nisi maxime ab magni est quos voluptatem adipisci illum quaerat delectus explicabo est laboriosam pariatur qui deleniti error aut aliquid et molestias animi facilis et perspiciatis ut ab incidunt incidunt maxime vel deleniti impedit voluptas labore et delectus id ipsam deleniti maiores excepturi esse aut iure ipsam vero officia fuga repellat molestias dolorem molestiae laboriosam repellendus nemo qui pariatur libero nisi recusandae aspernatur neque dolorum voluptatem magni quo quia sequi distinctio itaque cupiditate reiciendis ea quisquam nam ut vero ut non velit eveniet fuga voluptatibus molestias velit tenetur eos ex quam voluptatibus officiis dolorem non sit dolorem temporibus accusamus magni corrupti quia a saepe qui nam rerum culpa dicta quia et veniam cupiditate ut maiores aliquid eaque odio sint quia tempore ut nemo doloremque omnis expedita qui molestias deserunt repudiandae esse beatae et est eum praesentium dolor omnis cum laboriosam ipsa sit eos id sint minima alias molestiae sint voluptate exercitationem excepturi molestiae accusamus quia minima enim sunt nulla accusantium dolor voluptas nostrum et velit veritatis sunt cupiditate possimus quibusdam itaque repellendus eos officiis ipsum iusto qui cupiditate repellendus quod unde accusamus voluptatem sunt soluta eius molestiae neque ipsa molestiae dicta dolor placeat non sunt quidem molestiae aperiam sunt suscipit placeat ut sapiente molestiae suscipit velit aliquam dolores dolorem ex beatae ut aliquid quae repudiandae consequatur laudantium minima ut voluptatem dolorum iusto ea explicabo suscipit et at voluptatem autem mollitia fugiat modi sequi eum reiciendis aut quam suscipit ut aut cupiditate non non dolores dolorem tempore ut dolorem ex fugit est fugiat nesciunt fugit corrupti consequatur ut sit aliquid expedita illum quis quos necessitatibus voluptatem hic dolorum autem aut laborum quam fugiat veritatis mollitia voluptatem culpa ut consequuntur perferendis rerum sit nihil rerum voluptatem voluptatem sit autem hic omnis totam inventore incidunt laborum doloribus cumque esse consequuntur sed tempora vel dolor quisquam qui quaerat voluptas architecto sunt saepe at assumenda quisquam facere et dolorem accusamus quia aliquid dignissimos quis adipisci veniam nemo aut aperiam eum qui molestias voluptates ipsam illum quis accusamus qui illum illum illum possimus odit eius officiis perspiciatis quis soluta ad voluptatem odio sint nulla eum consectetur ut voluptatem veritatis fuga aut iusto repudiandae tempore qui qui sed molestias in aliquam dignissimos sint recusandae ab architecto voluptatem qui mollitia quae sed velit et corporis odit numquam nesciunt quis et et laudantium laboriosam quasi iure animi sit fugit temporibus dolorem alias reiciendis quibusdam nobis quaerat et quam aspernatur ullam laboriosam nesciunt nemo aut tempora consequatur rerum architecto quam maiores itaque necessitatibus molestias quisquam voluptas ut deleniti dolor reprehenderit aut voluptate aut voluptatem porro qui enim beatae minus aperiam qui accusamus cumque aspernatur est dignissimos illum alias quaerat ut earum qui expedita aut placeat hic ut repudiandae earum deleniti ut debitis autem tempora molestiae ea nostrum recusandae aliquid dignissimos qui est ut error laboriosam accusantium enim qui exercitationem illum commodi est quia sunt sit quia dolorem magni repudiandae ratione doloremque blanditiis reiciendis rerum qui fugit repudiandae debitis corrupti omnis maiores vel perspiciatis aliquid vero praesentium et qui ipsam non aliquam dolor incidunt quae eaque nostrum sit doloremque corrupti et nemo eius atque eos enim laborum ea et qui quia quia magni aut odit alias ullam quasi libero quisquam et aut architecto magni sit necessitatibus sint iusto omnis nisi atque voluptas animi natus laborum quia veritatis qui maxime itaque consequatur sapiente quas architecto rerum minus totam est non id quam repellat qui est animi ut omnis consectetur perferendis modi et vel et accusamus similique corporis ea sed est eveniet totam et sunt hic est consequatur repudiandae natus doloribus voluptas recusandae est nisi veniam esse itaque vitae molestiae perferendis fuga dicta nemo cum velit eos at maiores architecto et ducimus consequatur ut aliquid voluptatem nostrum quas exercitationem sed sed atque dolorem vel qui at est in esse et voluptate nemo necessitatibus sunt quia ut accusantium qui odit ex est et autem ex rerum quae sit quasi sit ducimus ipsa est dolores esse pariatur doloribus voluptates quam quaerat et quo accusantium rerum laudantium doloribus voluptatem nulla architecto quibusdam optio non earum a in ipsam adipisci ab aut laboriosam natus alias recusandae quia iure enim expedita in dolorem sint ab rem quia perferendis id soluta voluptatum est modi repudiandae incidunt exercitationem autem fugit itaque voluptatem doloribus aut reprehenderit unde repudiandae quasi aliquam ut impedit dolores in inventore odit deleniti voluptate perferendis quasi cum cumque eligendi corrupti ex quibusdam nulla ut modi modi omnis perferendis numquam qui sit dolorum ipsa sed vel fugiat molestiae architecto ut et voluptatem provident explicabo non autem blanditiis officiis qui occaecati qui in dolor illo voluptas dolore voluptatibus hic sapiente quis quaerat corrupti sequi dolorem illo odio dolore et iusto in sit in aliquam dicta esse sunt a eaque magnam quasi minus quasi a quidem est et excepturi et id nisi dolore ut et laboriosam quasi perspiciatis vitae expedita id quos reiciendis quod est qui numquam hic veniam incidunt qui dolorem aut iure nisi necessitatibus vel quia laudantium et cumque quas tempore totam ex suscipit sunt nulla eos at iusto saepe amet ad unde autem facere ullam nulla sed quidem tempora similique pariatur error ad est ullam voluptatum repudiandae quis aut aut dolorem odit commodi sequi culpa inventore doloribus voluptas molestiae sed aliquam molestias atque nulla animi modi eum ipsam magnam eligendi animi ducimus maxime eius totam et ex eius quis unde corrupti neque sequi eum quia impedit consequatur magni consequatur dolor officia quis praesentium quia veniam earum porro dolores quis quae fuga amet sit enim tenetur vero aut pariatur repellat voluptas consequatur perferendis eum odit vel adipisci explicabo dicta sit enim perferendis minus velit necessitatibus magni deserunt perspiciatis aut quae amet cumque voluptatibus earum doloremque neque esse maiores sed voluptates id magnam ipsa incidunt repellat officiis dolorem nulla mollitia et placeat perspiciatis sed enim harum quis ut nisi facilis architecto nobis et natus fuga dignissimos dignissimos adipisci quisquam molestias ex placeat sint magnam non autem laborum autem nihil quia est architecto tempora earum odit quos hic repellat beatae repudiandae suscipit numquam sapiente maxime laboriosam quia numquam et ea fugit numquam voluptatum sit dicta eum omnis recusandae nobis esse maiores architecto magnam rerum alias et et excepturi cupiditate autem et aut aspernatur reiciendis excepturi iusto sit natus dolores voluptatibus id numquam dolorum provident minima eligendi eum fuga nulla non enim iusto ullam id eum ratione dolores saepe beatae atque voluptatum quis earum perferendis aut accusantium omnis est quibusdam ipsum est voluptas provident.', 1, '2023-06-13 10:57:18', '2023-06-13 10:57:18'),
(9, 1, 'faq', 'Have Question', 'Take a look at the most commonly asked questions.', 1, '2023-06-13 10:57:18', '2023-06-13 10:57:18'),
(10, 1, 'contact', 'Contact Us', 'Take a look at the most commonly asked questions.', 1, '2023-06-13 10:57:18', '2023-06-13 10:57:18');

-- --------------------------------------------------------

--
-- Table structure for table `parcels`
--

CREATE TABLE `parcels` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `merchant_id` bigint(20) UNSIGNED NOT NULL,
  `merchant_shop_id` bigint(20) UNSIGNED DEFAULT NULL,
  `pickup_address` longtext DEFAULT NULL,
  `pickup_phone` varchar(191) DEFAULT NULL,
  `pickup_lat` varchar(191) DEFAULT NULL,
  `pickup_long` varchar(191) DEFAULT NULL,
  `customer_lat` varchar(191) DEFAULT NULL,
  `customer_long` varchar(191) DEFAULT NULL,
  `priority_type_id` varchar(191) DEFAULT NULL,
  `customer_name` varchar(191) DEFAULT NULL,
  `customer_phone` varchar(191) DEFAULT NULL,
  `customer_address` longtext DEFAULT NULL,
  `invoice_no` varchar(191) DEFAULT NULL,
  `category_id` tinyint(3) UNSIGNED DEFAULT NULL,
  `weight` bigint(20) DEFAULT 0,
  `delivery_type_id` tinyint(3) UNSIGNED DEFAULT NULL,
  `packaging_id` bigint(20) DEFAULT NULL,
  `first_hub_id` bigint(20) UNSIGNED DEFAULT NULL,
  `hub_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transfer_hub_id` bigint(20) UNSIGNED DEFAULT NULL,
  `cash_collection` decimal(13,2) DEFAULT NULL,
  `old_cash_collection` decimal(13,2) DEFAULT NULL,
  `selling_price` decimal(13,2) DEFAULT NULL,
  `liquid_fragile_amount` decimal(13,2) DEFAULT NULL,
  `packaging_amount` decimal(13,2) DEFAULT NULL,
  `delivery_charge` decimal(13,2) DEFAULT NULL,
  `cod_charge` bigint(20) DEFAULT NULL,
  `cod_amount` decimal(13,2) DEFAULT NULL,
  `vat` bigint(20) DEFAULT NULL,
  `vat_amount` decimal(13,2) DEFAULT NULL,
  `total_delivery_amount` decimal(13,2) DEFAULT NULL,
  `current_payable` decimal(13,2) DEFAULT NULL,
  `tracking_id` varchar(191) DEFAULT NULL,
  `note` longtext DEFAULT NULL,
  `partial_delivered` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'no=0,yes=1',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT 'pending             = 1,\n                 picup_assign        = 2,\n                 received_warehouse  = 3,\n                 delivery_man_assign = 4,\n                 deliver             = 5,\n                 delivered           = 6,\n                 return_warehouse    = 7,\n                 assign_merchant     = 8,\n                 returned_merchant   = 9',
  `parcel_bank` varchar(191) DEFAULT NULL,
  `pickup_date` date DEFAULT NULL,
  `delivery_date` date DEFAULT NULL,
  `return_charges` decimal(13,2) DEFAULT NULL COMMENT 'received by merchant return charges',
  `return_to_courier` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'no=0,yes=1',
  `invoice_id` bigint(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `parcel_events`
--

CREATE TABLE `parcel_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `parcel_id` bigint(20) UNSIGNED NOT NULL,
  `delivery_man_id` bigint(20) UNSIGNED DEFAULT NULL,
  `pickup_man_id` bigint(20) UNSIGNED DEFAULT NULL,
  `hub_id` bigint(20) UNSIGNED DEFAULT NULL,
  `transfer_delivery_man_id` bigint(20) UNSIGNED DEFAULT NULL,
  `note` text DEFAULT NULL,
  `parcel_status` tinyint(4) DEFAULT NULL,
  `delivery_lat` varchar(191) DEFAULT NULL,
  `delivery_long` varchar(191) DEFAULT NULL,
  `signature_image` longtext DEFAULT NULL,
  `delivered_image` longtext DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `parcel_logs`
--

CREATE TABLE `parcel_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `hub_id` bigint(20) UNSIGNED DEFAULT NULL,
  `delivery_man_id` bigint(20) UNSIGNED DEFAULT NULL,
  `parcel_id` bigint(20) UNSIGNED DEFAULT NULL,
  `pickup_address` longtext DEFAULT NULL,
  `pickup_phone` varchar(191) DEFAULT NULL,
  `customer_name` varchar(191) DEFAULT NULL,
  `customer_phone` varchar(191) DEFAULT NULL,
  `customer_address` longtext DEFAULT NULL,
  `invoice_no` varchar(191) DEFAULT NULL,
  `cash_collection` decimal(13,2) DEFAULT NULL,
  `selling_price` decimal(13,2) DEFAULT NULL,
  `total_delivery_amount` decimal(13,2) DEFAULT NULL,
  `current_payable` decimal(13,2) DEFAULT NULL,
  `note` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `partners`
--

CREATE TABLE `partners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `image_id` bigint(20) UNSIGNED DEFAULT NULL,
  `link` varchar(191) DEFAULT NULL,
  `position` varchar(191) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1= Active, 0= Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `partners`
--

INSERT INTO `partners` (`id`, `company_id`, `name`, `image_id`, `link`, `position`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 'Welch-Osinski', 20, '#', '1', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 2, 'Boyle-Friesen', 21, '#', '2', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 2, 'Schuppe-Ward', 22, '#', '3', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 2, 'Bins Ltd', 23, '#', '4', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 2, 'Bogisich-Little', 24, '#', '5', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, 2, 'Hahn-Sipes', 25, '#', '6', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(7, 2, 'Leannon-Denesik', 26, '#', '7', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(8, 2, 'Fahey PLC', 27, '#', '8', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(9, 2, 'Keeling Group', 28, '#', '9', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(10, 2, 'Heller Inc', 29, '#', '10', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(11, 2, 'Lesch Ltd', 30, '#', '11', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(12, 2, 'Marks and Sons', 31, '#', '12', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(13, 1, 'Zulauf, Weissnat and Franecki', 42, '#', '1', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(14, 1, 'Feil-Trantow', 43, '#', '2', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(15, 1, 'Crist, Torphy and Rosenbaum', 44, '#', '3', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(16, 1, 'Pouros, Lockman and Gorczany', 45, '#', '4', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(17, 1, 'Breitenberg-Schumm', 46, '#', '5', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(18, 1, 'Cartwright, Kunze and Green', 47, '#', '6', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(19, 1, 'Satterfield, Hoppe and Heller', 48, '#', '7', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(20, 1, 'Harvey and Sons', 49, '#', '8', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(21, 1, 'Frami-Ledner', 50, '#', '9', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(22, 1, 'Weber PLC', 51, '#', '10', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(23, 1, 'Heidenreich, Rogahn and Altenwerth', 52, '#', '11', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(24, 1, 'Runolfsson, Harris and Schamberger', 53, '#', '12', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `merchant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `amount` decimal(16,2) DEFAULT NULL,
  `merchant_account` tinyint(4) DEFAULT NULL,
  `transaction_id` varchar(191) DEFAULT NULL,
  `from_account` bigint(20) UNSIGNED DEFAULT NULL,
  `reference_file` bigint(20) UNSIGNED DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL COMMENT '1=admin,2=merchant',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 3 COMMENT '1= Reject,2=Approved , 3= Pending,4=Process, ',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_accounts`
--

CREATE TABLE `payment_accounts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `payment_method` varchar(191) DEFAULT NULL,
  `bank_name` varchar(191) DEFAULT NULL,
  `holder_name` varchar(191) DEFAULT NULL,
  `account_no` varchar(191) DEFAULT NULL,
  `branch_name` varchar(191) DEFAULT NULL,
  `routing_no` varchar(191) DEFAULT NULL,
  `mobile_company` varchar(191) DEFAULT NULL,
  `mobile_no` varchar(191) DEFAULT NULL,
  `account_type` varchar(191) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attribute` varchar(191) DEFAULT NULL,
  `keywords` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `attribute`, `keywords`, `created_at`, `updated_at`) VALUES
(1, 'dashboard', '{\"read\":\"dashboard_read\",\"calendar\":\"calendar_read\",\"total_Parcel\":\"total_parcel\",\"total_user\":\"total_user\",\"total_merchant\":\"total_merchant\",\"total_delivery_man\":\"total_delivery_man\",\"total_hubs\":\"total_hubs\",\"total_accounts\":\"total_accounts\",\"total_parcels_pending\":\"total_parcels_pending\",\"total_pickup_assigned\":\"total_pickup_assigned\",\"total_received_warehouse\":\"total_received_warehouse\",\"total_deliveryman_assigned\":\"total_deliveryman_assigned\",\"total_partial_deliverd\":\"total_partial_deliverd\",\"total_parcels_deliverd\":\"total_parcels_deliverd\",\"recent_accounts\":\"recent_accounts\",\"recent_salary\":\"recent_salary\",\"recent_hub\":\"recent_hub\",\"all_statements\":\"all_statements\",\"income_expense_charts\":\"income_expense_charts\",\"merchant_revenue_charts\":\"merchant_revenue_charts\",\"deliveryman_revenue_charts\":\"deliveryman_revenue_charts\",\"courier_revenue_charts\":\"courier_revenue_charts\",\"recent_parcels\":\"recent_parcels\",\"bank_transaction\":\"bank_transaction\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 'logs', '{\"read\":\"log_read\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 'hubs', '{\"read\":\"hub_read\",\"create\":\"hub_create\",\"update\":\"hub_update\",\"delete\":\"hub_delete\",\"incharge_read\":\"hub_incharge_read\",\"incharge_create\":\"hub_incharge_create\",\"incharge_update\":\"hub_incharge_update\",\"incharge_delete\":\"hub_incharge_delete\",\"incharge_assigned\":\"hub_incharge_assigned\",\"view\":\"hub_view\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 'accounts', '{\"read\":\"account_read\",\"create\":\"account_create\",\"update\":\"account_update\",\"delete\":\"account_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 'income', '{\"read\":\"income_read\",\"create\":\"income_create\",\"update\":\"income_update\",\"delete\":\"income_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, 'expense', '{\"read\":\"expense_read\",\"create\":\"expense_create\",\"update\":\"expense_update\",\"delete\":\"expense_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(7, 'todo', '{\"read\":\"todo_read\",\"create\":\"todo_create\",\"update\":\"todo_update\",\"delete\":\"todo_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(8, 'fund_transfer', '{\"read\":\"fund_transfer_read\",\"create\":\"fund_transfer_create\",\"update\":\"fund_transfer_update\",\"delete\":\"fund_transfer_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(9, 'roles', '{\"read\":\"role_read\",\"create\":\"role_create\",\"update\":\"role_update\",\"delete\":\"role_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(10, 'designations', '{\"read\":\"designation_read\",\"create\":\"designation_create\",\"update\":\"designation_update\",\"delete\":\"designation_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(11, 'departments', '{\"read\":\"department_read\",\"create\":\"department_create\",\"update\":\"department_update\",\"delete\":\"department_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(12, 'users', '{\"read\":\"user_read\",\"create\":\"user_create\",\"update\":\"user_update\",\"delete\":\"user_delete\",\"permission_update\":\"permission_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(13, 'merchant', '{\"read\":\"merchant_read\",\"create\":\"merchant_create\",\"update\":\"merchant_update\",\"delete\":\"merchant_delete\",\"view\":\"merchant_view\",\"delivery_charge_read\":\"merchant_delivery_charge_read\",\"delivery_charge_create\":\"merchant_delivery_charge_create\",\"delivery_charge_update\":\"merchant_delivery_charge_update\",\"delivery_charge_delete\":\"merchant_delivery_charge_delete\",\"shop_read\":\"merchant_shop_read\",\"shop_create\":\"merchant_shop_create\",\"shop_update\":\"merchant_shop_update\",\"shop_delete\":\"merchant_shop_delete\",\"payment_read\":\"merchant_payment_read\",\"payment_create\":\"merchant_payment_create\",\"payment_update\":\"merchant_payment_update\",\"payment_delete\":\"merchant_payment_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(14, 'payments', '{\"read\":\"payment_read\",\"create\":\"payment_create\",\"update\":\"payment_update\",\"delete\":\"payment_delete\",\"reject\":\"payment_reject\",\"process\":\"payment_process\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(15, 'hub_payments', '{\"read\":\"hub_payment_read\",\"create\":\"hub_payment_create\",\"update\":\"hub_payment_update\",\"delete\":\"hub_payment_delete\",\"reject\":\"hub_payment_reject\",\"process\":\"hub_payment_process\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(16, 'hub_payments_request', '{\"read\":\"hub_payment_request_read\",\"create\":\"hub_payment_request_create\",\"update\":\"hub_payment_request_update\",\"delete\":\"hub_payment_request_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(17, 'liquid_fragile', '{\"read\":\"liquid_fragile_read\",\"update\":\"liquid_fragile_update\",\"status_change\":\"liquid_status_change\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(18, 'sms_settings', '{\"read\":\"sms_settings_read\",\"create\":\"sms_settings_create\",\"update\":\"sms_settings_update\",\"delete\":\"sms_settings_delete\",\"status_change\":\"sms_settings_status_change\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(19, 'sms_send_settings', '{\"read\":\"sms_send_settings_read\",\"create\":\"sms_send_settings_create\",\"update\":\"sms_send_settings_update\",\"delete\":\"sms_send_settings_delete\",\"status_change\":\"sms_send_settings_status_change\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(20, 'general_settings', '{\"read\":\"general_settings_read\",\"update\":\"general_settings_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(21, 'notification_settings', '{\"read\":\"notification_settings_read\",\"update\":\"notification_settings_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(22, 'push_notification', '{\"read\":\"push_notification_read\",\"create\":\"push_notification_create\",\"update\":\"push_notification_update\",\"delete\":\"push_notification_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(23, 'parcel', '{\"read\":\"parcel_read\",\"create\":\"parcel_create\",\"update\":\"parcel_update\",\"delete\":\"parcel_delete\",\"status_update\":\"parcel_status_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(24, 'delivery_man', '{\"read\":\"delivery_man_read\",\"create\":\"delivery_man_create\",\"update\":\"delivery_man_update\",\"delete\":\"delivery_man_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(25, 'delivery_category', '{\"read\":\"delivery_category_read\",\"create\":\"delivery_category_create\",\"update\":\"delivery_category_update\",\"delete\":\"delivery_category_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(26, 'delivery_charge', '{\"read\":\"delivery_charge_read\",\"create\":\"delivery_charge_create\",\"update\":\"delivery_charge_update\",\"delete\":\"delivery_charge_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(27, 'delivery_type', '{\"read\":\"delivery_type_read\",\"status_change\":\"delivery_type_status_change\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(28, 'packaging', '{\"read\":\"packaging_read\",\"create\":\"packaging_create\",\"update\":\"packaging_update\",\"delete\":\"packaging_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(29, 'category', '{\"read\":\"category_read\",\"create\":\"category_create\",\"update\":\"category_update\",\"delete\":\"category_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(30, 'account_heads', '{\"read\":\"account_heads_read\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(31, 'salary', '{\"read\":\"salary_read\",\"create\":\"salary_create\",\"update\":\"salary_update\",\"delete\":\"salary_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(32, 'support', '{\"read\":\"support_read\",\"create\":\"support_create\",\"update\":\"support_update\",\"delete\":\"support_delete\",\"reply\":\"support_reply\",\"status_update\":\"support_status_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(33, 'asset_category', '{\"read\":\"asset_category_read\",\"create\":\"asset_category_create\",\"update\":\"asset_category_update\",\"delete\":\"asset_category_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(34, 'assets', '{\"read\":\"assets_read\",\"create\":\"assets_create\",\"update\":\"assets_update\",\"delete\":\"assets_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(35, 'news_offer', '{\"read\":\"news_offer_read\",\"create\":\"news_offer_create\",\"update\":\"news_offer_update\",\"delete\":\"news_offer_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(36, 'bank_transaction', '{\"read\":\"bank_transaction_read\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(37, 'cash_received_from_delivery_man', '{\"read\":\"cash_received_from_delivery_man_read\",\"create\":\"cash_received_from_delivery_man_create\",\"update\":\"cash_received_from_delivery_man_update\",\"delete\":\"cash_received_from_delivery_man_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(38, 'reports', '{\"parcel_status_reports\":\"parcel_status_reports\",\"parcel_wise_profit\":\"parcel_wise_profit\",\"parcel_total_summery\":\"parcel_total_summery\",\"salary_reports\":\"salary_reports\",\"merchant_hub_deliveryman\":\"merchant_hub_deliveryman\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(39, 'salary_generate', '{\"read\":\"salary_generate_read\",\"create\":\"salary_generate_create\",\"update\":\"salary_generate_update\",\"delete\":\"salary_generate_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(40, 'fraud', '{\"read\":\"fraud_read\",\"create\":\"fraud_create\",\"update\":\"fraud_update\",\"delete\":\"fraud_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(41, 'subscribe', '{\"read\":\"subscribe_read\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(42, 'subscription', '{\"read\":\"subscription_read\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(43, 'pickup_request', '{\"regular\":\"pickup_request_regular\",\"express\":\"pickup_request_express\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(44, 'invoice', '{\"read\":\"invoice_read\",\"status_update\":\"invoice_status_update\",\"paid_invoice_read\":\"paid_invoice_read\",\"invoice_generate\":\"invoice_generate_menually\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(45, 'social_login_settings', '{\"read\":\"social_login_settings_read\",\"update\":\"social_login_settings_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(46, 'payout_setup_settings', '{\"read\":\"payout_setup_settings_read\",\"update\":\"payout_setup_settings_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(47, 'online_payment', '{\"read\":\"online_payment_read\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(48, 'payout', '{\"read\":\"payout_read\",\"create\":\"payout_create\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(49, 'social_link', '{\"read\":\"social_link_read\",\"create\":\"social_link_create\",\"update\":\"social_link_update\",\"delete\":\"social_link_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(50, 'services', '{\"read\":\"service_read\",\"create\":\"service_create\",\"update\":\"service_update\",\"delete\":\"service_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(51, 'why_courier', '{\"read\":\"why_courier_read\",\"create\":\"why_courier_create\",\"update\":\"why_courier_update\",\"delete\":\"why_courier_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(52, 'faq', '{\"read\":\"faq_read\",\"create\":\"faq_create\",\"update\":\"faq_update\",\"delete\":\"faq_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(53, 'partner', '{\"read\":\"partner_read\",\"create\":\"partner_create\",\"update\":\"partner_update\",\"delete\":\"partner_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(54, 'blogs', '{\"read\":\"blogs_read\",\"create\":\"blogs_create\",\"update\":\"blogs_update\",\"delete\":\"blogs_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(55, 'pages', '{\"read\":\"pages_read\",\"update\":\"pages_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(56, 'sections', '{\"read\":\"section_read\",\"update\":\"section_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(57, 'wallet_request', '{\"read\":\"wallet_request_read\",\"create\":\"wallet_request_create\",\"delete\":\"wallet_request_delete\",\"approve\":\"wallet_request_approve\",\"reject\":\"wallet_request_reject\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(191) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `expires_at` varchar(191) DEFAULT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pickup_requests`
--

CREATE TABLE `pickup_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `request_type` varchar(191) DEFAULT NULL COMMENT 'regular = 1,',
  `merchant_id` bigint(20) UNSIGNED NOT NULL,
  `address` text DEFAULT NULL,
  `note` longtext DEFAULT NULL,
  `parcel_quantity` bigint(20) NOT NULL DEFAULT 0,
  `name` varchar(191) DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `cod_amount` decimal(16,2) DEFAULT 0.00,
  `invoice` varchar(191) DEFAULT NULL,
  `weight` bigint(20) DEFAULT 0,
  `exchange` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'yes = 1, no = 0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `plans`
--

CREATE TABLE `plans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `parcel_count` bigint(20) NOT NULL DEFAULT 0,
  `deliveryman_count` bigint(20) NOT NULL DEFAULT 0,
  `days_count` bigint(20) NOT NULL DEFAULT 0,
  `price` decimal(22,2) NOT NULL DEFAULT 0.00,
  `description` longtext DEFAULT NULL,
  `position` bigint(20) NOT NULL DEFAULT 0,
  `modules` longtext DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1 = Active, 0 = Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plans`
--

INSERT INTO `plans` (`id`, `name`, `parcel_count`, `deliveryman_count`, `days_count`, `price`, `description`, `position`, `modules`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Free trial', 3, 3, 7, 0.00, 'Gryphon, and the cool fountains. CHAPTER VIII.', 1, '[\"dashboard\",\"logs\",\"hubs\",\"accounts\",\"income\",\"expense\",\"todo\",\"fund_transfer\",\"roles\",\"designations\",\"departments\",\"merchant\",\"hub_payments_request\",\"liquid_fragile\",\"sms_settings\",\"sms_send_settings\",\"general_settings\",\"notification_settings\",\"push_notification\",\"parcel\",\"delivery_type\",\"category\",\"support\",\"asset_category\",\"assets\",\"news_offer\",\"bank_transaction\",\"cash_received_from_delivery_man\",\"reports\",\"salary_generate\",\"fraud\",\"subscribe\",\"subscription\",\"pickup_request\",\"invoice\",\"social_login_settings\",\"payout_setup_settings\",\"online_payment\",\"payout\",\"social_link\",\"services\",\"why_courier\",\"faq\",\"partner\",\"blogs\",\"pages\",\"sections\",\"wallet_request\"]', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 'Basic', 13, 0, 38, 184.00, 'Five! Always lay the blame on others!\' \'YOU\'D better not talk!\' said Five. \'I heard the Rabbit.', 2, '[\"dashboard\",\"logs\",\"hubs\",\"accounts\",\"income\",\"expense\",\"todo\",\"fund_transfer\",\"roles\",\"designations\",\"departments\",\"merchant\",\"hub_payments\",\"hub_payments_request\",\"liquid_fragile\",\"sms_settings\",\"sms_send_settings\",\"general_settings\",\"notification_settings\",\"push_notification\",\"parcel\",\"delivery_man\",\"delivery_category\",\"delivery_charge\",\"delivery_type\",\"category\",\"support\",\"asset_category\",\"assets\",\"news_offer\",\"bank_transaction\",\"cash_received_from_delivery_man\",\"reports\",\"salary_generate\",\"fraud\",\"subscribe\",\"subscription\",\"pickup_request\",\"invoice\",\"social_login_settings\",\"payout_setup_settings\",\"online_payment\",\"payout\",\"social_link\",\"services\",\"why_courier\",\"faq\",\"partner\",\"blogs\",\"pages\",\"sections\",\"wallet_request\"]', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 'Pro', 20, 0, 40, 134.00, 'She went in without knocking, and hurried upstairs, in great fear lest she should meet the real.', 3, '[\"dashboard\",\"logs\",\"hubs\",\"accounts\",\"income\",\"expense\",\"todo\",\"fund_transfer\",\"roles\",\"designations\",\"departments\",\"users\",\"merchant\",\"payments\",\"hub_payments\",\"hub_payments_request\",\"liquid_fragile\",\"sms_settings\",\"sms_send_settings\",\"general_settings\",\"notification_settings\",\"push_notification\",\"parcel\",\"delivery_man\",\"delivery_category\",\"delivery_charge\",\"delivery_type\",\"packaging\",\"category\",\"account_heads\",\"salary\",\"support\",\"asset_category\",\"assets\",\"news_offer\",\"bank_transaction\",\"cash_received_from_delivery_man\",\"reports\",\"salary_generate\",\"fraud\",\"subscribe\",\"subscription\",\"pickup_request\",\"invoice\",\"social_login_settings\",\"payout_setup_settings\",\"online_payment\",\"payout\",\"social_link\",\"services\",\"why_courier\",\"faq\",\"partner\",\"blogs\",\"pages\",\"sections\",\"wallet_request\"]', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `push_notifications`
--

CREATE TABLE `push_notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(191) NOT NULL,
  `description` longtext NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `merchant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` varchar(191) DEFAULT NULL,
  `image_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `slug` varchar(191) DEFAULT NULL,
  `permissions` text DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `company_id`, `name`, `slug`, `permissions`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Super Admin', 'super-admin', '[\"dashboard_read\",\"general_settings_read\",\"general_settings_update\",\"database_backup_read\",\"role_read\",\"role_create\",\"role_update\",\"role_delete\",\"designation_read\",\"designation_create\",\"designation_update\",\"designation_delete\",\"department_read\",\"department_create\",\"department_update\",\"department_delete\",\"user_read\",\"user_create\",\"user_update\",\"user_delete\",\"permission_update\",\"company_read\",\"company_create\",\"company_update\",\"company_delete\",\"company_subscribe\",\"plans_read\",\"plans_create\",\"plans_update\",\"plans_delete\",\"support_read\",\"support_create\",\"support_update\",\"support_delete\",\"support_reply\",\"support_status_update\",\"sms_settings_read\",\"sms_settings_update\",\"sms_settings_status_change\",\"currency_read\",\"currency_create\",\"currency_update\",\"currency_delete\",\"subscribe_read\",\"payout_setup_settings_read\",\"payout_setup_settings_update\",\"social_link_read\",\"social_link_create\",\"social_link_update\",\"social_link_delete\",\"why_courier_read\",\"why_courier_create\",\"why_courier_update\",\"why_courier_delete\",\"faq_read\",\"faq_create\",\"faq_update\",\"faq_delete\",\"partner_read\",\"partner_create\",\"partner_update\",\"partner_delete\",\"blogs_read\",\"blogs_create\",\"blogs_update\",\"blogs_delete\",\"pages_read\",\"pages_update\",\"section_read\",\"section_update\"]', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 2, 'Admin', 'admin', '[\"dashboard_read\",\"calendar_read\",\"total_parcel\",\"total_user\",\"total_merchant\",\"total_delivery_man\",\"total_hubs\",\"total_accounts\",\"total_parcels_pending\",\"total_pickup_assigned\",\"total_received_warehouse\",\"total_deliveryman_assigned\",\"total_partial_deliverd\",\"total_parcels_deliverd\",\"recent_accounts\",\"recent_salary\",\"recent_hub\",\"all_statements\",\"income_expense_charts\",\"merchant_revenue_charts\",\"deliveryman_revenue_charts\",\"courier_revenue_charts\",\"recent_parcels\",\"bank_transaction\",\"log_read\",\"hub_read\",\"hub_create\",\"hub_update\",\"hub_delete\",\"hub_incharge_read\",\"hub_incharge_create\",\"hub_incharge_update\",\"hub_incharge_delete\",\"hub_incharge_assigned\",\"account_read\",\"account_create\",\"account_update\",\"account_delete\",\"income_read\",\"income_create\",\"income_update\",\"income_delete\",\"expense_read\",\"expense_create\",\"expense_update\",\"expense_delete\",\"todo_read\",\"todo_create\",\"todo_update\",\"todo_delete\",\"fund_transfer_read\",\"fund_transfer_create\",\"fund_transfer_update\",\"fund_transfer_delete\",\"role_read\",\"role_create\",\"role_update\",\"role_delete\",\"designation_read\",\"designation_create\",\"designation_update\",\"designation_delete\",\"department_read\",\"department_create\",\"department_update\",\"department_delete\",\"user_read\",\"user_create\",\"user_update\",\"user_delete\",\"permission_update\",\"merchant_read\",\"merchant_create\",\"merchant_update\",\"merchant_delete\",\"merchant_view\",\"merchant_delivery_charge_read\",\"merchant_delivery_charge_create\",\"merchant_delivery_charge_update\",\"merchant_delivery_charge_delete\",\"merchant_shop_read\",\"merchant_shop_create\",\"merchant_shop_update\",\"merchant_shop_delete\",\"merchant_payment_read\",\"merchant_payment_create\",\"merchant_payment_update\",\"merchant_payment_delete\",\"payment_read\",\"payment_create\",\"payment_update\",\"payment_delete\",\"payment_reject\",\"payment_process\",\"hub_payment_read\",\"hub_payment_create\",\"hub_payment_update\",\"hub_payment_delete\",\"hub_payment_reject\",\"hub_payment_process\",\"hub_payment_request_read\",\"hub_payment_request_create\",\"hub_payment_request_update\",\"hub_payment_request_delete\",\"parcel_read\",\"parcel_create\",\"parcel_update\",\"parcel_delete\",\"parcel_status_update\",\"delivery_man_read\",\"delivery_man_create\",\"delivery_man_update\",\"delivery_man_delete\",\"delivery_category_read\",\"delivery_category_create\",\"delivery_category_update\",\"delivery_category_delete\",\"delivery_charge_read\",\"delivery_charge_create\",\"delivery_charge_update\",\"delivery_charge_delete\",\"delivery_type_read\",\"delivery_type_status_change\",\"liquid_fragile_read\",\"liquid_fragile_update\",\"liquid_status_change\",\"packaging_read\",\"packaging_create\",\"packaging_update\",\"packaging_delete\",\"category_read\",\"category_create\",\"category_update\",\"category_delete\",\"account_heads_read\",\"salary_read\",\"salary_create\",\"salary_update\",\"salary_delete\",\"support_read\",\"support_create\",\"support_update\",\"support_delete\",\"support_reply\",\"support_status_update\",\"sms_settings_read\",\"sms_settings_create\",\"sms_settings_update\",\"sms_settings_delete\",\"sms_send_settings_read\",\"sms_send_settings_create\",\"sms_send_settings_update\",\"sms_send_settings_delete\",\"general_settings_read\",\"general_settings_update\",\"notification_settings_read\",\"notification_settings_update\",\"push_notification_read\",\"push_notification_create\",\"push_notification_update\",\"push_notification_delete\",\"asset_category_read\",\"asset_category_create\",\"asset_category_update\",\"asset_category_delete\",\"news_offer_read\",\"news_offer_create\",\"news_offer_update\",\"news_offer_delete\",\"parcel_status_reports\",\"parcel_wise_profit\",\"parcel_total_summery\",\"salary_reports\",\"merchant_hub_deliveryman\",\"salary_generate_read\",\"salary_generate_create\",\"salary_generate_update\",\"salary_generate_delete\",\"assets_read\",\"assets_create\",\"assets_update\",\"assets_delete\",\"fraud_read\",\"fraud_create\",\"fraud_update\",\"fraud_delete\",\"subscribe_read\",\"pickup_request_regular\",\"pickup_request_express\",\"invoice_read\",\"invoice_status_update\",\"social_login_settings_read\",\"social_login_settings_update\",\"payout_setup_settings_read\",\"payout_setup_settings_update\",\"online_payment_read\",\"payout_read\",\"payout_create\",\"hub_view\",\"paid_invoice_read\",\"invoice_generate_menually\",\"social_link_read\",\"social_link_create\",\"social_link_update\",\"social_link_delete\",\"service_read\",\"service_create\",\"service_update\",\"service_delete\",\"why_courier_read\",\"why_courier_create\",\"why_courier_update\",\"why_courier_delete\",\"faq_read\",\"faq_create\",\"faq_update\",\"faq_delete\",\"partner_read\",\"partner_create\",\"partner_update\",\"partner_delete\",\"blogs_read\",\"blogs_create\",\"blogs_update\",\"blogs_delete\",\"pages_read\",\"pages_update\",\"section_read\",\"section_update\",\"subscription_read\",\"wallet_request_read\",\"wallet_request_create\",\"wallet_request_delete\",\"wallet_request_approve\",\"wallet_request_reject\"]', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 2, 'User', 'user', '[\"dashboard_read\",\"calendar_read\",\"total_parcel\",\"total_user\",\"total_merchant\",\"total_delivery_man\",\"total_hubs\",\"total_accounts\",\"total_parcels_pending\",\"total_pickup_assigned\",\"total_received_warehouse\",\"total_deliveryman_assigned\",\"total_partial_deliverd\",\"total_parcels_deliverd\",\"recent_accounts\",\"recent_salary\",\"recent_hub\",\"all_statements\",\"income_expense_charts\",\"merchant_revenue_charts\",\"deliveryman_revenue_charts\",\"courier_revenue_charts\",\"recent_parcels\",\"bank_transaction\",\"log_read\",\"hub_read\",\"hub_incharge_read\",\"account_read\",\"income_read\",\"expense_read\",\"todo_read\",\"sms_settings_read\",\"sms_send_settings_read\",\"general_settings_read\",\"notification_settings_read\",\"push_notification_read\",\"push_notification_create\",\"push_notification_update\",\"push_notification_delete\",\"account_heads_read\",\"salary_read\",\"support_read\",\"fund_transfer_read\",\"role_read\",\"designation_read\",\"department_read\",\"user_read\",\"merchant_read\",\"merchant_delivery_charge_read\",\"merchant_shop_read\",\"merchant_payment_read\",\"payment_read\",\"hub_payment_request_read\",\"hub_payment_read\",\"parcel_read\",\"delivery_man_read\",\"delivery_category_read\",\"delivery_charge_read\",\"delivery_type_read\",\"liquid_fragile_read\",\"packaging_read\",\"category_read\",\"asset_category_read\",\"news_offer_read\",\"sms_settings_status_change\",\"sms_send_settings_status_change\",\"bank_transaction_read\",\"parcel_status_reports\",\"parcel_wise_profit\",\"parcel_total_summery\",\"salary_reports\",\"merchant_hub_deliveryman\",\"salary_generate_read\",\"assets_read\",\"fraud_read\",\"subscribe_read\",\"pickup_request_regular\",\"pickup_request_express\",\"cash_received_from_delivery_man_read\",\"cash_received_from_delivery_man_create\",\"cash_received_from_delivery_man_update\",\"cash_received_from_delivery_man_delete\",\"invoice_read\",\"invoice_status_update\",\"social_login_settings_read\",\"social_login_settings_update\",\"payout_setup_settings_read\",\"online_payment_read\",\"payout_read\",\"hub_view\",\"paid_invoice_read\",\"invoice_generate_menually\"]', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `salaries`
--

CREATE TABLE `salaries` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `month` varchar(191) DEFAULT NULL,
  `account_id` bigint(20) UNSIGNED NOT NULL,
  `amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `date` date DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `salary_generates`
--

CREATE TABLE `salary_generates` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `month` varchar(191) DEFAULT NULL,
  `amount` decimal(16,2) NOT NULL DEFAULT 0.00,
  `status` bigint(20) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Unpaid=0,Paid=1,Partial Paid=2',
  `due` decimal(16,2) NOT NULL DEFAULT 0.00,
  `advance` decimal(16,2) NOT NULL DEFAULT 0.00,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sections`
--

CREATE TABLE `sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` tinyint(4) DEFAULT NULL,
  `key` varchar(191) DEFAULT NULL,
  `value` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sections`
--

INSERT INTO `sections` (`id`, `company_id`, `type`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 'title_1', 'WE PROVIDE', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(2, 2, 1, 'title_2', 'HASSLE FREE', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(3, 2, 1, 'title_3', 'FASTEST DELIVERY', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(4, 2, 1, 'sub_title', 'We Committed to delivery - Make easy Efficient and quality delivery.', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(5, 2, 1, 'banner', NULL, '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(6, 2, 2, 'branch_icon', 'fa fa-warehouse', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(7, 2, 2, 'branch_count', '7520', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(8, 2, 2, 'branch_title', 'Branches', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(9, 2, 2, 'parcel_icon', 'fa fa-gifts', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(10, 2, 2, 'parcel_count', '50000000', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(11, 2, 2, 'parcel_title', 'Parcel Delivered', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(12, 2, 2, 'merchant_icon', 'fa fa-users', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(13, 2, 2, 'merchant_count', '400000', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(14, 2, 2, 'merchant_title', 'Happy Merchant', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(15, 2, 2, 'reviews_icon', 'fa fa-thumbs-up', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(16, 2, 2, 'reviews_count', '700', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(17, 2, 2, 'reviews_title', 'Positive Reviews', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(18, 2, 3, 'about_us', 'Fastest platform with all courier service features. Help you start, run and grow your courier service.', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(19, 2, 4, 'subscribe_title', 'Subscribe Us', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(20, 2, 4, 'subscribe_description', 'Get business news , tip and solutions to your problems our experts.', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(21, 2, 5, 'playstore_icon', 'fa-brands fa-google-play', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(22, 2, 5, 'playstore_link', 'https://drive.google.com/drive/folders/1jLe_s4F-HDSjI7dHPsen7vRUw2wv9SMi', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(23, 2, 5, 'ios_icon', 'fa-brands fa-app-store-ios', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(24, 2, 5, 'ios_link', 'https://drive.google.com/drive/folders/1jLe_s4F-HDSjI7dHPsen7vRUw2wv9SMi', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(25, 2, 6, 'map_link', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d542.6581052086841!2d90.3516149889463!3d23.798889773393963!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3755c0e8a725cb8b%3A0x5a69b65edf9c7cf4!2sWemax%20IT!5e0!3m2!1sen!2sbd!4v1687082326781!5m2!1sen!2sbd', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(26, 1, 1, 'title_1', 'SUB-DOMAIN BASED', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(27, 1, 1, 'title_2', 'COMPANY MANAGE', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(28, 1, 1, 'title_3', 'WITHOUT HASSLE', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(29, 1, 1, 'sub_title', 'We Committed to delivery - Make easy Efficient and quality delivery.', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(30, 1, 1, 'banner', NULL, '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(31, 1, 2, 'branch_icon', 'fa fa-warehouse', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(32, 1, 2, 'branch_count', '7520', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(33, 1, 2, 'branch_title', 'Branches', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(34, 1, 2, 'parcel_icon', 'fa fa-gifts', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(35, 1, 2, 'parcel_count', '50000000', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(36, 1, 2, 'parcel_title', 'Parcel Delivered', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(37, 1, 2, 'merchant_icon', 'fa fa-users', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(38, 1, 2, 'merchant_count', '400000', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(39, 1, 2, 'merchant_title', 'Happy Merchant', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(40, 1, 2, 'reviews_icon', 'fa fa-thumbs-up', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(41, 1, 2, 'reviews_count', '700', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(42, 1, 2, 'reviews_title', 'Positive Reviews', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(43, 1, 3, 'about_us', 'Fastest platform with all courier service features. Help you start, run and grow your courier service.', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(44, 1, 4, 'subscribe_title', 'Subscribe Us', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(45, 1, 4, 'subscribe_description', 'Get business news , tip and solutions to your problems our experts.', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(46, 1, 5, 'playstore_icon', 'fa-brands fa-google-play', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(47, 1, 5, 'playstore_link', 'https://drive.google.com/drive/folders/1jLe_s4F-HDSjI7dHPsen7vRUw2wv9SMi', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(48, 1, 5, 'ios_icon', 'fa-brands fa-app-store-ios', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(49, 1, 5, 'ios_link', 'https://drive.google.com/drive/folders/1jLe_s4F-HDSjI7dHPsen7vRUw2wv9SMi', '2023-01-27 17:30:40', '2023-01-27 17:30:40'),
(50, 1, 6, 'map_link', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d542.6581052086841!2d90.3516149889463!3d23.798889773393963!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3755c0e8a725cb8b%3A0x5a69b65edf9c7cf4!2sWemax%20IT!5e0!3m2!1sen!2sbd!4v1687082326781!5m2!1sen!2sbd', '2023-01-27 17:30:40', '2023-01-27 17:30:40');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(191) DEFAULT NULL,
  `image_id` bigint(20) UNSIGNED DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `position` varchar(191) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1= Active, 0= Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `company_id`, `title`, `image_id`, `description`, `position`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 'E-Commerce delivery', 10, 'Quia unde rem nam nam eaque et soluta reiciendis illum explicabo enim voluptates quibusdam recusandae et officia a quibusdam reprehenderit aut perspiciatis ut dolor voluptatem est omnis qui vel quibusdam ipsam et ea dolores officia voluptatum culpa repellat quibusdam voluptas eos necessitatibus ullam aut ratione soluta deleniti qui reprehenderit dolores sed autem cupiditate est rem harum.', '1', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 2, 'Pick & Drop', 11, 'Doloribus temporibus qui animi aliquid iste aut repellat amet dolorem qui pariatur repellendus quae quisquam nemo ut in necessitatibus cum debitis eum dolor aspernatur non laudantium omnis nobis et reprehenderit veritatis ducimus modi eveniet nihil in esse et omnis quas ullam eaque harum odio adipisci rem atque asperiores explicabo similique omnis dolorum possimus quam esse similique soluta autem voluptatem quae accusantium et nam sed nihil veniam.', '2', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 2, 'Packageing', 12, 'Nostrum et nisi est ad autem optio quas ratione perferendis reprehenderit mollitia hic explicabo magni nobis expedita asperiores sed quaerat illo quasi labore qui nobis occaecati eveniet tempora culpa eius et quisquam minima voluptates corrupti porro.', '3', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 2, 'Warehousing', 13, 'Facilis non cumque tenetur doloribus molestiae voluptatem nostrum eum iusto sapiente sapiente officiis id sed veniam mollitia aliquam est quibusdam totam quia dolores suscipit est voluptatem nam accusamus aut distinctio quos aperiam eligendi dolore sit corrupti ut asperiores voluptas perferendis et minima et ea vel qui velit necessitatibus dolorum non voluptatem doloribus voluptatem perferendis recusandae voluptatem doloribus asperiores esse sed distinctio ipsam quasi alias rem.', '4', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 1, 'E-Commerce delivery', 32, 'Quo et ratione culpa culpa pariatur perferendis incidunt rerum id voluptas cumque aut odit voluptas ut consequuntur ratione dolores dignissimos enim error enim id aut distinctio ducimus cumque non et nihil nobis deleniti consequatur voluptatibus impedit nobis qui cumque architecto repudiandae autem aspernatur quis at aut nam facere quaerat adipisci et.', '1', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(6, 1, 'Pick & Drop', 33, 'Deleniti temporibus beatae quas qui ut quis atque sunt repudiandae quos est vel sunt cumque voluptatum consequatur consequatur expedita tempore neque consequatur deserunt corrupti explicabo praesentium et dolores voluptatem omnis repudiandae repellendus deleniti sed quasi officiis dolorem beatae.', '2', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(7, 1, 'Packageing', 34, 'Omnis aut iusto esse adipisci optio eum fugiat aut fuga consequatur quam exercitationem veniam minima aut alias sunt quidem rerum qui sint ut molestias accusamus optio corrupti culpa rerum dolor veniam sit voluptatibus velit accusantium quo praesentium.', '3', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(8, 1, 'Warehousing', 35, 'Earum vel quis voluptates qui est et aut rerum sit dolorum iure qui dolorem error a odit rem et placeat illum et consequatur occaecati tenetur voluptas ab perspiciatis illo est perferendis sed reiciendis totam tenetur eos ut eos ipsum.', '4', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(191) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` text NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `key` varchar(191) DEFAULT NULL,
  `value` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `company_id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 1, 'facebook_client_id', '761215211788306', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(2, 1, 'facebook_client_secret', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(3, 1, 'facebook_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(4, 1, 'google_client_id', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(5, 1, 'google_client_secret', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(6, 1, 'google_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(7, 1, 'stripe_publishable_key', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(8, 1, 'stripe_secret_key', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(9, 1, 'stripe_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(10, 2, 'stripe_publishable_key', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(11, 2, 'stripe_secret_key', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(12, 2, 'stripe_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(13, 2, 'razorpay_key', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(14, 2, 'razorpay_secret', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(15, 2, 'razorpay_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(16, 2, 'sslcommerz_store_id', 'wemax635e0bd65804e', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(17, 2, 'sslcommerz_store_password', 'wemax635e0bd65804e@ssl', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(18, 2, 'sslcommerz_testmode', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(19, 2, 'sslcommerz_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(20, 2, 'paypal_client_id', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(21, 2, 'paypal_client_secret', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(22, 2, 'paypal_mode', 'sendbox', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(23, 2, 'paypal_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(24, 2, 'skrill_merchant_email', 'demoqco@sun-fish.com', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(25, 2, 'skrill_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(26, 2, 'bkash_app_id', 'application id', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(27, 2, 'bkash_app_secret', 'application secret key', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(28, 2, 'bkash_username', 'username', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(29, 2, 'bkash_password', 'password', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(30, 2, 'bkash_test_mode', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(31, 2, 'bkash_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(32, 2, 'aamarpay_store_id', 'aamarypay', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(33, 2, 'aamarpay_signature_key', '28c78bb1f45112f5d40b956fe104645a', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(34, 2, 'aamarpay_sendbox_mode', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(35, 2, 'aamarpay_status', '1', '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `sms_send_settings`
--

CREATE TABLE `sms_send_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `sms_send_status` tinyint(3) UNSIGNED NOT NULL COMMENT '1=Parcel Create, 2=Delivered Cancel Customer, 3=Delivered Cancel Merchant',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sms_send_settings`
--

INSERT INTO `sms_send_settings` (`id`, `company_id`, `sms_send_status`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 0, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(2, 2, 2, 0, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(3, 2, 3, 0, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `sms_settings`
--

CREATE TABLE `sms_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `key` varchar(191) DEFAULT NULL,
  `value` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sms_settings`
--

INSERT INTO `sms_settings` (`id`, `company_id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 1, 'reve_api_key', 'api key', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(2, 1, 'reve_secret_key', 'secret key', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(3, 1, 'reve_api_url', 'api url', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(4, 1, 'reve_username', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(5, 1, 'reve_user_password', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(6, 1, 'reve_status', '0', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(7, 1, 'twilio_sid', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(8, 1, 'twilio_token', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(9, 1, 'twilio_from', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(10, 1, 'twilio_status', '0', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(11, 1, 'nexmo_key', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(12, 1, 'nexmo_secret_key', '', '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(13, 1, 'nexmo_status', '0', '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `social_links`
--

CREATE TABLE `social_links` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(191) DEFAULT NULL,
  `icon` varchar(191) DEFAULT NULL,
  `link` varchar(191) DEFAULT NULL,
  `position` varchar(191) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1= Active, 0= Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `social_links`
--

INSERT INTO `social_links` (`id`, `company_id`, `name`, `icon`, `link`, `position`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 'facebook', 'fab fa-facebook-square', 'https://www.facebook.com', '1', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 2, 'Instagram', 'fab fa-instagram', 'https://www.instagram.com', '2', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 2, 'Twitter', 'fab fa-twitter', 'https://www.twitter.com', '3', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 2, 'Youtube', 'fab fa-youtube', 'https://www.youtube.com', '4', 0, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 2, 'Whatsapp', 'fab fa-whatsapp', 'https://www.whatsapp.com', '5', 0, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, 2, 'Skype', 'fab fa-skype', 'https://www.skype.com', '6', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(7, 1, 'facebook', 'fab fa-facebook-square', 'https://www.facebook.com', '1', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(8, 1, 'Instagram', 'fab fa-instagram', 'https://www.instagram.com', '2', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(9, 1, 'Twitter', 'fab fa-twitter', 'https://www.twitter.com', '3', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(10, 1, 'Youtube', 'fab fa-youtube', 'https://www.youtube.com', '4', 0, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(11, 1, 'Whatsapp', 'fab fa-whatsapp', 'https://www.whatsapp.com', '5', 0, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(12, 1, 'Skype', 'fab fa-skype', 'https://www.skype.com', '6', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `subscribes`
--

CREATE TABLE `subscribes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

CREATE TABLE `subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `plan_id` bigint(20) UNSIGNED NOT NULL,
  `price` decimal(16,2) DEFAULT NULL,
  `parcel_count` bigint(20) DEFAULT NULL,
  `deliveryman_count` bigint(20) DEFAULT NULL,
  `days_count` bigint(20) DEFAULT NULL,
  `start_date` timestamp NULL DEFAULT NULL,
  `expired_date` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscriptions`
--

INSERT INTO `subscriptions` (`id`, `company_id`, `user_id`, `plan_id`, `price`, `parcel_count`, `deliveryman_count`, `days_count`, `start_date`, `expired_date`, `created_at`, `updated_at`) VALUES
(1, 2, 2, 3, 450.00, 100, 0, 365, '2026-03-01 11:54:43', '2027-03-11 11:54:43', '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `super_admin_permissions`
--

CREATE TABLE `super_admin_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attribute` varchar(191) DEFAULT NULL,
  `keywords` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `super_admin_permissions`
--

INSERT INTO `super_admin_permissions` (`id`, `attribute`, `keywords`, `created_at`, `updated_at`) VALUES
(1, 'dashboard', '{\"read\":\"dashboard_read\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 'general_settings', '{\"read\":\"general_settings_read\",\"update\":\"general_settings_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 'database_backup', '{\"read\":\"database_backup_read\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 'roles', '{\"read\":\"role_read\",\"create\":\"role_create\",\"update\":\"role_update\",\"delete\":\"role_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 'designations', '{\"read\":\"designation_read\",\"create\":\"designation_create\",\"update\":\"designation_update\",\"delete\":\"designation_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, 'departments', '{\"read\":\"department_read\",\"create\":\"department_create\",\"update\":\"department_update\",\"delete\":\"department_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(7, 'users', '{\"read\":\"user_read\",\"create\":\"user_create\",\"update\":\"user_update\",\"delete\":\"user_delete\",\"permission_update\":\"permission_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(8, 'company', '{\"read\":\"company_read\",\"create\":\"company_create\",\"update\":\"company_update\",\"delete\":\"company_delete\",\"subscribe\":\"company_subscribe\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(9, 'plans', '{\"read\":\"plans_read\",\"create\":\"plans_create\",\"update\":\"plans_update\",\"delete\":\"plans_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(10, 'support', '{\"read\":\"support_read\",\"create\":\"support_create\",\"update\":\"support_update\",\"delete\":\"support_delete\",\"reply\":\"support_reply\",\"status_update\":\"support_status_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(11, 'sms_settings', '{\"read\":\"sms_settings_read\",\"update\":\"sms_settings_update\",\"status_change\":\"sms_settings_status_change\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(12, 'currency', '{\"read\":\"currency_read\",\"create\":\"currency_create\",\"update\":\"currency_update\",\"delete\":\"currency_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(13, 'subscribe', '{\"read\":\"subscribe_read\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(14, 'payout_setup_settings', '{\"read\":\"payout_setup_settings_read\",\"update\":\"payout_setup_settings_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(15, 'social_link', '{\"read\":\"social_link_read\",\"create\":\"social_link_create\",\"update\":\"social_link_update\",\"delete\":\"social_link_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(16, 'why_courier', '{\"read\":\"why_courier_read\",\"create\":\"why_courier_create\",\"update\":\"why_courier_update\",\"delete\":\"why_courier_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(17, 'faq', '{\"read\":\"faq_read\",\"create\":\"faq_create\",\"update\":\"faq_update\",\"delete\":\"faq_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(18, 'partner', '{\"read\":\"partner_read\",\"create\":\"partner_create\",\"update\":\"partner_update\",\"delete\":\"partner_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(19, 'blogs', '{\"read\":\"blogs_read\",\"create\":\"blogs_create\",\"update\":\"blogs_update\",\"delete\":\"blogs_delete\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(20, 'pages', '{\"read\":\"pages_read\",\"update\":\"pages_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(21, 'sections', '{\"read\":\"section_read\",\"update\":\"section_update\"}', '2026-03-11 11:54:43', '2026-03-11 11:54:43');

-- --------------------------------------------------------

--
-- Table structure for table `supports`
--

CREATE TABLE `supports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `service` varchar(191) DEFAULT NULL,
  `priority` varchar(191) DEFAULT NULL,
  `subject` varchar(191) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `date` date DEFAULT NULL,
  `attached_file` bigint(20) UNSIGNED DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1= Pending,2= Processing,3= Resolved,4= Closed',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_chats`
--

CREATE TABLE `support_chats` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `support_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `attached_file` bigint(20) UNSIGNED DEFAULT NULL,
  `message` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tenants`
--

CREATE TABLE `tenants` (
  `id` varchar(191) NOT NULL,
  `company_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tenants`
--

INSERT INTO `tenants` (`id`, `company_id`, `created_at`, `updated_at`, `data`) VALUES
('company', 2, '2026-03-11 11:54:43', '2026-03-11 11:54:43', '[]');

-- --------------------------------------------------------

--
-- Table structure for table `to_dos`
--

CREATE TABLE `to_dos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(191) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `date` date DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT 'pending= 1, procesing= 2,complete= 3',
  `note` longtext DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `uploads`
--

CREATE TABLE `uploads` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `original` varchar(191) DEFAULT NULL,
  `one` varchar(191) DEFAULT NULL,
  `two` varchar(191) DEFAULT NULL,
  `three` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `uploads`
--

INSERT INTO `uploads` (`id`, `original`, `one`, `two`, `three`, `created_at`, `updated_at`) VALUES
(1, 'uploads/users/user8.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 'uploads/users/user9.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 'uploads/users/user.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 'uploads/users/user2.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 'uploads/users/user3.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, 'uploads/users/user4.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(7, 'uploads/users/user5.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(8, 'uploads/users/user6.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(9, 'uploads/users/user7.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(10, 'frontend/images/services/truck.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(11, 'frontend/images/services/pick-drop.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(12, 'frontend/images/services/packageing.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(13, 'frontend/images/services/warehouse.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(14, 'frontend/images/whycourier/timly-delivery.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(15, 'frontend/images/whycourier/limitless-pickup.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(16, 'frontend/images/whycourier/cash-on-delivery.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(17, 'frontend/images/whycourier/payment.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(18, 'frontend/images/whycourier/handling.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(19, 'frontend/images/whycourier/live-tracking.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(20, 'frontend/images/partner/1.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(21, 'frontend/images/partner/atom.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(22, 'frontend/images/partner/digg.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(23, 'frontend/images/partner/2.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(24, 'frontend/images/partner/huawei.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(25, 'frontend/images/partner/ups.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(26, 'frontend/images/partner/1.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(27, 'frontend/images/partner/atom.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(28, 'frontend/images/partner/digg.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(29, 'frontend/images/partner/2.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(30, 'frontend/images/partner/huawei.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(31, 'frontend/images/partner/ups.png', NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(32, 'frontend/images/services/truck.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(33, 'frontend/images/services/pick-drop.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(34, 'frontend/images/services/packageing.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(35, 'frontend/images/services/warehouse.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(36, 'frontend/images/whycourier/timly-delivery.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(37, 'frontend/images/whycourier/limitless-pickup.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(38, 'frontend/images/whycourier/cash-on-delivery.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(39, 'frontend/images/whycourier/payment.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(40, 'frontend/images/whycourier/handling.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(41, 'frontend/images/whycourier/live-tracking.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(42, 'frontend/images/partner/1.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(43, 'frontend/images/partner/atom.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(44, 'frontend/images/partner/digg.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(45, 'frontend/images/partner/2.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(46, 'frontend/images/partner/huawei.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(47, 'frontend/images/partner/ups.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(48, 'frontend/images/partner/1.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(49, 'frontend/images/partner/atom.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(50, 'frontend/images/partner/digg.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(51, 'frontend/images/partner/2.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(52, 'frontend/images/partner/huawei.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(53, 'frontend/images/partner/ups.png', NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `unique_id` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `company_owner` tinyint(3) UNSIGNED NOT NULL DEFAULT 0 COMMENT '1= Yes, 0= No',
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) DEFAULT NULL,
  `mobile` varchar(191) DEFAULT NULL,
  `nid_number` varchar(191) DEFAULT NULL,
  `designation_id` bigint(20) UNSIGNED DEFAULT NULL,
  `department_id` bigint(20) UNSIGNED DEFAULT NULL,
  `hub_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_type` tinyint(3) UNSIGNED DEFAULT 1 COMMENT '1=Admin, 2=Merchant, 3=DeliveryMan, 4=In-Charge',
  `image_id` bigint(20) UNSIGNED DEFAULT NULL,
  `joining_date` varchar(191) DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `permissions` longtext DEFAULT NULL,
  `otp` int(11) DEFAULT NULL,
  `salary` decimal(16,2) NOT NULL DEFAULT 0.00,
  `device_token` varchar(191) DEFAULT NULL,
  `web_token` varchar(191) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `verification_status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1=Active, 0=Inactive',
  `google_id` varchar(191) DEFAULT NULL,
  `facebook_id` varchar(191) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `unique_id`, `email`, `company_owner`, `company_id`, `email_verified_at`, `password`, `mobile`, `nid_number`, `designation_id`, `department_id`, `hub_id`, `user_type`, `image_id`, `joining_date`, `address`, `role_id`, `permissions`, `otp`, `salary`, `device_token`, `web_token`, `status`, `verification_status`, `google_id`, `facebook_id`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Super Admin', NULL, 'momocreativeworld@gmail.com', 0, NULL, NULL, '$2y$10$s5fFEj1LeJTRFbhUDBIlB.5Q0iZADylttKAR5uFBduJ8QN4uUTIwa', '01912938002', '12345678912', NULL, NULL, NULL, 6, 1, '2022-01-01', 'Mirpur-10, Dhaka-1216', 1, '[\"dashboard_read\",\"general_settings_read\",\"general_settings_update\",\"database_backup_read\",\"role_read\",\"role_create\",\"role_update\",\"role_delete\",\"designation_read\",\"designation_create\",\"designation_update\",\"designation_delete\",\"department_read\",\"department_create\",\"department_update\",\"department_delete\",\"user_read\",\"user_create\",\"user_update\",\"user_delete\",\"permission_update\",\"company_read\",\"company_create\",\"company_update\",\"company_delete\",\"company_subscribe\",\"plans_read\",\"plans_create\",\"plans_update\",\"plans_delete\",\"support_read\",\"support_create\",\"support_update\",\"support_delete\",\"support_reply\",\"support_status_update\",\"sms_settings_read\",\"sms_settings_update\",\"sms_settings_status_change\",\"currency_read\",\"currency_create\",\"currency_update\",\"currency_delete\",\"subscribe_read\",\"payout_setup_settings_read\",\"payout_setup_settings_update\",\"social_link_read\",\"social_link_create\",\"social_link_update\",\"social_link_delete\",\"why_courier_read\",\"why_courier_create\",\"why_courier_update\",\"why_courier_delete\",\"faq_read\",\"faq_create\",\"faq_update\",\"faq_delete\",\"partner_read\",\"partner_create\",\"partner_update\",\"partner_delete\",\"blogs_read\",\"blogs_create\",\"blogs_update\",\"blogs_delete\",\"pages_read\",\"pages_update\",\"section_read\",\"section_update\"]', NULL, 7000.00, NULL, NULL, 1, 1, NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:44'),
(2, 'Company', NULL, 'company@wemaxdevs.com', 1, 2, NULL, '$2y$10$m9/0BpP8j8D8IMWt.m56Z.3pa84Xdy1EKjUgDp6okSE6tnJGyvPuW', '01912938002', '12345678912', NULL, NULL, NULL, 1, 1, '2022-01-01', 'Mirpur-10, Dhaka-1216', 2, '[\"dashboard_read\",\"calendar_read\",\"total_parcel\",\"total_user\",\"total_merchant\",\"total_delivery_man\",\"total_hubs\",\"total_accounts\",\"total_parcels_pending\",\"total_pickup_assigned\",\"total_received_warehouse\",\"total_deliveryman_assigned\",\"total_partial_deliverd\",\"total_parcels_deliverd\",\"recent_accounts\",\"recent_salary\",\"recent_hub\",\"all_statements\",\"income_expense_charts\",\"merchant_revenue_charts\",\"deliveryman_revenue_charts\",\"courier_revenue_charts\",\"recent_parcels\",\"bank_transaction\",\"log_read\",\"hub_read\",\"hub_create\",\"hub_update\",\"hub_delete\",\"hub_incharge_read\",\"hub_incharge_create\",\"hub_incharge_update\",\"hub_incharge_delete\",\"hub_incharge_assigned\",\"account_read\",\"account_create\",\"account_update\",\"account_delete\",\"income_read\",\"income_create\",\"income_update\",\"income_delete\",\"expense_read\",\"expense_create\",\"expense_update\",\"expense_delete\",\"todo_read\",\"todo_create\",\"todo_update\",\"todo_delete\",\"account_heads_read\",\"salary_read\",\"salary_create\",\"salary_update\",\"salary_delete\",\"support_read\",\"support_create\",\"support_update\",\"support_delete\",\"support_reply\",\"support_status_update\",\"fund_transfer_read\",\"fund_transfer_create\",\"fund_transfer_update\",\"fund_transfer_delete\",\"role_read\",\"role_create\",\"role_update\",\"role_delete\",\"designation_read\",\"designation_create\",\"designation_update\",\"designation_delete\",\"department_read\",\"department_create\",\"department_update\",\"department_delete\",\"user_read\",\"user_create\",\"user_update\",\"user_delete\",\"permission_update\",\"merchant_read\",\"merchant_create\",\"merchant_update\",\"merchant_delete\",\"merchant_view\",\"merchant_delivery_charge_read\",\"merchant_delivery_charge_create\",\"merchant_delivery_charge_update\",\"merchant_delivery_charge_delete\",\"merchant_shop_read\",\"merchant_shop_create\",\"merchant_shop_update\",\"merchant_shop_delete\",\"merchant_payment_read\",\"merchant_payment_create\",\"merchant_payment_update\",\"merchant_payment_delete\",\"payment_read\",\"payment_create\",\"payment_update\",\"payment_delete\",\"payment_reject\",\"payment_process\",\"hub_payment_read\",\"hub_payment_create\",\"hub_payment_update\",\"hub_payment_delete\",\"hub_payment_reject\",\"hub_payment_process\",\"hub_payment_request_read\",\"hub_payment_request_create\",\"hub_payment_request_update\",\"hub_payment_request_delete\",\"parcel_read\",\"parcel_create\",\"parcel_update\",\"parcel_delete\",\"delivery_man_read\",\"delivery_man_create\",\"delivery_man_update\",\"delivery_man_delete\",\"subscription_read\",\"delivery_category_read\",\"delivery_category_create\",\"delivery_category_update\",\"delivery_category_delete\",\"delivery_charge_read\",\"delivery_charge_create\",\"delivery_charge_update\",\"delivery_charge_delete\",\"delivery_type_read\",\"delivery_type_status_change\",\"liquid_fragile_read\",\"liquid_fragile_update\",\"liquid_status_change\",\"sms_settings_read\",\"sms_settings_create\",\"sms_settings_update\",\"sms_settings_delete\",\"sms_send_settings_read\",\"sms_send_settings_create\",\"sms_send_settings_update\",\"sms_send_settings_delete\",\"general_settings_read\",\"general_settings_update\",\"notification_settings_read\",\"notification_settings_update\",\"push_notification_read\",\"push_notification_create\",\"push_notification_update\",\"push_notification_delete\",\"packaging_read\",\"packaging_create\",\"packaging_update\",\"packaging_delete\",\"parcel_status_update\",\"category_read\",\"category_create\",\"category_update\",\"category_delete\",\"asset_category_read\",\"asset_category_create\",\"asset_category_update\",\"asset_category_delete\",\"news_offer_read\",\"news_offer_create\",\"news_offer_update\",\"news_offer_delete\",\"sms_settings_status_change\",\"sms_send_settings_status_change\",\"bank_transaction_read\",\"parcel_status_reports\",\"parcel_wise_profit\",\"parcel_total_summery\",\"salary_reports\",\"merchant_hub_deliveryman\",\"salary_generate_read\",\"salary_generate_create\",\"salary_generate_update\",\"salary_generate_delete\",\"assets_read\",\"assets_create\",\"assets_update\",\"assets_delete\",\"fraud_read\",\"fraud_create\",\"fraud_update\",\"fraud_delete\",\"subscribe_read\",\"pickup_request_regular\",\"pickup_request_express\",\"invoice_read\",\"invoice_status_update\",\"social_login_settings_read\",\"social_login_settings_update\",\"payout_setup_settings_read\",\"payout_setup_settings_update\",\"online_payment_read\",\"payout_read\",\"payout_create\",\"hub_view\",\"paid_invoice_read\",\"invoice_generate_menually\",\"social_link_read\",\"social_link_create\",\"social_link_update\",\"social_link_delete\",\"service_read\",\"service_create\",\"service_update\",\"service_delete\",\"why_courier_read\",\"why_courier_create\",\"why_courier_update\",\"why_courier_delete\",\"faq_read\",\"faq_create\",\"faq_update\",\"faq_delete\",\"partner_read\",\"partner_create\",\"partner_update\",\"partner_delete\",\"blogs_read\",\"blogs_create\",\"blogs_update\",\"blogs_delete\",\"pages_read\",\"pages_update\",\"section_read\",\"section_update\",\"wallet_request_read\",\"wallet_request_create\",\"wallet_request_delete\",\"wallet_request_approve\",\"wallet_request_reject\"]', NULL, 7000.00, NULL, NULL, 1, 1, NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 'Branch', NULL, 'branch@wemaxdevs.com', 0, 2, NULL, '$2y$10$OhYhqnL0yRPpY6AYt0VNbOPCqTL6JI2.xVN8tZ9L.vInRvjg8uvb.', '01478523690', '12345678910', 2, 2, 2, 1, 6, '2022-04-20', 'Mirpur-10, Dhaka-1216', 2, '[\"dashboard_read\",\"calendar_read\",\"total_parcel\",\"total_user\",\"total_merchant\",\"total_delivery_man\",\"total_hubs\",\"total_accounts\",\"total_parcels_pending\",\"total_pickup_assigned\",\"total_received_warehouse\",\"total_deliveryman_assigned\",\"total_partial_deliverd\",\"total_parcels_deliverd\",\"recent_accounts\",\"recent_salary\",\"recent_hub\",\"all_statements\",\"income_expense_charts\",\"merchant_revenue_charts\",\"deliveryman_revenue_charts\",\"courier_revenue_charts\",\"recent_parcels\",\"bank_transaction\",\"recent_accounts\",\"recent_salary\",\"recent_hub\",\"all_statements\",\"income_expense_charts\",\"merchant_revenue_charts\",\"deliveryman_revenue_charts\",\"courier_revenue_charts\",\"recent_parcels\",\"bank_transaction\",\"log_read\",\"hub_read\",\"hub_incharge_read\",\"account_read\",\"expense_read\",\"todo_read\",\"account_heads_read\",\"fund_transfer_read\",\"role_read\",\"salary_read\",\"support_read\",\"general_settings_read\",\"designation_read\",\"department_read\",\"user_read\",\"merchant_read\",\"merchant_delivery_charge_read\",\"merchant_shop_read\",\"merchant_payment_read\",\"payment_read\",\"hub_payment_request_read\",\"hub_payment_read\",\"parcel_read\",\"delivery_man_read\",\"delivery_category_read\",\"delivery_charge_read\",\"delivery_type_read\",\"liquid_fragile_read\",\"sms_settings_read\",\"sms_send_settings_read\",\"notification_settings_read\",\"push_notification_read\",\"push_notification_create\",\"push_notification_update\",\"push_notification_delete\",\"packaging_read\",\"category_read\",\"asset_category_read\",\"news_offer_read\",\"cash_received_from_delivery_man_read\",\"cash_received_from_delivery_man_create\",\"cash_received_from_delivery_man_update\",\"cash_received_from_delivery_man_delete\",\"parcel_status_reports\",\"parcel_wise_profit\",\"parcel_total_summery\",\"salary_reports\",\"merchant_hub_deliveryman\",\"salary_generate_read\",\"assets_read\",\"fraud_read\",\"subscribe_read\",\"pickup_request_regular\",\"pickup_request_express\",\"invoice_read\",\"invoice_status_update\",\"social_login_settings_read\",\"social_login_settings_update\",\"payout_setup_settings_read\",\"online_payment_read\",\"payout_read\",\"hub_view\",\"paid_invoice_read\",\"invoice_generate_menually\"]', NULL, 9000.00, NULL, NULL, 1, 1, NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 'Delivery Man', '20241', 'deliveryman@wemaxit.com', 0, 2, NULL, '$2y$10$ea4UQMZn0yFT40L4SRp/P.3Uqmc.cDlmLToh3LmtkU2p8F6TjlMM2', '01912938004', NULL, NULL, NULL, 1, 3, 3, NULL, 'Mirpur-2,Dhaka', NULL, NULL, NULL, 7000.00, NULL, NULL, 1, 1, NULL, NULL, NULL, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 'Merchant', '2024', 'merchant@wemaxdevs.com', 0, 2, NULL, '$2y$10$BTHW6SKpEEiRxVB9jzifaOpoloAihCaEBkKiR68uC/W9a63fuUVJ.', '01912938003', NULL, NULL, NULL, 4, 2, 2, NULL, 'Mirpur-2,Dhaka', NULL, NULL, NULL, 0.00, NULL, NULL, 1, 1, NULL, NULL, NULL, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

-- --------------------------------------------------------

--
-- Table structure for table `vat_statements`
--

CREATE TABLE `vat_statements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `parcel_id` bigint(20) UNSIGNED NOT NULL,
  `type` tinyint(3) UNSIGNED DEFAULT NULL COMMENT 'income=1,expense=2',
  `amount` decimal(16,2) DEFAULT NULL,
  `date` datetime DEFAULT NULL,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wallets`
--

CREATE TABLE `wallets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `source` varchar(191) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `merchant_id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` varchar(191) DEFAULT NULL,
  `amount` decimal(22,2) DEFAULT NULL,
  `type` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1= Income,2= Expense',
  `payment_method` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1 = Offline ',
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1 = Pending , 2= Approved,3= Reject',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `why_couriers`
--

CREATE TABLE `why_couriers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `company_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(191) DEFAULT NULL,
  `image_id` bigint(20) UNSIGNED DEFAULT NULL,
  `position` varchar(191) DEFAULT NULL,
  `status` tinyint(3) UNSIGNED NOT NULL DEFAULT 1 COMMENT '1= Active, 0= Inactive',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `why_couriers`
--

INSERT INTO `why_couriers` (`id`, `company_id`, `title`, `image_id`, `position`, `status`, `created_at`, `updated_at`) VALUES
(1, 2, 'Timely Delivery ', 14, '1', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(2, 2, 'Limitless Pickup', 15, '2', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(3, 2, 'Cash on delivery (COD)', 16, '3', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(4, 2, 'Get Payment Any Time ', 17, '4', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(5, 2, 'Secure Handling ', 18, '5', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(6, 2, 'Live Tracking Update', 19, '6', 1, '2026-03-11 11:54:43', '2026-03-11 11:54:43'),
(7, 1, 'Timely Delivery ', 36, '1', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(8, 1, 'Limitless Pickup', 37, '2', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(9, 1, 'Cash on delivery (COD)', 38, '3', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(10, 1, 'Get Payment Any Time ', 39, '4', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(11, 1, 'Secure Handling ', 40, '5', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44'),
(12, 1, 'Live Tracking Update', 41, '6', 1, '2026-03-11 11:54:44', '2026-03-11 11:54:44');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `accounts`
--
ALTER TABLE `accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `accounts_company_id_foreign` (`company_id`),
  ADD KEY `accounts_user_id_foreign` (`user_id`);

--
-- Indexes for table `account_heads`
--
ALTER TABLE `account_heads`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `activity_log`
--
ALTER TABLE `activity_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subject` (`subject_type`,`subject_id`),
  ADD KEY `causer` (`causer_type`,`causer_id`),
  ADD KEY `activity_log_log_name_index` (`log_name`);

--
-- Indexes for table `addons`
--
ALTER TABLE `addons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assetcategories`
--
ALTER TABLE `assetcategories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assetcategories_company_id_foreign` (`company_id`);

--
-- Indexes for table `assets`
--
ALTER TABLE `assets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `assets_company_id_foreign` (`company_id`),
  ADD KEY `assets_author_foreign` (`author`),
  ADD KEY `assets_hub_id_foreign` (`hub_id`);

--
-- Indexes for table `bank_transactions`
--
ALTER TABLE `bank_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bank_transactions_company_id_foreign` (`company_id`),
  ADD KEY `bank_transactions_hub_id_foreign` (`hub_id`),
  ADD KEY `bank_transactions_fund_transfer_id_foreign` (`fund_transfer_id`),
  ADD KEY `bank_transactions_account_id_foreign` (`account_id`),
  ADD KEY `bank_transactions_income_id_foreign` (`income_id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blogs_company_id_foreign` (`company_id`),
  ADD KEY `blogs_image_id_foreign` (`image_id`),
  ADD KEY `blogs_created_by_foreign` (`created_by`);

--
-- Indexes for table `cash_received_from_deliverymen`
--
ALTER TABLE `cash_received_from_deliverymen`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cash_received_from_deliverymen_company_id_foreign` (`company_id`),
  ADD KEY `cash_received_from_deliverymen_user_id_foreign` (`user_id`),
  ADD KEY `cash_received_from_deliverymen_hub_id_foreign` (`hub_id`),
  ADD KEY `cash_received_from_deliverymen_account_id_foreign` (`account_id`),
  ADD KEY `cash_received_from_deliverymen_delivery_man_id_foreign` (`delivery_man_id`),
  ADD KEY `cash_received_from_deliverymen_receipt_foreign` (`receipt`);

--
-- Indexes for table `categorys`
--
ALTER TABLE `categorys`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `configs`
--
ALTER TABLE `configs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `configs_company_id_foreign` (`company_id`);

--
-- Indexes for table `courier_statements`
--
ALTER TABLE `courier_statements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `courier_statements_company_id_foreign` (`company_id`),
  ADD KEY `courier_statements_income_id_foreign` (`income_id`),
  ADD KEY `courier_statements_parcel_id_foreign` (`parcel_id`),
  ADD KEY `courier_statements_delivery_man_id_foreign` (`delivery_man_id`);

--
-- Indexes for table `currencies`
--
ALTER TABLE `currencies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customer_domains`
--
ALTER TABLE `customer_domains`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `deliverycategories`
--
ALTER TABLE `deliverycategories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `deliverycategories_company_id_foreign` (`company_id`);

--
-- Indexes for table `deliveryman_statements`
--
ALTER TABLE `deliveryman_statements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `deliveryman_statements_company_id_foreign` (`company_id`),
  ADD KEY `deliveryman_statements_parcel_id_foreign` (`parcel_id`),
  ADD KEY `deliveryman_statements_delivery_man_id_foreign` (`delivery_man_id`);

--
-- Indexes for table `delivery_charges`
--
ALTER TABLE `delivery_charges`
  ADD PRIMARY KEY (`id`),
  ADD KEY `delivery_charges_company_id_foreign` (`company_id`),
  ADD KEY `delivery_charges_category_id_foreign` (`category_id`);

--
-- Indexes for table `delivery_man`
--
ALTER TABLE `delivery_man`
  ADD PRIMARY KEY (`id`),
  ADD KEY `delivery_man_company_id_foreign` (`company_id`),
  ADD KEY `delivery_man_user_id_foreign` (`user_id`),
  ADD KEY `delivery_man_driving_license_image_id_foreign` (`driving_license_image_id`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `departments_company_id_foreign` (`company_id`);

--
-- Indexes for table `designations`
--
ALTER TABLE `designations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `designations_company_id_foreign` (`company_id`);

--
-- Indexes for table `domains`
--
ALTER TABLE `domains`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `domains_domain_unique` (`domain`),
  ADD KEY `domains_tenant_id_foreign` (`tenant_id`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `expenses_company_id_foreign` (`company_id`),
  ADD KEY `expenses_account_head_id_foreign` (`account_head_id`),
  ADD KEY `expenses_merchant_id_foreign` (`merchant_id`),
  ADD KEY `expenses_delivery_man_id_foreign` (`delivery_man_id`),
  ADD KEY `expenses_user_id_foreign` (`user_id`),
  ADD KEY `expenses_parcel_id_foreign` (`parcel_id`),
  ADD KEY `expenses_account_id_foreign` (`account_id`),
  ADD KEY `expenses_receipt_foreign` (`receipt`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `faqs_company_id_foreign` (`company_id`);

--
-- Indexes for table `frauds`
--
ALTER TABLE `frauds`
  ADD PRIMARY KEY (`id`),
  ADD KEY `frauds_company_id_foreign` (`company_id`),
  ADD KEY `frauds_created_by_foreign` (`created_by`);

--
-- Indexes for table `fund_transfers`
--
ALTER TABLE `fund_transfers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fund_transfers_company_id_foreign` (`company_id`),
  ADD KEY `fund_transfers_from_account_foreign` (`from_account`),
  ADD KEY `fund_transfers_to_account_foreign` (`to_account`);

--
-- Indexes for table `general_settings`
--
ALTER TABLE `general_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `google_map_settings`
--
ALTER TABLE `google_map_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `google_map_settings_company_id_foreign` (`company_id`);

--
-- Indexes for table `hubs`
--
ALTER TABLE `hubs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hubs_company_id_foreign` (`company_id`);

--
-- Indexes for table `hub_incharges`
--
ALTER TABLE `hub_incharges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hub_payments`
--
ALTER TABLE `hub_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hub_payments_company_id_foreign` (`company_id`),
  ADD KEY `hub_payments_hub_id_foreign` (`hub_id`),
  ADD KEY `hub_payments_from_account_foreign` (`from_account`),
  ADD KEY `hub_payments_reference_file_foreign` (`reference_file`);

--
-- Indexes for table `hub_statements`
--
ALTER TABLE `hub_statements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hub_statements_company_id_foreign` (`company_id`),
  ADD KEY `hub_statements_user_id_foreign` (`user_id`),
  ADD KEY `hub_statements_hub_id_foreign` (`hub_id`),
  ADD KEY `hub_statements_account_id_foreign` (`account_id`),
  ADD KEY `hub_statements_delivery_man_id_foreign` (`delivery_man_id`);

--
-- Indexes for table `incomes`
--
ALTER TABLE `incomes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `incomes_company_id_foreign` (`company_id`),
  ADD KEY `incomes_account_head_id_foreign` (`account_head_id`),
  ADD KEY `incomes_user_id_foreign` (`user_id`),
  ADD KEY `incomes_merchant_id_foreign` (`merchant_id`),
  ADD KEY `incomes_delivery_man_id_foreign` (`delivery_man_id`),
  ADD KEY `incomes_parcel_id_foreign` (`parcel_id`),
  ADD KEY `incomes_account_id_foreign` (`account_id`),
  ADD KEY `incomes_hub_id_foreign` (`hub_id`),
  ADD KEY `incomes_hub_user_id_foreign` (`hub_user_id`),
  ADD KEY `incomes_hub_user_account_id_foreign` (`hub_user_account_id`),
  ADD KEY `incomes_receipt_foreign` (`receipt`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoices_invoice_id_unique` (`invoice_id`),
  ADD KEY `invoices_company_id_foreign` (`company_id`),
  ADD KEY `invoices_merchant_id_foreign` (`merchant_id`);

--
-- Indexes for table `invoice_parcels`
--
ALTER TABLE `invoice_parcels`
  ADD PRIMARY KEY (`id`),
  ADD KEY `invoice_parcels_company_id_foreign` (`company_id`),
  ADD KEY `invoice_parcels_invoice_id_foreign` (`invoice_id`);

--
-- Indexes for table `merchants`
--
ALTER TABLE `merchants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `merchants_company_id_foreign` (`company_id`),
  ADD KEY `merchants_user_id_foreign` (`user_id`),
  ADD KEY `merchants_nid_id_foreign` (`nid_id`),
  ADD KEY `merchants_trade_license_foreign` (`trade_license`);

--
-- Indexes for table `merchant_delivery_charges`
--
ALTER TABLE `merchant_delivery_charges`
  ADD PRIMARY KEY (`id`),
  ADD KEY `merchant_delivery_charges_company_id_foreign` (`company_id`),
  ADD KEY `merchant_delivery_charges_merchant_id_foreign` (`merchant_id`),
  ADD KEY `merchant_delivery_charges_delivery_charge_id_foreign` (`delivery_charge_id`);

--
-- Indexes for table `merchant_online_payments`
--
ALTER TABLE `merchant_online_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `merchant_online_payments_company_id_foreign` (`company_id`),
  ADD KEY `merchant_online_payments_account_id_foreign` (`account_id`),
  ADD KEY `merchant_online_payments_merchant_id_foreign` (`merchant_id`);

--
-- Indexes for table `merchant_online_payment_receiveds`
--
ALTER TABLE `merchant_online_payment_receiveds`
  ADD PRIMARY KEY (`id`),
  ADD KEY `merchant_online_payment_receiveds_company_id_foreign` (`company_id`),
  ADD KEY `merchant_online_payment_receiveds_account_id_foreign` (`account_id`),
  ADD KEY `merchant_online_payment_receiveds_merchant_id_foreign` (`merchant_id`);

--
-- Indexes for table `merchant_payments`
--
ALTER TABLE `merchant_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `merchant_payments_merchant_id_foreign` (`merchant_id`);

--
-- Indexes for table `merchant_settings`
--
ALTER TABLE `merchant_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `merchant_settings_company_id_foreign` (`company_id`),
  ADD KEY `merchant_settings_merchant_id_foreign` (`merchant_id`);

--
-- Indexes for table `merchant_shops`
--
ALTER TABLE `merchant_shops`
  ADD PRIMARY KEY (`id`),
  ADD KEY `merchant_shops_merchant_id_foreign` (`merchant_id`);

--
-- Indexes for table `merchant_statements`
--
ALTER TABLE `merchant_statements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `merchant_statements_company_id_foreign` (`company_id`),
  ADD KEY `merchant_statements_parcel_id_foreign` (`parcel_id`),
  ADD KEY `merchant_statements_merchant_id_foreign` (`merchant_id`),
  ADD KEY `merchant_statements_delivery_man_id_foreign` (`delivery_man_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news_offers`
--
ALTER TABLE `news_offers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `news_offers_company_id_foreign` (`company_id`),
  ADD KEY `news_offers_author_foreign` (`author`),
  ADD KEY `news_offers_file_foreign` (`file`);

--
-- Indexes for table `notification_settings`
--
ALTER TABLE `notification_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notification_settings_company_id_foreign` (`company_id`);

--
-- Indexes for table `packagings`
--
ALTER TABLE `packagings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `packagings_company_id_foreign` (`company_id`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pages_company_id_foreign` (`company_id`),
  ADD KEY `pages_page_index` (`page`),
  ADD KEY `pages_status_index` (`status`);

--
-- Indexes for table `parcels`
--
ALTER TABLE `parcels`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parcels_company_id_foreign` (`company_id`),
  ADD KEY `parcels_merchant_id_foreign` (`merchant_id`),
  ADD KEY `parcels_hub_id_foreign` (`hub_id`),
  ADD KEY `parcels_transfer_hub_id_foreign` (`transfer_hub_id`);

--
-- Indexes for table `parcel_events`
--
ALTER TABLE `parcel_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parcel_events_parcel_id_foreign` (`parcel_id`),
  ADD KEY `parcel_events_delivery_man_id_foreign` (`delivery_man_id`),
  ADD KEY `parcel_events_pickup_man_id_foreign` (`pickup_man_id`),
  ADD KEY `parcel_events_hub_id_foreign` (`hub_id`),
  ADD KEY `parcel_events_transfer_delivery_man_id_foreign` (`transfer_delivery_man_id`),
  ADD KEY `parcel_events_created_by_foreign` (`created_by`);

--
-- Indexes for table `parcel_logs`
--
ALTER TABLE `parcel_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `parcel_logs_merchant_id_foreign` (`merchant_id`),
  ADD KEY `parcel_logs_hub_id_foreign` (`hub_id`),
  ADD KEY `parcel_logs_delivery_man_id_foreign` (`delivery_man_id`),
  ADD KEY `parcel_logs_parcel_id_foreign` (`parcel_id`);

--
-- Indexes for table `partners`
--
ALTER TABLE `partners`
  ADD PRIMARY KEY (`id`),
  ADD KEY `partners_company_id_foreign` (`company_id`),
  ADD KEY `partners_image_id_foreign` (`image_id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_company_id_foreign` (`company_id`),
  ADD KEY `payments_merchant_id_foreign` (`merchant_id`),
  ADD KEY `payments_from_account_foreign` (`from_account`),
  ADD KEY `payments_reference_file_foreign` (`reference_file`);

--
-- Indexes for table `payment_accounts`
--
ALTER TABLE `payment_accounts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payment_accounts_merchant_id_foreign` (`merchant_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `pickup_requests`
--
ALTER TABLE `pickup_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pickup_requests_company_id_foreign` (`company_id`),
  ADD KEY `pickup_requests_merchant_id_foreign` (`merchant_id`);

--
-- Indexes for table `plans`
--
ALTER TABLE `plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `push_notifications`
--
ALTER TABLE `push_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `push_notifications_company_id_foreign` (`company_id`),
  ADD KEY `push_notifications_image_id_foreign` (`image_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `roles_company_id_foreign` (`company_id`);

--
-- Indexes for table `salaries`
--
ALTER TABLE `salaries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `salaries_company_id_foreign` (`company_id`),
  ADD KEY `salaries_user_id_foreign` (`user_id`),
  ADD KEY `salaries_account_id_foreign` (`account_id`);

--
-- Indexes for table `salary_generates`
--
ALTER TABLE `salary_generates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `salary_generates_company_id_foreign` (`company_id`),
  ADD KEY `salary_generates_user_id_foreign` (`user_id`);

--
-- Indexes for table `sections`
--
ALTER TABLE `sections`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sections_company_id_foreign` (`company_id`),
  ADD KEY `sections_type_index` (`type`),
  ADD KEY `sections_key_index` (`key`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`),
  ADD KEY `services_company_id_foreign` (`company_id`),
  ADD KEY `services_image_id_foreign` (`image_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `settings_company_id_foreign` (`company_id`);

--
-- Indexes for table `sms_send_settings`
--
ALTER TABLE `sms_send_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sms_send_settings_company_id_foreign` (`company_id`);

--
-- Indexes for table `sms_settings`
--
ALTER TABLE `sms_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sms_settings_company_id_foreign` (`company_id`);

--
-- Indexes for table `social_links`
--
ALTER TABLE `social_links`
  ADD PRIMARY KEY (`id`),
  ADD KEY `social_links_company_id_foreign` (`company_id`);

--
-- Indexes for table `subscribes`
--
ALTER TABLE `subscribes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subscribes_company_id_foreign` (`company_id`);

--
-- Indexes for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subscriptions_company_id_foreign` (`company_id`),
  ADD KEY `subscriptions_plan_id_foreign` (`plan_id`);

--
-- Indexes for table `super_admin_permissions`
--
ALTER TABLE `super_admin_permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `supports`
--
ALTER TABLE `supports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `supports_user_id_foreign` (`user_id`),
  ADD KEY `supports_department_id_foreign` (`department_id`);

--
-- Indexes for table `support_chats`
--
ALTER TABLE `support_chats`
  ADD PRIMARY KEY (`id`),
  ADD KEY `support_chats_support_id_foreign` (`support_id`),
  ADD KEY `support_chats_user_id_foreign` (`user_id`);

--
-- Indexes for table `tenants`
--
ALTER TABLE `tenants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tenants_company_id_foreign` (`company_id`);

--
-- Indexes for table `to_dos`
--
ALTER TABLE `to_dos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `to_dos_company_id_foreign` (`company_id`),
  ADD KEY `to_dos_user_id_foreign` (`user_id`);

--
-- Indexes for table `uploads`
--
ALTER TABLE `uploads`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_unique_id_unique` (`unique_id`),
  ADD UNIQUE KEY `users_google_id_unique` (`google_id`),
  ADD UNIQUE KEY `users_facebook_id_unique` (`facebook_id`),
  ADD KEY `users_company_id_foreign` (`company_id`),
  ADD KEY `users_designation_id_foreign` (`designation_id`),
  ADD KEY `users_department_id_foreign` (`department_id`),
  ADD KEY `users_hub_id_foreign` (`hub_id`),
  ADD KEY `users_image_id_foreign` (`image_id`),
  ADD KEY `users_role_id_foreign` (`role_id`);

--
-- Indexes for table `vat_statements`
--
ALTER TABLE `vat_statements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `vat_statements_company_id_foreign` (`company_id`),
  ADD KEY `vat_statements_parcel_id_foreign` (`parcel_id`);

--
-- Indexes for table `wallets`
--
ALTER TABLE `wallets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wallets_company_id_foreign` (`company_id`),
  ADD KEY `wallets_user_id_foreign` (`user_id`),
  ADD KEY `wallets_merchant_id_foreign` (`merchant_id`);

--
-- Indexes for table `why_couriers`
--
ALTER TABLE `why_couriers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `why_couriers_company_id_foreign` (`company_id`),
  ADD KEY `why_couriers_image_id_foreign` (`image_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `accounts`
--
ALTER TABLE `accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `account_heads`
--
ALTER TABLE `account_heads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `activity_log`
--
ALTER TABLE `activity_log`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=145;

--
-- AUTO_INCREMENT for table `addons`
--
ALTER TABLE `addons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `assetcategories`
--
ALTER TABLE `assetcategories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `assets`
--
ALTER TABLE `assets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bank_transactions`
--
ALTER TABLE `bank_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `cash_received_from_deliverymen`
--
ALTER TABLE `cash_received_from_deliverymen`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categorys`
--
ALTER TABLE `categorys`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `configs`
--
ALTER TABLE `configs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `courier_statements`
--
ALTER TABLE `courier_statements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `currencies`
--
ALTER TABLE `currencies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=142;

--
-- AUTO_INCREMENT for table `customer_domains`
--
ALTER TABLE `customer_domains`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `deliverycategories`
--
ALTER TABLE `deliverycategories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `deliveryman_statements`
--
ALTER TABLE `deliveryman_statements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `delivery_charges`
--
ALTER TABLE `delivery_charges`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `delivery_man`
--
ALTER TABLE `delivery_man`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `designations`
--
ALTER TABLE `designations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `domains`
--
ALTER TABLE `domains`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `frauds`
--
ALTER TABLE `frauds`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fund_transfers`
--
ALTER TABLE `fund_transfers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `general_settings`
--
ALTER TABLE `general_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `google_map_settings`
--
ALTER TABLE `google_map_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hubs`
--
ALTER TABLE `hubs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `hub_incharges`
--
ALTER TABLE `hub_incharges`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hub_payments`
--
ALTER TABLE `hub_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hub_statements`
--
ALTER TABLE `hub_statements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `incomes`
--
ALTER TABLE `incomes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoice_parcels`
--
ALTER TABLE `invoice_parcels`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchants`
--
ALTER TABLE `merchants`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `merchant_delivery_charges`
--
ALTER TABLE `merchant_delivery_charges`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `merchant_online_payments`
--
ALTER TABLE `merchant_online_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchant_online_payment_receiveds`
--
ALTER TABLE `merchant_online_payment_receiveds`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchant_payments`
--
ALTER TABLE `merchant_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `merchant_settings`
--
ALTER TABLE `merchant_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `merchant_shops`
--
ALTER TABLE `merchant_shops`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `merchant_statements`
--
ALTER TABLE `merchant_statements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85;

--
-- AUTO_INCREMENT for table `news_offers`
--
ALTER TABLE `news_offers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notification_settings`
--
ALTER TABLE `notification_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `packagings`
--
ALTER TABLE `packagings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `parcels`
--
ALTER TABLE `parcels`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `parcel_events`
--
ALTER TABLE `parcel_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `parcel_logs`
--
ALTER TABLE `parcel_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `partners`
--
ALTER TABLE `partners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payment_accounts`
--
ALTER TABLE `payment_accounts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pickup_requests`
--
ALTER TABLE `pickup_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `plans`
--
ALTER TABLE `plans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `push_notifications`
--
ALTER TABLE `push_notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `salaries`
--
ALTER TABLE `salaries`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `salary_generates`
--
ALTER TABLE `salary_generates`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sections`
--
ALTER TABLE `sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `sms_send_settings`
--
ALTER TABLE `sms_send_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `sms_settings`
--
ALTER TABLE `sms_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `social_links`
--
ALTER TABLE `social_links`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `subscribes`
--
ALTER TABLE `subscribes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `super_admin_permissions`
--
ALTER TABLE `super_admin_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `supports`
--
ALTER TABLE `supports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_chats`
--
ALTER TABLE `support_chats`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `to_dos`
--
ALTER TABLE `to_dos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `uploads`
--
ALTER TABLE `uploads`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `vat_statements`
--
ALTER TABLE `vat_statements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wallets`
--
ALTER TABLE `wallets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `why_couriers`
--
ALTER TABLE `why_couriers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `accounts`
--
ALTER TABLE `accounts`
  ADD CONSTRAINT `accounts_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `accounts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `assetcategories`
--
ALTER TABLE `assetcategories`
  ADD CONSTRAINT `assetcategories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `assets`
--
ALTER TABLE `assets`
  ADD CONSTRAINT `assets_author_foreign` FOREIGN KEY (`author`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `assets_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `assets_hub_id_foreign` FOREIGN KEY (`hub_id`) REFERENCES `hubs` (`id`);

--
-- Constraints for table `bank_transactions`
--
ALTER TABLE `bank_transactions`
  ADD CONSTRAINT `bank_transactions_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bank_transactions_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `bank_transactions_fund_transfer_id_foreign` FOREIGN KEY (`fund_transfer_id`) REFERENCES `fund_transfers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bank_transactions_hub_id_foreign` FOREIGN KEY (`hub_id`) REFERENCES `hubs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bank_transactions_income_id_foreign` FOREIGN KEY (`income_id`) REFERENCES `incomes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blogs`
--
ALTER TABLE `blogs`
  ADD CONSTRAINT `blogs_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `blogs_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `blogs_image_id_foreign` FOREIGN KEY (`image_id`) REFERENCES `uploads` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `cash_received_from_deliverymen`
--
ALTER TABLE `cash_received_from_deliverymen`
  ADD CONSTRAINT `cash_received_from_deliverymen_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cash_received_from_deliverymen_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `cash_received_from_deliverymen_delivery_man_id_foreign` FOREIGN KEY (`delivery_man_id`) REFERENCES `delivery_man` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cash_received_from_deliverymen_hub_id_foreign` FOREIGN KEY (`hub_id`) REFERENCES `hubs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cash_received_from_deliverymen_receipt_foreign` FOREIGN KEY (`receipt`) REFERENCES `uploads` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cash_received_from_deliverymen_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `configs`
--
ALTER TABLE `configs`
  ADD CONSTRAINT `configs_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `courier_statements`
--
ALTER TABLE `courier_statements`
  ADD CONSTRAINT `courier_statements_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `courier_statements_delivery_man_id_foreign` FOREIGN KEY (`delivery_man_id`) REFERENCES `delivery_man` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `courier_statements_income_id_foreign` FOREIGN KEY (`income_id`) REFERENCES `incomes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `courier_statements_parcel_id_foreign` FOREIGN KEY (`parcel_id`) REFERENCES `parcels` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `deliverycategories`
--
ALTER TABLE `deliverycategories`
  ADD CONSTRAINT `deliverycategories_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `deliveryman_statements`
--
ALTER TABLE `deliveryman_statements`
  ADD CONSTRAINT `deliveryman_statements_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `deliveryman_statements_delivery_man_id_foreign` FOREIGN KEY (`delivery_man_id`) REFERENCES `delivery_man` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `deliveryman_statements_parcel_id_foreign` FOREIGN KEY (`parcel_id`) REFERENCES `parcels` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `delivery_charges`
--
ALTER TABLE `delivery_charges`
  ADD CONSTRAINT `delivery_charges_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `deliverycategories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `delivery_charges_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `delivery_man`
--
ALTER TABLE `delivery_man`
  ADD CONSTRAINT `delivery_man_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `delivery_man_driving_license_image_id_foreign` FOREIGN KEY (`driving_license_image_id`) REFERENCES `uploads` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `delivery_man_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `departments`
--
ALTER TABLE `departments`
  ADD CONSTRAINT `departments_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `designations`
--
ALTER TABLE `designations`
  ADD CONSTRAINT `designations_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `domains`
--
ALTER TABLE `domains`
  ADD CONSTRAINT `domains_tenant_id_foreign` FOREIGN KEY (`tenant_id`) REFERENCES `tenants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `expenses`
--
ALTER TABLE `expenses`
  ADD CONSTRAINT `expenses_account_head_id_foreign` FOREIGN KEY (`account_head_id`) REFERENCES `account_heads` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expenses_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expenses_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `expenses_delivery_man_id_foreign` FOREIGN KEY (`delivery_man_id`) REFERENCES `delivery_man` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expenses_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expenses_parcel_id_foreign` FOREIGN KEY (`parcel_id`) REFERENCES `parcels` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expenses_receipt_foreign` FOREIGN KEY (`receipt`) REFERENCES `uploads` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `expenses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `faqs`
--
ALTER TABLE `faqs`
  ADD CONSTRAINT `faqs_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `frauds`
--
ALTER TABLE `frauds`
  ADD CONSTRAINT `frauds_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `frauds_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `fund_transfers`
--
ALTER TABLE `fund_transfers`
  ADD CONSTRAINT `fund_transfers_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fund_transfers_from_account_foreign` FOREIGN KEY (`from_account`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fund_transfers_to_account_foreign` FOREIGN KEY (`to_account`) REFERENCES `accounts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `google_map_settings`
--
ALTER TABLE `google_map_settings`
  ADD CONSTRAINT `google_map_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `hubs`
--
ALTER TABLE `hubs`
  ADD CONSTRAINT `hubs_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `hub_payments`
--
ALTER TABLE `hub_payments`
  ADD CONSTRAINT `hub_payments_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `hub_payments_from_account_foreign` FOREIGN KEY (`from_account`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hub_payments_hub_id_foreign` FOREIGN KEY (`hub_id`) REFERENCES `hubs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hub_payments_reference_file_foreign` FOREIGN KEY (`reference_file`) REFERENCES `uploads` (`id`);

--
-- Constraints for table `hub_statements`
--
ALTER TABLE `hub_statements`
  ADD CONSTRAINT `hub_statements_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hub_statements_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `hub_statements_delivery_man_id_foreign` FOREIGN KEY (`delivery_man_id`) REFERENCES `delivery_man` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hub_statements_hub_id_foreign` FOREIGN KEY (`hub_id`) REFERENCES `hubs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `hub_statements_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `incomes`
--
ALTER TABLE `incomes`
  ADD CONSTRAINT `incomes_account_head_id_foreign` FOREIGN KEY (`account_head_id`) REFERENCES `account_heads` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `incomes_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `incomes_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `incomes_delivery_man_id_foreign` FOREIGN KEY (`delivery_man_id`) REFERENCES `delivery_man` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `incomes_hub_id_foreign` FOREIGN KEY (`hub_id`) REFERENCES `hubs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `incomes_hub_user_account_id_foreign` FOREIGN KEY (`hub_user_account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `incomes_hub_user_id_foreign` FOREIGN KEY (`hub_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `incomes_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `incomes_parcel_id_foreign` FOREIGN KEY (`parcel_id`) REFERENCES `parcels` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `incomes_receipt_foreign` FOREIGN KEY (`receipt`) REFERENCES `uploads` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `incomes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoices_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `invoice_parcels`
--
ALTER TABLE `invoice_parcels`
  ADD CONSTRAINT `invoice_parcels_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `invoice_parcels_invoice_id_foreign` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `merchants`
--
ALTER TABLE `merchants`
  ADD CONSTRAINT `merchants_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `merchants_nid_id_foreign` FOREIGN KEY (`nid_id`) REFERENCES `uploads` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `merchants_trade_license_foreign` FOREIGN KEY (`trade_license`) REFERENCES `uploads` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `merchants_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `merchant_delivery_charges`
--
ALTER TABLE `merchant_delivery_charges`
  ADD CONSTRAINT `merchant_delivery_charges_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `merchant_delivery_charges_delivery_charge_id_foreign` FOREIGN KEY (`delivery_charge_id`) REFERENCES `delivery_charges` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `merchant_delivery_charges_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `merchant_online_payments`
--
ALTER TABLE `merchant_online_payments`
  ADD CONSTRAINT `merchant_online_payments_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `merchant_online_payments_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `merchant_online_payments_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `merchant_online_payment_receiveds`
--
ALTER TABLE `merchant_online_payment_receiveds`
  ADD CONSTRAINT `merchant_online_payment_receiveds_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `merchant_online_payment_receiveds_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `merchant_online_payment_receiveds_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `merchant_payments`
--
ALTER TABLE `merchant_payments`
  ADD CONSTRAINT `merchant_payments_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `merchant_settings`
--
ALTER TABLE `merchant_settings`
  ADD CONSTRAINT `merchant_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `merchant_settings_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `merchant_shops`
--
ALTER TABLE `merchant_shops`
  ADD CONSTRAINT `merchant_shops_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `merchant_statements`
--
ALTER TABLE `merchant_statements`
  ADD CONSTRAINT `merchant_statements_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `merchant_statements_delivery_man_id_foreign` FOREIGN KEY (`delivery_man_id`) REFERENCES `delivery_man` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `merchant_statements_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `merchant_statements_parcel_id_foreign` FOREIGN KEY (`parcel_id`) REFERENCES `parcels` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `news_offers`
--
ALTER TABLE `news_offers`
  ADD CONSTRAINT `news_offers_author_foreign` FOREIGN KEY (`author`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `news_offers_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `news_offers_file_foreign` FOREIGN KEY (`file`) REFERENCES `uploads` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notification_settings`
--
ALTER TABLE `notification_settings`
  ADD CONSTRAINT `notification_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `packagings`
--
ALTER TABLE `packagings`
  ADD CONSTRAINT `packagings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `pages`
--
ALTER TABLE `pages`
  ADD CONSTRAINT `pages_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `parcels`
--
ALTER TABLE `parcels`
  ADD CONSTRAINT `parcels_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `parcels_hub_id_foreign` FOREIGN KEY (`hub_id`) REFERENCES `hubs` (`id`),
  ADD CONSTRAINT `parcels_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `parcels_transfer_hub_id_foreign` FOREIGN KEY (`transfer_hub_id`) REFERENCES `hubs` (`id`);

--
-- Constraints for table `parcel_events`
--
ALTER TABLE `parcel_events`
  ADD CONSTRAINT `parcel_events_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `parcel_events_delivery_man_id_foreign` FOREIGN KEY (`delivery_man_id`) REFERENCES `delivery_man` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `parcel_events_hub_id_foreign` FOREIGN KEY (`hub_id`) REFERENCES `hubs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `parcel_events_parcel_id_foreign` FOREIGN KEY (`parcel_id`) REFERENCES `parcels` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `parcel_events_pickup_man_id_foreign` FOREIGN KEY (`pickup_man_id`) REFERENCES `delivery_man` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `parcel_events_transfer_delivery_man_id_foreign` FOREIGN KEY (`transfer_delivery_man_id`) REFERENCES `delivery_man` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `parcel_logs`
--
ALTER TABLE `parcel_logs`
  ADD CONSTRAINT `parcel_logs_delivery_man_id_foreign` FOREIGN KEY (`delivery_man_id`) REFERENCES `delivery_man` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `parcel_logs_hub_id_foreign` FOREIGN KEY (`hub_id`) REFERENCES `hubs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `parcel_logs_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `parcel_logs_parcel_id_foreign` FOREIGN KEY (`parcel_id`) REFERENCES `parcels` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `partners`
--
ALTER TABLE `partners`
  ADD CONSTRAINT `partners_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `partners_image_id_foreign` FOREIGN KEY (`image_id`) REFERENCES `uploads` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `payments_from_account_foreign` FOREIGN KEY (`from_account`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payments_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payments_reference_file_foreign` FOREIGN KEY (`reference_file`) REFERENCES `uploads` (`id`);

--
-- Constraints for table `payment_accounts`
--
ALTER TABLE `payment_accounts`
  ADD CONSTRAINT `payment_accounts_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pickup_requests`
--
ALTER TABLE `pickup_requests`
  ADD CONSTRAINT `pickup_requests_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pickup_requests_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `push_notifications`
--
ALTER TABLE `push_notifications`
  ADD CONSTRAINT `push_notifications_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `push_notifications_image_id_foreign` FOREIGN KEY (`image_id`) REFERENCES `uploads` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `roles`
--
ALTER TABLE `roles`
  ADD CONSTRAINT `roles_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `salaries`
--
ALTER TABLE `salaries`
  ADD CONSTRAINT `salaries_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `salaries_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `salaries_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `salary_generates`
--
ALTER TABLE `salary_generates`
  ADD CONSTRAINT `salary_generates_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `salary_generates_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sections`
--
ALTER TABLE `sections`
  ADD CONSTRAINT `sections_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `services`
--
ALTER TABLE `services`
  ADD CONSTRAINT `services_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `services_image_id_foreign` FOREIGN KEY (`image_id`) REFERENCES `uploads` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `settings`
--
ALTER TABLE `settings`
  ADD CONSTRAINT `settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `sms_send_settings`
--
ALTER TABLE `sms_send_settings`
  ADD CONSTRAINT `sms_send_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `sms_settings`
--
ALTER TABLE `sms_settings`
  ADD CONSTRAINT `sms_settings_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `social_links`
--
ALTER TABLE `social_links`
  ADD CONSTRAINT `social_links_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `subscribes`
--
ALTER TABLE `subscribes`
  ADD CONSTRAINT `subscribes_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD CONSTRAINT `subscriptions_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `subscriptions_plan_id_foreign` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `supports`
--
ALTER TABLE `supports`
  ADD CONSTRAINT `supports_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `supports_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `support_chats`
--
ALTER TABLE `support_chats`
  ADD CONSTRAINT `support_chats_support_id_foreign` FOREIGN KEY (`support_id`) REFERENCES `supports` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `support_chats_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tenants`
--
ALTER TABLE `tenants`
  ADD CONSTRAINT `tenants_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `to_dos`
--
ALTER TABLE `to_dos`
  ADD CONSTRAINT `to_dos_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `to_dos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `users_department_id_foreign` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `users_designation_id_foreign` FOREIGN KEY (`designation_id`) REFERENCES `designations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `users_hub_id_foreign` FOREIGN KEY (`hub_id`) REFERENCES `hubs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `users_image_id_foreign` FOREIGN KEY (`image_id`) REFERENCES `uploads` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `vat_statements`
--
ALTER TABLE `vat_statements`
  ADD CONSTRAINT `vat_statements_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `vat_statements_parcel_id_foreign` FOREIGN KEY (`parcel_id`) REFERENCES `parcels` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wallets`
--
ALTER TABLE `wallets`
  ADD CONSTRAINT `wallets_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `wallets_merchant_id_foreign` FOREIGN KEY (`merchant_id`) REFERENCES `merchants` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `wallets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;

--
-- Constraints for table `why_couriers`
--
ALTER TABLE `why_couriers`
  ADD CONSTRAINT `why_couriers_company_id_foreign` FOREIGN KEY (`company_id`) REFERENCES `general_settings` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `why_couriers_image_id_foreign` FOREIGN KEY (`image_id`) REFERENCES `uploads` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
