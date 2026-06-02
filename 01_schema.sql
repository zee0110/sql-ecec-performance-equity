-- =====================================================================
-- NSW ECEC Program Performance Database — Schema (standard SQL)
-- Tracks early childhood services, their SEIFA disadvantage band, and
-- quarterly performance metrics, for program monitoring & equity analysis.
-- =====================================================================

CREATE TABLE service (
    service_id     INTEGER PRIMARY KEY,
    service_name   VARCHAR(120) NOT NULL,
    region         VARCHAR(80)  NOT NULL,
    seifa_band     VARCHAR(40)  NOT NULL,   -- Most disadvantaged / Middle / Most advantaged
    approved_places INTEGER NOT NULL
);

CREATE TABLE performance (
    perf_id        INTEGER PRIMARY KEY,
    service_id     INTEGER NOT NULL,
    quarter        VARCHAR(7) NOT NULL,     -- e.g. 2024-Q3
    enrolled       INTEGER NOT NULL,
    attendance_rate DECIMAL(5,2) NOT NULL,  -- %
    quality_rating VARCHAR(40) NOT NULL,    -- Working Towards / Meeting / Exceeding
    FOREIGN KEY (service_id) REFERENCES service(service_id)
);
