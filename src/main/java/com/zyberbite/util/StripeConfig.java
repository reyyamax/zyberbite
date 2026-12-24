package com.zyberbite.util;

/**
 * Stripe TEST keys. Get yours at https://dashboard.stripe.com/test/apikeys
 *
 * Use test card 4242 4242 4242 4242, any future expiry, any CVC.
 * For real apps read these from environment variables, never hardcode.
 */
public class StripeConfig {
    public static final String PUBLISHABLE_KEY =
            System.getenv().getOrDefault("STRIPE_PUBLISHABLE_KEY", "pk_test_REPLACE_ME");
    public static final String SECRET_KEY =
            System.getenv().getOrDefault("STRIPE_SECRET_KEY", "sk_test_REPLACE_ME");
    public static final String CURRENCY = "usd";   // Stripe test mode; LKR not supported in test
}
