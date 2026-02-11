#!/usr/bin/env bash
set -euo pipefail

SITE_URL="${WP_SITE_URL:-http://localhost:8080}"
SITE_TITLE="${WP_SITE_TITLE:-DormBook}"
ADMIN_USER="${WP_ADMIN_USER:-admin}"
ADMIN_PASSWORD="${WP_ADMIN_PASSWORD:-admin12345}"
ADMIN_EMAIL="${WP_ADMIN_EMAIL:-admin@example.com}"

cd /var/www/html

until wp core is-installed --allow-root >/dev/null 2>&1 || wp db check --allow-root >/dev/null 2>&1; do
  echo "Waiting for WordPress database..."
  sleep 5
done

if ! wp core is-installed --allow-root >/dev/null 2>&1; then
  wp core install \
    --url="$SITE_URL" \
    --title="$SITE_TITLE" \
    --admin_user="$ADMIN_USER" \
    --admin_password="$ADMIN_PASSWORD" \
    --admin_email="$ADMIN_EMAIL" \
    --skip-email \
    --allow-root
fi

wp plugin install woocommerce --activate --allow-root
wp theme activate dormstay --allow-root

HOME_PAGE_ID=$(wp post list --post_type=page --title="Dorm Deals" --field=ID --allow-root)
if [ -z "$HOME_PAGE_ID" ]; then
  HOME_PAGE_ID=$(wp post create --post_type=page --post_title="Dorm Deals" --post_status=publish --porcelain --allow-root)
fi

SHOP_PAGE_ID=$(wp post list --post_type=page --title="Rooms" --field=ID --allow-root)
if [ -z "$SHOP_PAGE_ID" ]; then
  SHOP_PAGE_ID=$(wp post create --post_type=page --post_title="Rooms" --post_status=publish --porcelain --allow-root)
fi

wp option update show_on_front page --allow-root
wp option update page_on_front "$HOME_PAGE_ID" --allow-root
wp option update page_for_posts 0 --allow-root
wp option update woocommerce_shop_page_id "$SHOP_PAGE_ID" --allow-root

if ! wp menu list --fields=name --format=csv --allow-root | grep -q 'Main Menu'; then
  wp menu create "Main Menu" --allow-root
  wp menu item add-post main-menu "$HOME_PAGE_ID" --allow-root
  wp menu item add-post main-menu "$SHOP_PAGE_ID" --allow-root
  wp menu location assign main-menu primary --allow-root
fi

if [ "$(wp wc product list --user="$ADMIN_USER" --allow-root --format=count)" -eq 0 ]; then
  wp wc product create --user="$ADMIN_USER" --allow-root --name="City Center Mixed Dorm" --type=simple --regular_price=22 --description="8-bed mixed dorm with lockers, lounge, and free Wi-Fi." --short_description="Shared dorm in city center" --categories='[{"name":"Dorm Rooms"}]'
  wp wc product create --user="$ADMIN_USER" --allow-root --name="Female Dorm - Riverside Hostel" --type=simple --regular_price=28 --description="6-bed female-only dorm with breakfast and laundry access." --short_description="Female-only dorm room" --categories='[{"name":"Dorm Rooms"}]'
  wp wc product create --user="$ADMIN_USER" --allow-root --name="Private Twin Hostel Room" --type=simple --regular_price=49 --description="Private twin room in social hostel, ensuite bathroom included." --short_description="Private hostel twin room" --categories='[{"name":"Hostel Rooms"}]'
fi

echo "DormBook is ready at ${SITE_URL}"
