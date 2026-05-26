WITH A AS
(
    SELECT * FROM {{ ref('dim_listings_cleansed') }}
),
B AS
(
    SELECT * FROM {{ ref('fct_reviews') }}
)

SELECT A.listing_id, A.created_at, B.review_date
FROM A 
INNER JOIN B ON B.listing_id  = A.listing_id
WHERE B.review_date < A.created_at
LIMIT 10
