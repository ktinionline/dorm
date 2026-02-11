<?php
if (!defined('ABSPATH')) {
    exit;
}

get_header();
?>
<main class="section">
    <div class="wrap">
        <?php while (have_posts()) : ?>
            <?php the_post(); ?>
            <?php wc_get_template_part('content', 'single-product'); ?>
        <?php endwhile; ?>
    </div>
</main>
<?php get_footer(); ?>
