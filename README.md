# DormBook (WordPress + WooCommerce)

This repository now includes a Docker-based WordPress setup for a **Booking.com-style dorm & hostel booking site** powered by WooCommerce.

## What is included

- WordPress + MariaDB local stack via Docker Compose.
- Automated bootstrap script using WP-CLI.
- WooCommerce installation and activation.
- Custom `DormStay` theme with:
  - Booking-style hero/search UI.
  - Featured dorm/hostel listing cards on the homepage.
  - WooCommerce shop and single-product templates.
- Sample products (dorm beds and hostel rooms) created during bootstrap.

## Quick start

1. Copy environment values:
   ```bash
   cp .env.example .env
   ```

2. Start services:
   ```bash
   docker compose up -d db wordpress
   ```

3. Run bootstrap (installs WP, activates WooCommerce/theme, seeds data):
   ```bash
   docker compose run --rm \
     -e WP_SITE_URL=http://localhost:8080 \
     -e WP_SITE_TITLE="DormBook" \
     -e WP_ADMIN_USER=admin \
     -e WP_ADMIN_PASSWORD=admin12345 \
     -e WP_ADMIN_EMAIL=admin@example.com \
     wpcli
   ```

4. Open the site at [http://localhost:8080](http://localhost:8080).

## Useful commands

- Stop environment:
  ```bash
  docker compose down
  ```

- Stop and remove volumes (full reset):
  ```bash
  docker compose down -v
  ```

## Notes

- This is a starter implementation with WooCommerce products representing bookable rooms/beds.
- For production-grade availability calendars and payment workflows, add a dedicated booking plugin and gateway integrations.
