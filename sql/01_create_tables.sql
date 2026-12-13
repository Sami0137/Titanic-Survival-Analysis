-- =====================================================
-- PROJECT: Titanic Survival Analysis
-- FILE: 01_create_tables.sql
-- PURPOSE: Create Titanic database tables
-- =====================================================

-- TABLE 1: Training dataset

CREATE TABLE public.train_passengers (
    passenger_id INTEGER PRIMARY KEY,

    survived SMALLINT NOT NULL
        CHECK (survived IN (0, 1)),

    pclass SMALLINT NOT NULL
        CHECK (pclass BETWEEN 1 AND 3),

    name TEXT NOT NULL,

    sex VARCHAR(10) NOT NULL
        CHECK (sex IN ('male', 'female')),

    age NUMERIC(5,2),

    sibsp SMALLINT NOT NULL
        CHECK (sibsp >= 0),

    parch SMALLINT NOT NULL
        CHECK (parch >= 0),

    ticket TEXT NOT NULL,

    fare NUMERIC(10,4),

    cabin TEXT,

    embarked CHAR(1)
        CHECK (embarked IN ('C', 'Q', 'S'))
);


-- TABLE 2: Testing dataset

CREATE TABLE public.test_passengers (
    passenger_id INTEGER PRIMARY KEY,

    pclass SMALLINT NOT NULL
        CHECK (pclass BETWEEN 1 AND 3),

    name TEXT NOT NULL,

    sex VARCHAR(10) NOT NULL
        CHECK (sex IN ('male', 'female')),

    age NUMERIC(5,2),

    sibsp SMALLINT NOT NULL
        CHECK (sibsp >= 0),

    parch SMALLINT NOT NULL
        CHECK (parch >= 0),

    ticket TEXT NOT NULL,

    fare NUMERIC(10,4),

    cabin TEXT,

    embarked CHAR(1)
        CHECK (embarked IN ('C', 'Q', 'S'))
);