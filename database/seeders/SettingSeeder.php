<?php

namespace Database\Seeders;

use App\Models\Backend\Setting;
use Illuminate\Database\Seeder;

class SettingSeeder extends Seeder
{
    public function run()
    {
        // social login settings
        Setting::create(['company_id'=>1,'key'=>'facebook_client_id','value'=>env('FACEBOOK_CLIENT_ID', '')]);
        Setting::create(['company_id'=>1,'key'=>'facebook_client_secret','value'=>env('FACEBOOK_CLIENT_SECRET', '')]);
        Setting::create(['company_id'=>1,'key'=>'facebook_status','value'=>1]);

        Setting::create(['company_id'=>1,'key'=>'google_client_id','value'=>env('GOOGLE_CLIENT_ID', '')]);
        Setting::create(['company_id'=>1,'key'=>'google_client_secret','value'=>env('GOOGLE_CLIENT_SECRET', '')]);
        Setting::create(['company_id'=>1,'key'=>'google_status','value'=>1]);

        $this->supperAdminPaymentGateway();

        Setting::create(['company_id'=>2,'key'=>'stripe_publishable_key','value'=>env('STRIPE_PUBLISHABLE_KEY', '')]);
        Setting::create(['company_id'=>2,'key'=>'stripe_secret_key','value'=>env('STRIPE_SECRET_KEY', '')]);
        Setting::create(['company_id'=>2,'key'=>'stripe_status','value'=>1]);

        Setting::create(['company_id'=>2,'key'=>'razorpay_key','value'=>env('RAZORPAY_KEY', '')]);
        Setting::create(['company_id'=>2,'key'=>'razorpay_secret','value'=>env('RAZORPAY_SECRET', '')]);
        Setting::create(['company_id'=>2,'key'=>'razorpay_status','value'=>1]);

        Setting::create(['company_id'=>2,'key'=>'sslcommerz_store_id','value'=>env('SSLCOMMERZ_STORE_ID', '')]);
        Setting::create(['company_id'=>2,'key'=>'sslcommerz_store_password','value'=>env('SSLCOMMERZ_STORE_PASSWORD', '')]);
        Setting::create(['company_id'=>2,'key'=>'sslcommerz_testmode','value'=>1]);
        Setting::create(['company_id'=>2,'key'=>'sslcommerz_status','value'=>1]);

        Setting::create(['company_id'=>2,'key'=>'paypal_client_id','value'=>env('PAYPAL_CLIENT_ID', '')]);
        Setting::create(['company_id'=>2,'key'=>'paypal_client_secret','value'=>env('PAYPAL_CLIENT_SECRET', '')]);
        Setting::create(['company_id'=>2,'key'=>'paypal_mode','value'=>'sandbox']);
        Setting::create(['company_id'=>2,'key'=>'paypal_status','value'=>1]);

        Setting::create(['company_id'=>2,'key'=>'skrill_merchant_email','value'=>env('SKRILL_MERCHANT_EMAIL', '')]);
        Setting::create(['company_id'=>2,'key'=>'skrill_status','value'=>1]);

        Setting::create(['company_id'=>2,'key'=>'bkash_app_id','value'=>env('BKASH_APP_ID', '')]);
        Setting::create(['company_id'=>2,'key'=>'bkash_app_secret','value'=>env('BKASH_APP_SECRET', '')]);
        Setting::create(['company_id'=>2,'key'=>'bkash_username','value'=>env('BKASH_USERNAME', '')]);
        Setting::create(['company_id'=>2,'key'=>'bkash_password','value'=>env('BKASH_PASSWORD', '')]);
        Setting::create(['company_id'=>2,'key'=>'bkash_test_mode','value'=>1]);
        Setting::create(['company_id'=>2,'key'=>'bkash_status','value'=>1]);

        Setting::create(['company_id'=>2,'key'=>'aamarpay_store_id','value'=>env('AAMARPAY_STORE_ID', '')]);
        Setting::create(['company_id'=>2,'key'=>'aamarpay_signature_key','value'=>env('AAMARPAY_SIGNATURE_KEY', '')]);
        Setting::create(['company_id'=>2,'key'=>'aamarpay_sendbox_mode','value'=>1]);
        Setting::create(['company_id'=>2,'key'=>'aamarpay_status','value'=>1]);
    }

    public function supperAdminPaymentGateway()
    {
        Setting::create(['company_id'=>1,'key'=>'stripe_publishable_key','value'=>env('STRIPE_PUBLISHABLE_KEY', '')]);
        Setting::create(['company_id'=>1,'key'=>'stripe_secret_key','value'=>env('STRIPE_SECRET_KEY', '')]);
        Setting::create(['company_id'=>1,'key'=>'stripe_status','value'=>1]);
    }
}