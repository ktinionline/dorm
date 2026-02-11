<?php
if (!defined('ABSPATH')) {
    exit;
}

get_header();
?>
<section class="hero">
    <div class="wrap">
        <h1>Find your next hostel stay in minutes</h1>
        <p>Booking.com-inspired search for backpackers, students, and digital nomads who need affordable dorm beds and hostel rooms.</p>

        <form class="search-card" action="<?php echo esc_url(wc_get_page_permalink('shop')); ?>" method="get">
            <input type="text" name="location" placeholder="Where are you going?" aria-label="Destination">
            <input type="date" name="checkin" aria-label="Check-in date">
            <input type="date" name="checkout" aria-label="Check-out date">
            <select name="guests" aria-label="Guests">
                <option value="1">1 guest</option>
                <option value="2">2 guests</option>
                <option value="3">3 guests</option>
                <option value="4">4+ guests</option>
            </select>
            <button type="submit">Search rooms</button>
        </form>
    </div>
</section>

<section class="section">
    <div class="wrap">
        <h2>Popular dorm and hostel stays</h2>
        <div class="card-grid">
            <?php
            $products = dormstay_featured_products(6);
            if ($products->have_posts()) :
                while ($products->have_posts()) :
                    $products->the_post();
                    $product = wc_get_product(get_the_ID());
                    ?>
                    <article class="property-card">
                        <div class="thumb"></div>
                        <div class="content">
                            <h3><?php the_title(); ?></h3>
                            <p><?php echo esc_html(wp_trim_words(get_the_excerpt(), 14)); ?></p>
                            <div class="price">From <?php echo wp_kses_post($product ? $product->get_price_html() : ''); ?> / night</div>
                        </div>
                    </article>
                    <?php
                endwhile;
                wp_reset_postdata();
            else :
                ?>
                <article class="property-card">
                    <div class="content">
                        <h3>Your catalog will appear here</h3>
                        <p>Run the setup command to import sample dorm rooms into WooCommerce.</p>
                    </div>
                </article>
            <?php endif; ?>
        </div>
    </div>
</section>
<?php get_footer(); ?>
