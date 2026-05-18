-- schema setup for the olist e-commerce dataset
-- run once before loading data, indexes are at the bottom

create table if not exists customers (
	customer_id varchar(255) primary key,
	customer_unique_id varchar(255) not null,
	customer_zip_code_prefix varchar(10),
	customer_city varchar(255),
	customer_state varchar(10)
);

create table if not exists geolocation (
	geolocation_zip_code_prefix varchar(10),
	geolocation_lat decimal(10, 8),
	geolocation_lng decimal(11, 8),
	geolocation_city varchar(255),
	geolocation_state varchar(10)
);

create table if not exists sellers (
	seller_id varchar(255) primary key,
	seller_zip_code_prefix varchar(10),
	seller_city varchar(255),
	seller_state varchar(10)
);

create table if not exists products (
	product_id varchar(255) primary key,
	product_category_name varchar(255),
	product_name_lenght int,
	product_description_lenght int,
	product_photos_qty int,
	product_weight_g decimal(10, 2),
	product_length_cm decimal(10, 2),
	product_height_cm decimal(10, 2),
	product_width_cm decimal(10, 2)
);

create table if not exists product_category_translation (
	product_category_name varchar(255) primary key,
	product_category_name_english varchar(255)
);

create table if not exists orders (
	order_id varchar(255) primary key,
	customer_id varchar(255) not null references customers(customer_id),
	order_status varchar(50),
	order_purchase_timestamp timestamp,
	order_approved_at timestamp,
	order_delivered_carrier_date timestamp,
	order_delivered_customer_date timestamp,
	order_estimated_delivery_date timestamp
);

create table if not exists order_items (
	order_item_id int,
	order_id varchar(255) not null references orders(order_id),
	product_id varchar(255) references products(product_id),
	seller_id varchar(255) references sellers(seller_id),
	shipping_limit_date timestamp,
	price decimal(10, 2),
	freight_value decimal(10, 2),
	primary key (order_id, order_item_id)
);

create table if not exists order_payments (
	order_id varchar(255) not null references orders(order_id),
	payment_sequential int,
	payment_type varchar(50),
	payment_installments int,
	payment_value decimal(10, 2),
	primary key (order_id, payment_sequential)
);

create table if not exists order_reviews (
	review_id varchar(255),
	order_id varchar(255) references orders(order_id),
	review_score int,
	review_comment_title text,
	review_comment_message text,
	review_creation_date timestamp,
	review_answer_timestamp timestamp
);

-- top of funnel, leads who showed interest in becoming sellers
create table if not exists marketing_qualified_leads (
	mql_id varchar(255) primary key,
	first_contact_date date,
	landing_page_id varchar(255),
	origin varchar(50)
);

-- seller_id is not fk-constrained - not all closed deals map to a seller in the sellers table
create table if not exists closed_deals (
	mql_id varchar(255) primary key references marketing_qualified_leads(mql_id),
	seller_id varchar(255),
	sdr_id varchar(255),
	sr_id varchar(255),
	won_date timestamp,
	business_segment varchar(255),
	lead_type varchar(255),
	lead_behaviour_profile varchar(255),
	has_company varchar(10),
	has_gtin varchar(10),
	average_stock varchar(50),
	business_type varchar(50),
	declared_product_catalog_size decimal(12, 2),
	declared_monthly_revenue decimal(14, 2)
);

-- indexes for columns most used in joins and filters
create index if not exists idx_customers_state on customers(customer_state);
create index if not exists idx_orders_customer_id on orders(customer_id);
create index if not exists idx_orders_status on orders(order_status);
create index if not exists idx_order_items_product on order_items(product_id);
create index if not exists idx_order_items_seller on order_items(seller_id);
create index if not exists idx_products_category on products(product_category_name);
create index if not exists idx_reviews_score on order_reviews(review_score);
create index if not exists idx_mql_origin on marketing_qualified_leads(origin);
create index if not exists idx_mql_first_contact on marketing_qualified_leads(first_contact_date);
create index if not exists idx_closed_deals_seller on closed_deals(seller_id);
create index if not exists idx_closed_deals_segment on closed_deals(business_segment);
