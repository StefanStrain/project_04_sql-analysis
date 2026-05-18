-- loads csv files into the olist tables
-- order matters because of foreign key constraints:
-- customers > orders > order_items/payments/reviewsmarketing_qualified_leads > closed_deals

copy customers (customer_id, customer_unique_id, customer_zip_code_prefix, customer_city, customer_state)
from '/data/olist_customers_dataset.csv'
with (format csv, header true, delimiter ',', quote '"', escape '"');

copy geolocation (geolocation_zip_code_prefix, geolocation_lat, geolocation_lng, geolocation_city, geolocation_state)
from '/data/olist_geolocation_dataset.csv'
with (format csv, header true, delimiter ',', quote '"', escape '"');

copy sellers (seller_id, seller_zip_code_prefix, seller_city, seller_state)
from '/data/olist_sellers_dataset.csv'
with (format csv, header true, delimiter ',', quote '"', escape '"');

copy products (product_id, product_category_name, product_name_lenght, product_description_lenght, product_photos_qty, product_weight_g, product_length_cm, product_height_cm, product_width_cm)
from '/data/olist_products_dataset.csv'
with (format csv, header true, delimiter ',', quote '"', escape '"');

copy product_category_translation (product_category_name, product_category_name_english)
from '/data/product_category_name_translation.csv'
with (format csv, header true, delimiter ',', quote '"', escape '"');

copy orders (order_id, customer_id, order_status, order_purchase_timestamp, order_approved_at, order_delivered_carrier_date, order_delivered_customer_date, order_estimated_delivery_date)
from '/data/olist_orders_dataset.csv'
with (format csv, header true, delimiter ',', quote '"', escape '"');

copy order_items (order_id, order_item_id, product_id, seller_id, shipping_limit_date, price, freight_value)
from '/data/olist_order_items_dataset.csv'
with (format csv, header true, delimiter ',', quote '"', escape '"');

copy order_payments (order_id, payment_sequential, payment_type, payment_installments, payment_value)
from '/data/olist_order_payments_dataset.csv'
with (format csv, header true, delimiter ',', quote '"', escape '"');

copy order_reviews (review_id, order_id, review_score, review_comment_title, review_comment_message, review_creation_date, review_answer_timestamp)
from '/data/olist_order_reviews_dataset.csv'
with (format csv, header true, delimiter ',', quote '"', escape '"');

-- funnel tables — not part of the core schema, load separately if needed
copy marketing_qualified_leads (mql_id, first_contact_date, landing_page_id, origin)
from '/data/olist_marketing_qualified_leads_dataset.csv'
with (format csv, header true, delimiter ',', quote '"', escape '"');

copy closed_deals (mql_id, seller_id, sdr_id, sr_id, won_date, business_segment, lead_type, lead_behaviour_profile, has_company, has_gtin, average_stock, business_type, declared_product_catalog_size, declared_monthly_revenue)
from '/data/olist_closed_deals_dataset.csv'
with (format csv, header true, delimiter ',', quote '"', escape '"');
