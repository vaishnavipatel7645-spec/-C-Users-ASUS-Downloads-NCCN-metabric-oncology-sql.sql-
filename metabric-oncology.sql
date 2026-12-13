-- ============================================================================
-- File: 01_schema_and_load.sql
-- Project: METABRIC Breast Cancer Real-World Evidence (RWE) SQL Analytics
-- Purpose: Create oncology schema, initialize 39-column staging table,
--          ingest raw CSV (2,509 patients), and verify row count.
-- ============================================================================

CREATE SCHEMA IF NOT EXISTS oncology;

DROP TABLE IF EXISTS oncology.stg_metabric_raw;

CREATE TABLE oncology.stg_metabric_raw (
    study_id                      TEXT,
    patient_id                    TEXT,
    sample_id                     TEXT,
    age_at_diagnosis              TEXT,
    type_of_breast_surgery        TEXT,
    cancer_type                   TEXT,
    cancer_type_detailed          TEXT,
    cellularity                   TEXT,
    chemotherapy                  TEXT,
    pam50_subtype                 TEXT,
    cohort                        TEXT,
    er_status_ihc                 TEXT,
    er_status                     TEXT,
    histologic_grade              TEXT,
    her2_status_snp6              TEXT,
    her2_status                   TEXT,
    histologic_subtype            TEXT,
    hormone_therapy               TEXT,
    menopausal_state              TEXT,
    integrative_cluster           TEXT,
    laterality                    TEXT,
    lymph_nodes_positive          TEXT,
    mutation_count                TEXT,
    npi                           TEXT,
    oncotree_code                 TEXT,
    os_months                     TEXT,
    os_status                     TEXT,
    pr_status                     TEXT,
    radio_therapy                 TEXT,
    rfs_months                    TEXT,
    rfs_status                    TEXT,
    samples_per_patient           TEXT,
    sample_type                   TEXT,
    sex                           TEXT,
    three_gene_subtype            TEXT,
    tmb_nonsynonymous             TEXT,
    tumor_size                    TEXT,
    tumor_stage                   TEXT,
    vital_status                  TEXT
);

-- Load raw CSV (update local path as needed)
COPY oncology.stg_metabric_raw
FROM 'C:/Users/Public/metabric-oncology-sql-analytics.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ',',
    ENCODING 'WIN1252'
);

-- Verify all 2,509 rows loaded
SELECT COUNT(*) AS total_rows FROM oncology.stg_metabric_raw;