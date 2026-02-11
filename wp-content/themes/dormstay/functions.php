<?php

if (!defined('ABSPATH')) {
    exit;
}

function dormstay_setup(): void
{
    add_theme_support('title-tag');
    add_theme_support('post-thumbnails');
    add_theme_support('woocommerce');

    register_nav_menus([
        'primary' => __('Primary Menu', 'dormstay'),
    ]);
}
add_action('after_setup_theme', 'dormstay_setup');

function dormstay_assets(): void
{
    wp_enqueue_style('dormstay-style', get_stylesheet_uri(), [], '1.0.0');
}
add_action('wp_enqueue_scripts', 'dormstay_assets');

function dormstay_featured_products(int $limit = 6): WP_Query
{
    return new WP_Query([
        'post_type' => 'product',
        'posts_per_page' => $limit,
        'post_status' => 'publish',
    ]);
}
