CREATE DATABASE neurality;
USE neurality;

-- 1. USERS TABLE
CREATE TABLE users (
    user_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    country VARCHAR(30),
    signup_date DATE,
    plan VARCHAR(20)
);

-- 2. MODELS TABLE
CREATE TABLE models (
    model_id INT PRIMARY KEY,
    model_name VARCHAR(50),
    provider VARCHAR(30),
    model_type VARCHAR(20),
    context_window INT,
    cost_per_1k_tokens DECIMAL(8,5),
    release_date DATE
);

-- 3. API REQUESTS TABLE
CREATE TABLE api_requests (
    request_id INT PRIMARY KEY,
    user_id INT,
    model_id INT,
    request_ts TIMESTAMP,
    prompt_tokens INT,
    completion_tokens INT,
    latency_ms INT,
    status VARCHAR(10),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (model_id) REFERENCES models(model_id)
);

-- 4. DATASETS TABLE
CREATE TABLE datasets (
    dataset_id INT PRIMARY KEY,
    owner_id INT,
    name VARCHAR(60),
    domain VARCHAR(30),
    rows_count INT,
    created_at DATE,
    FOREIGN KEY (owner_id) REFERENCES users(user_id)
);

-- 5. EXPERIMENTS TABLE
CREATE TABLE experiments (
    experiment_id INT PRIMARY KEY,
    user_id INT,
    model_id INT,
    dataset_id INT,
    started_at DATE,
    accuracy DECIMAL(4,3),
    f1_score DECIMAL(4,3),
    status VARCHAR(12),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (model_id) REFERENCES models(model_id),
    FOREIGN KEY (dataset_id) REFERENCES datasets(dataset_id)
);

-- 6. FEEDBACK TABLE
CREATE TABLE feedback (
    feedback_id INT PRIMARY KEY,
    request_id INT,
    rating INT,
    comment VARCHAR(100),
    created_at DATE,
    FOREIGN KEY (request_id) REFERENCES api_requests(request_id)
);

INSERT INTO users VALUES
(1, 'Aarav Sharma', 'aarav@gmail.com', 'India', '2024-11-02', 'Pro'),
(2, 'Meera Iyer', 'meera.iyer@outlook.com', 'India', '2025-01-15', 'Free'),
(3, 'John Carter', 'john.c@gmail.com', 'USA', '2024-09-20', 'Enterprise'),
(4, 'Sofia Rossi', 'sofia@rossi.ai', 'Italy', '2025-03-08', 'Pro'),
(5, 'Liam Chen', 'liam.chen@gmail.com', 'Singapore', '2025-04-22', 'Free'),
(6, 'Priya Nair', 'priya.nair@techcorp.in', 'India', '2025-05-10', 'Enterprise'),
(7, 'Emma Wilson', 'emma.w@yahoo.com', 'UK', '2025-06-01', 'Free'),
(8, 'Arjun Patel', 'arjun.p@gmail.com', 'USA', '2024-12-12', 'Pro'),
(9, 'Kenji Tanaka', 'kenji.t@gmail.com', 'Japan', '2025-02-18', 'Free'),
(10, 'Aarav S', 'aarav@gmail.com', 'India', '2025-06-15', 'Free');

INSERT INTO models VALUES
(1, 'GPT-4o', 'OpenAI', 'LLM', 128000, 0.00500, '2024-05-13'),
(2, 'Claude 3.5 Sonnet', 'Anthropic', 'LLM', 200000, 0.00300, '2024-06-20'),
(3, 'Llama 3 70B', 'Meta', 'LLM', 8192, 0.00090, '2024-04-18'),
(4, 'text-embedding-3-large', 'OpenAI', 'Embedding', 8191, 0.00013, '2024-01-25'),
(5, 'Gemini 1.5 Pro', 'Google', 'LLM', 1000000, 0.00350, '2024-02-15'),
(6, 'CLIP ViT-L/14', 'OpenAI', 'Vision', 77, 0.00020, '2021-01-05');

INSERT INTO api_requests VALUES
(1, 1, 1, '2025-04-03 09:15:00', 850, 420, 1200, 'success'),
(2, 1, 2, '2025-04-10 14:02:00', 1200, 650, 980, 'success'),
(3, 3, 5, '2025-04-12 11:30:00', 5400, 1100, 2300, 'success'),
(4, 2, 3, '2025-04-18 16:45:00', 300, 150, 450, 'success'),
(5, 3, 1, '2025-04-25 10:05:00', 2200, 900, 1650, 'error'),
(6, 4, 2, '2025-05-02 13:20:00', 1500, 700, 890, 'success'),
(7, 1, 2, '2025-05-06 08:50:00', 950, 500, 760, 'success'),
(8, 8, 4, '2025-05-09 19:10:00', 4000, 0, 120, 'success'),
(9, 3, 2, '2025-05-14 15:35:00', 6100, 1800, 2100, 'success'),
(10, 5, 3, '2025-05-17 21:00:00', 400, 200, 30000, 'timeout'),
(11, 6, 5, '2025-05-21 10:40:00', 3300, 1200, 1900, 'success'),
(12, 2, 3, '2025-05-28 12:15:00', 350, 180, 420, 'success'),
(13, 4, 1, '2025-06-03 09:55:00', 1800, 800, 1400, 'success'),
(14, 1, 5, '2025-06-07 17:25:00', 2500, 1000, 1750, 'error'),
(15, 6, 2, '2025-06-11 11:10:00', 4200, 1500, 1300, 'success'),
(16, 7, 3, '2025-06-14 20:30:00', 250, 120, 8500, 'timeout'),
(17, 3, 1, '2025-06-18 14:45:00', 3900, 1300, 1550, 'success'),
(18, 8, 2, '2025-06-22 10:20:00', 1100, 600, 820, 'success'),
(19, 5, 6, '2025-06-25 18:05:00', 77, 0, 95, 'success'),
(20, 4, 2, '2025-06-29 16:00:00', 2000, 950, 1100, 'success');

INSERT INTO datasets VALUES
(1, 3, 'Customer Support Tickets', 'NLP', 250000, '2025-01-10'),
(2, 6, 'Medical Imaging Scans', 'Computer Vision', 48000, '2025-02-05'),
(3, 1, 'Product Reviews', 'NLP', 120000, '2025-03-12'),
(4, 4, 'Fraud Transactions', 'Tabular', 1500000, '2025-03-28'),
(5, 8, 'Legal Contracts QA', 'NLP', 9500, '2025-04-15'),
(6, 2, 'Stock Price History', 'Time Series', 730000, '2025-05-20');

INSERT INTO experiments VALUES
(1, 3, 1, 1, '2025-04-05', 0.872, 0.851, 'completed'),
(2, 3, 2, 1, '2025-05-15', 0.901, 0.889, 'completed'),
(3, 6, 6, 2, '2025-04-20', 0.934, 0.921, 'completed'),
(4, 1, 3, 3, '2025-04-28', 0.812, 0.795, 'completed'),
(5, 1, 2, 3, '2025-06-02', 0.788, 0.770, 'completed'),
(6, 4, 5, 4, '2025-05-10', 0.957, 0.940, 'completed'),
(7, 8, 4, 5, '2025-05-25', NULL, NULL, 'running'),
(8, 6, 5, 2, '2025-06-12', 0.948, 0.930, 'completed'),
(9, 3, 5, 1, '2025-06-20', NULL, NULL, 'failed'),
(10, 4, 1, 4, '2025-06-24', 0.962, 0.951, 'completed');

INSERT INTO feedback VALUES
(1, 1, 5, 'Accurate and concise', '2025-04-03'),
(2, 2, 4, 'Good reasoning', '2025-04-10'),
(3, 3, 3, 'Too verbose', '2025-04-12'),
(4, 5, 1, 'Request failed', '2025-04-25'),
(5, 6, 5, 'Excellent code output', '2025-05-02'),
(6, 9, 4, 'Handled long context well', '2025-05-14'),
(7, 10, 2, 'Timed out', '2025-05-17'),
(8, 13, 4, NULL, '2025-06-03'),
(9, 15, 5, 'Great summary', '2025-06-11'),
(10, 16, 1, 'Too slow', '2025-06-14');

-- Verify row counts
SELECT 'users' AS table_name, COUNT(*) AS total FROM users
UNION ALL SELECT 'models', COUNT(*) FROM models
UNION ALL SELECT 'api_requests', COUNT(*) FROM api_requests
UNION ALL SELECT 'datasets', COUNT(*) FROM datasets
UNION ALL SELECT 'experiments', COUNT(*) FROM experiments
UNION ALL SELECT 'feedback', COUNT(*) FROM feedback;

SELECT * FROM users;
SELECT * FROM models;
SELECT * FROM api_requests;
SELECT * FROM datasets;
SELECT * FROM experiments;
SELECT * FROM feedback;
-- EASY(1-15)
-- 1
SELECT * FROM users WHERE plan = "Pro";
-- 2
SELECT model_name,provider,context_window FROM models 
WHERE model_type = "LLM" 
ORDER BY context_window DESC;
-- 3
SELECT COUNT(*) AS total FROM api_requests;
-- 4
SELECT * FROM api_requests WHERE status = "error";
-- 5 
SELECT DISTINCT(country) FROM users;
-- 6
SELECT * FROM models WHERE cost_per_1k_tokens BETWEEN 0.001 AND 0.01;
-- 7 
SELECT * FROM datasets WHERE rows_count > 100000;
-- 8
SELECT * FROM users WHERE email LIKE "%@gmail.com";
-- 9
SELECT * FROM api_requests ORDER BY latency_ms DESC LIMIT 5;
-- 10
SELECT request_id,
	   prompt_tokens + completion_tokens AS total_tokens 
FROM api_requests;
-- 11
SELECT plan,COUNT(plan) AS NUMBER_OF_USERS 
 FROM users GROUP BY plan;
-- 12
SELECT ROUND(AVG(rating),2) AS average_rating FROM feedback;
-- 13
SELECT * FROM experiments WHERE accuracy IS NULL;
-- In SQL, you cannot use accuracy = NULL because NULL represents a missing or unknown value, not a normal value.
-- 14
SELECT * FROM models WHERE YEAR(release_date) = 2024;
-- 15
SELECT * FROM users
WHERE signup_date >= DATE_SUB('2025-06-30', INTERVAL 90 DAY)
AND signup_date <= '2025-06-30';

-- MEDIUM
-- 16
SELECT m.model_name,
       COUNT(a.request_id) AS number_of_api_requests,
       AVG(a.latency_ms) AS average_latency
FROM models m 
JOIN api_requests a 
ON m.model_id = a.model_id
GROUP BY m.model_name;
-- 17
SELECT u.*
FROM users u
LEFT JOIN api_requests a
ON u.user_id = a.user_id
WHERE a.user_id IS NULL;
SELECT *
FROM users u
WHERE NOT EXISTS (
    SELECT 1
    FROM api_requests a
    WHERE a.user_id = u.user_id
);
-- 18
SELECT 
    u.user_id,
    u.name,
    SUM(a.prompt_tokens + a.completion_tokens) AS total_tokens
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.user_id, u.name
HAVING SUM(a.prompt_tokens + a.completion_tokens) > 5000;
-- 19
SELECT
    m.model_name,
    COUNT(*) AS total_requests,
    SUM(CASE 
        WHEN a.status != 'success' THEN 1
        ELSE 0
    END) AS non_success_requests,
    ROUND(
        SUM(CASE 
            WHEN a.status != 'success' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS error_rate
FROM models m
JOIN api_requests a
    ON m.model_id = a.model_id
GROUP BY m.model_name;
-- 20
SELECT
    u.user_id,
    u.name,
    SUM(
        (a.prompt_tokens + a.completion_tokens) / 1000.0
        * m.cost_per_1k_tokens
    ) AS total_spend
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
JOIN models m
    ON a.model_id = m.model_id
GROUP BY u.user_id, u.name
ORDER BY total_spend DESC;
-- 21
SELECT provider,
       COUNT(*) AS number_of_models,
       AVG(context_window) AS average_window
FROM models
GROUP BY provider;
-- 22
SELECT e.*,u.name,m.model_name,d.name
FROM experiments e
JOIN users u 
ON e.user_id = u.user_id
JOIN models m 
ON e.model_id = m.model_id
JOIN datasets d
ON e.dataset_id = d.dataset_id;
-- 23
SELECT m.model_name,AVG(f.rating) AS average_Rating
FROM feedback f 
JOIN api_requests a
ON f.request_id = a.request_id
JOIN models m
ON a.model_id = m.model_id
GROUP BY m.model_name
ORDER BY average_rating DESC LIMIT 1;
-- 24
SELECT
    DATE_FORMAT(request_ts, '%Y-%m') AS request_month,
    COUNT(*) AS total_requests
FROM api_requests
GROUP BY DATE_FORMAT(request_ts, '%Y-%m')
ORDER BY request_month;
-- 25 
SELECT
    u.user_id,
    u.name,
    COUNT(DISTINCT a.model_id) AS total_models
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.user_id, u.name
HAVING COUNT(DISTINCT a.model_id) >= 2;
-- 26
SELECT d.*
FROM datasets d
LEFT JOIN experiments e
    ON d.dataset_id = e.dataset_id
WHERE e.dataset_id IS NULL;
SELECT *
FROM datasets
WHERE dataset_id NOT IN (
    SELECT dataset_id
    FROM experiments
    WHERE dataset_id IS NOT NULL
);
-- 27
SELECT
    CASE
        WHEN latency_ms < 500 THEN 'Fast'
        WHEN latency_ms BETWEEN 500 AND 1500 THEN 'Moderate'
        WHEN latency_ms > 1500 THEN 'Slow'
    END AS latency_category,
    COUNT(*) AS total_requests
FROM api_requests
GROUP BY latency_category;
-- 28
SELECT MAX(f1_score) AS second_highest FROM experiments 
WHERE status = 'completed'
AND f1_score < ( 
SELECT MAX(f1_score) FROM experiments 
WHERE status = 'completed');
-- 29
SELECT u.country,
     COUNT(u.name) AS total_of_users,
     COUNT(a.request_id) AS total_of_requests 
FROM users u
LEFT JOIN api_requests a
ON u.user_id = a.user_id
GROUP BY u.country;
-- 30
SELECT
    m.model_name,
    a.prompt_tokens,
    a.latency_ms,
    f.comment
FROM api_requests a
JOIN feedback f
    ON a.request_id = f.request_id
JOIN models m
    ON a.model_id = m.model_id
WHERE f.rating <= 2;
-- 31
WITH user_spend AS (
    SELECT
        u.user_id,
        u.name,
        SUM(
            (a.prompt_tokens + a.completion_tokens) / 1000.0
            * m.cost_per_1k_tokens
        ) AS total_spend
    FROM users u
    JOIN api_requests a
        ON u.user_id = a.user_id
    JOIN models m
        ON a.model_id = m.model_id
    GROUP BY u.user_id, u.name
)
SELECT *
FROM user_spend
WHERE total_spend > (
    SELECT AVG(total_spend)
    FROM user_spend
);
-- 32
SELECT
    email,
    COUNT(*) AS occurrences
FROM users
GROUP BY email
HAVING COUNT(*) > 1;
-- 33
SELECT
    user_id,
    MAX(request_ts) AS most_recent_request,
    DATEDIFF(
        '2025-06-30',
        MAX(request_ts)
    ) AS days_since_request
FROM api_requests
GROUP BY user_id;
-- 34
SELECT
    u.plan,
    COUNT(a.request_id) AS total_requests,
    ROUND(
        COUNT(a.request_id) * 100.0 /
        (SELECT COUNT(*) FROM api_requests),
        2
    ) AS request_percentage
FROM users u
JOIN api_requests a
    ON u.user_id = a.user_id
GROUP BY u.plan;
-- 35 
SELECT owner_id
FROM datasets
EXCEPT
SELECT user_id
FROM experiments;
SELECT *
FROM users u
WHERE EXISTS (
    SELECT 1
    FROM datasets d
    WHERE d.owner_id = u.user_id
)
AND NOT EXISTS (
    SELECT 1
    FROM experiments e
    WHERE e.user_id = u.user_id
);
-- HARD(36-50)
-- 36
SELECT
    model_name,
    provider,
    total_tokens,
    DENSE_RANK() OVER (
        PARTITION BY provider
        ORDER BY total_tokens DESC
    ) AS model_rank
FROM (
    SELECT
        m.model_id,
        m.model_name,
        m.provider,
        SUM(a.prompt_tokens + a.completion_tokens) AS total_tokens
    FROM models m
    JOIN api_requests a
        ON m.model_id = a.model_id
    GROUP BY m.model_id, m.model_name, m.provider
) AS model_totals;
-- 37
SELECT
    user_id,
    request_id,
    request_ts,
    prompt_tokens,
    completion_tokens,
    SUM(prompt_tokens + completion_tokens) OVER (
        PARTITION BY user_id
        ORDER BY request_ts, request_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total_tokens
FROM api_requests;
-- 38
SELECT
    model_id,
    request_id,
    request_ts,
    latency_ms,
    ROUND(
        AVG(latency_ms) OVER (
            PARTITION BY model_id
            ORDER BY request_ts, request_id
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2
    ) AS moving_average_latency
FROM api_requests;
-- 39
WITH ranked_requests AS (
    SELECT
        a.user_id,
        m.model_name,
        a.request_ts,
        ROW_NUMBER() OVER (
            PARTITION BY a.user_id
            ORDER BY a.request_ts, a.request_id
        ) AS rn
    FROM api_requests a
    JOIN models m
        ON a.model_id = m.model_id
)
SELECT
    user_id,
    model_name,
    request_ts
FROM ranked_requests
WHERE rn = 1;
-- 40
WITH request_gaps AS (
    SELECT
        user_id,
        request_id,
        request_ts,
        DATEDIFF(
            request_ts,
            LAG(request_ts) OVER (
                PARTITION BY user_id
                ORDER BY request_ts, request_id
            )
        ) AS gap_days
    FROM api_requests
)
SELECT
    user_id,
    request_id,
    request_ts,
    gap_days,
    ROUND(
        AVG(gap_days) OVER (
            PARTITION BY user_id
        ), 2
    ) AS average_gap_days
FROM request_gaps;
-- 41
WITH ranked_experiments AS (
    SELECT
        e.experiment_id,
        e.dataset_id,
        d.domain,
        e.f1_score,
        DENSE_RANK() OVER (
            PARTITION BY d.domain
            ORDER BY e.f1_score DESC
        ) AS experiment_rank
    FROM experiments e
    JOIN datasets d
        ON e.dataset_id = d.dataset_id
)
SELECT *
FROM ranked_experiments
WHERE experiment_rank <= 2;
-- 42
WITH user_months AS (
    SELECT DISTINCT
        user_id,
        DATE_FORMAT(request_ts, '%Y-%m-01') AS request_month
    FROM api_requests
),
previous_months AS (
    SELECT
        user_id,
        request_month,
        LAG(request_month) OVER (
            PARTITION BY user_id
            ORDER BY request_month
        ) AS previous_month
    FROM user_months
)
SELECT DISTINCT user_id
FROM previous_months
WHERE previous_month = DATE_FORMAT(
    DATE_SUB(request_month, INTERVAL 1 MONTH),
    '%Y-%m-01'
);
-- 43 
WITH model_latency AS (
    SELECT
        a.request_id,
        m.model_name,
        a.latency_ms,
        AVG(a.latency_ms) OVER (
            PARTITION BY a.model_id
        ) AS average_latency
    FROM api_requests a
    JOIN models m
        ON a.model_id = m.model_id
)
SELECT
    model_name,
    latency_ms,
    ROUND(average_latency, 2) AS average_latency
FROM model_latency
WHERE latency_ms > 2 * average_latency;
SELECT
    m.model_name,
    a.latency_ms,
    (
        SELECT AVG(a2.latency_ms)
        FROM api_requests a2
        WHERE a2.model_id = a.model_id
    ) AS average_latency
FROM api_requests a
JOIN models m
    ON a.model_id = m.model_id
WHERE a.latency_ms > 2 * (
    SELECT AVG(a2.latency_ms)
    FROM api_requests a2
    WHERE a2.model_id = a.model_id
);
-- 44
WITH monthly_tokens AS (
    SELECT
        DATE_FORMAT(request_ts, '%Y-%m') AS request_month,
        SUM(prompt_tokens + completion_tokens) AS total_tokens
    FROM api_requests
    GROUP BY DATE_FORMAT(request_ts, '%Y-%m')
),
previous_month AS (
    SELECT
        request_month,
        total_tokens,
        LAG(total_tokens) OVER (
            ORDER BY request_month
        ) AS previous_tokens
    FROM monthly_tokens
)
SELECT
    request_month,
    total_tokens,
    previous_tokens,
    ROUND(
        (total_tokens - previous_tokens) * 100.0
        / NULLIF(previous_tokens, 0),
        2
    ) AS growth_percentage
FROM previous_month;
-- 45
SELECT
    user_id,
    SUM(CASE
        WHEN status = 'success' THEN 1
        ELSE 0
    END) AS success_count,

    SUM(CASE
        WHEN status = 'error' THEN 1
        ELSE 0
    END) AS error_count,

    SUM(CASE
        WHEN status = 'timeout' THEN 1
        ELSE 0
    END) AS timeout_count

FROM api_requests
GROUP BY user_id;
-- 46
WITH user_spend AS (
    SELECT
        u.user_id,
        u.name,
        SUM(
            (a.prompt_tokens + a.completion_tokens)
            / 1000.0 * m.cost_per_1k_tokens
        ) AS total_spend
    FROM users u
    JOIN api_requests a
        ON u.user_id = a.user_id
    JOIN models m
        ON a.model_id = m.model_id
    GROUP BY u.user_id, u.name
),
spend_quartiles AS (
    SELECT
        user_id,
        name,
        total_spend,
        NTILE(4) OVER (
            ORDER BY total_spend DESC
        ) AS spend_quartile
    FROM user_spend
)
SELECT *
FROM spend_quartiles
WHERE spend_quartile = 1;
-- 47 
WITH first_requests AS (
    SELECT
        user_id,
        MIN(request_ts) AS first_request_date
    FROM api_requests
    GROUP BY user_id
)
SELECT
    DATE_FORMAT(u.signup_date, '%Y-%m') AS signup_cohort,
    COUNT(*) AS total_users
FROM users u
JOIN first_requests f
    ON u.user_id = f.user_id
WHERE DATEDIFF(
    f.first_request_date,
    u.signup_date
) BETWEEN 0 AND 30
GROUP BY DATE_FORMAT(u.signup_date, '%Y-%m')
ORDER BY signup_cohort;
-- 48
WITH RECURSIVE june_dates AS (
    SELECT DATE('2025-06-01') AS request_day

    UNION ALL

    SELECT DATE_ADD(request_day, INTERVAL 1 DAY)
    FROM june_dates
    WHERE request_day < '2025-06-30'
)
SELECT
    j.request_day,
    COUNT(a.request_id) AS total_requests
FROM june_dates j
LEFT JOIN api_requests a
    ON DATE(a.request_ts) = j.request_day
GROUP BY j.request_day
ORDER BY j.request_day;
-- 49
WITH experiment_comparison AS (
    SELECT
        experiment_id,
        user_id,
        dataset_id,
        accuracy,

        LAG(accuracy) OVER (
            PARTITION BY user_id, dataset_id
            ORDER BY experiment_id
        ) AS previous_accuracy

    FROM experiments
)
SELECT
    experiment_id,
    user_id,
    dataset_id,
    accuracy,
    previous_accuracy,

    CASE
        WHEN accuracy < previous_accuracy
            THEN 'Decreased'
        ELSE 'No Decrease'
    END AS regression_status

FROM experiment_comparison;
-- 50
WITH model_metrics AS (
    SELECT
        m.model_id,
        m.model_name,

        AVG(f.rating) AS avg_rating,

        SUM(
            CASE
                WHEN a.status != 'success' THEN 1
                ELSE 0
            END
        ) * 100.0 / NULLIF(COUNT(a.request_id), 0)
        AS error_rate,

        AVG(a.latency_ms) AS avg_latency

    FROM models m
    LEFT JOIN api_requests a
        ON m.model_id = a.model_id
    LEFT JOIN feedback f
        ON a.request_id = f.request_id
    GROUP BY m.model_id, m.model_name
),

normalized_metrics AS (
    SELECT
        *,

        CASE
            WHEN MAX(avg_rating) OVER() =
                 MIN(avg_rating) OVER() THEN 1
            ELSE
                (avg_rating - MIN(avg_rating) OVER())
                / NULLIF(
                    MAX(avg_rating) OVER()
                    - MIN(avg_rating) OVER(), 0
                )
        END AS normalized_rating,

        CASE
            WHEN MAX(error_rate) OVER() =
                 MIN(error_rate) OVER() THEN 1
            ELSE
                1 - (
                    (error_rate - MIN(error_rate) OVER())
                    / NULLIF(
                        MAX(error_rate) OVER()
                        - MIN(error_rate) OVER(), 0
                    )
                )
        END AS normalized_error,

        CASE
            WHEN MAX(avg_latency) OVER() =
                 MIN(avg_latency) OVER() THEN 1
            ELSE
                1 - (
                    (avg_latency - MIN(avg_latency) OVER())
                    / NULLIF(
                        MAX(avg_latency) OVER()
                        - MIN(avg_latency) OVER(), 0
                    )
                )
        END AS normalized_latency

    FROM model_metrics
),

composite_scores AS (
    SELECT
        *,
        (
            normalized_rating
            + normalized_error
            + normalized_latency
        ) / 3 AS composite_score
    FROM normalized_metrics
)

SELECT
    model_name,
    ROUND(avg_rating, 2) AS avg_rating,
    ROUND(error_rate, 2) AS error_rate,
    ROUND(avg_latency, 2) AS avg_latency,
    ROUND(normalized_rating, 3) AS normalized_rating,
    ROUND(normalized_error, 3) AS normalized_error,
    ROUND(normalized_latency, 3) AS normalized_latency,
    ROUND(composite_score, 3) AS composite_score,

    RANK() OVER (
        ORDER BY composite_score DESC
    ) AS model_rank

FROM composite_scores
ORDER BY model_rank;