CREATE TABLE IF NOT EXISTS audits (
  audit_id INTEGER PRIMARY KEY,
  audit_location TEXT NOT NULL,
  audit_date TEXT NOT NULL,
  auditor TEXT
);

CREATE TABLE IF NOT EXISTS audit_results (
  audit_id INTEGER PRIMARY KEY REFERENCES audits(audit_id),
  lbs_landfill REAL NOT NULL CHECK (lbs_landfill >= 0),
  lbs_recycling REAL NOT NULL CHECK (lbs_recycling >= 0),
  lbs_compost REAL NOT NULL CHECK (lbs_compost >= 0),
  lbs_total REAL NOT NULL CHECK (lbs_total >=0),
  pct_compost REAL,
  pct_landfill REAL,
  pct_recycling REAL,
  hazard_found INTEGER NOT NULL DEFAULT 0 CHECK (hazard_found IN (0, 1)),
  alkaline_found INTEGER NOT NULL DEFAULT 0,
  lithium_found INTEGER NOT NULL DEFAULT 0,
  other_notes TEXT DEFAULT NULL,
  CHECK (pct_landfill + pct_recycling + pct_compost + BETWEEN 99.5 AND 100.5 OR pct_landfill + pct_recycling + pct_compost = 0),
  CHECK (ABS(lbs_landfill + lbs_recycling + lbs_compost - lbs_total <= .1))
);

CREATE TABLE IF NOT EXISTS buckets (
  bucket_id     INTEGER PRIMARY KEY,
  audit_id      INTEGER NOT NULL REFERENCES audits(audit_id) ON DELETE CASCADE,
  bucket_num    INTEGER NOT NULL,
  waste_type    TEXT NOT NULL CHECK (waste_type IN ('landfill', 'recycling', 'compost')),
  weight_lbs    REAL NOT NULL CHECK (weight_lbs >= 0),
  notes         TEXT DEFAULT NULL,
  UNIQUE (audit_id, bucket_num)
);

-- Dummy test data for the waste audit database.
-- Run schema.sql first. Bucket weights add up to the totals in audit_results.

PRAGMA foreign_keys = ON;

INSERT INTO audits (audit_id, audit_location, audit_date, auditor) VALUES
  (1, 'The J',          '2026-10-06', 'Jonathan'),
  (2, 'SBS',            '2026-10-13', 'Devon'),
  (3, 'The Library',    '2026-10-20', 'Travis'),
  (4, 'Founders Hall',  '2026-10-27', NULL),
  (5, 'Siemen''s Hall', '2026-11-03', 'Diego'),
  (6, 'The J',          '2026-11-10', 'Jonathan');

INSERT INTO buckets (audit_id, bucket_num, waste_type, weight_lbs, notes) VALUES
  -- Audit 1: The J (landfill 26.6, recycling 9.8, compost 31.4)
  (1, 1, 'landfill',  14.2, NULL),
  (1, 2, 'landfill',  12.4, 'Lots of plastic film'),
  (1, 3, 'recycling',  9.8, NULL),
  (1, 4, 'compost',   18.6, NULL),
  (1, 5, 'compost',   12.8, 'Coffee grounds'),
  -- Audit 2: SBS (landfill 7.3, recycling 11.5, compost 2.1)
  (2, 1, 'landfill',   7.3, NULL),
  (2, 2, 'recycling',  6.0, 'Mostly paper'),
  (2, 3, 'recycling',  5.5, NULL),
  (2, 4, 'compost',    2.1, NULL),
  -- Audit 3: The Library (landfill 3.4, recycling 8.9, compost 0)
  (3, 1, 'landfill',   3.4, NULL),
  (3, 2, 'recycling',  8.9, 'Cardboard boxes'),
  -- Audit 4: Founders Hall has no buckets (no waste recorded)
  -- Audit 5: Siemen's Hall (landfill 15.75, recycling 12.3, compost 1.2)
  (5, 1, 'landfill',  10.25, NULL),
  (5, 2, 'landfill',   5.5,  'Food wrappers'),
  (5, 3, 'recycling', 12.3,  'Plastic bottles'),
  (5, 4, 'compost',    1.2,  NULL),
  -- Audit 6: The J (landfill 22.1, recycling 8.4, compost 35.0)
  (6, 1, 'landfill',  22.1, NULL),
  (6, 2, 'recycling',  8.4, NULL),
  (6, 3, 'compost',   20.0, NULL),
  (6, 4, 'compost',   15.0, NULL);

-- Totals per audit. Percentages are rounded to one decimal place.
INSERT INTO audit_results (
  audit_id, lbs_landfill, lbs_recycling, lbs_compost, lbs_total,
  pct_landfill, pct_recycling, pct_compost,
  hazard_found, alkaline_found, lithium_found, other_notes
) VALUES
  (1, 26.6,  9.8, 31.4, 67.8,  39.2, 14.5, 46.3,  0, 0, 0, NULL),
  (2,  7.3, 11.5,  2.1, 20.9,  34.9, 55.0, 10.0,  1, 1, 0, 'AA batteries in landfill bin'),
  (3,  3.4,  8.9,  0.0, 12.3,  27.6, 72.4,  0.0,  0, 0, 0, NULL),
  (4,  0.0,  0.0,  0.0,  0.0,   0.0,  0.0,  0.0,  0, 0, 0, 'No waste on audit day'),
  (5, 15.75, 12.3, 1.2, 29.25, 53.8, 42.1,  4.1,  1, 1, 1, 'Phone battery and AAs found'),
  (6, 22.1,  8.4, 35.0, 65.5,  33.7, 12.8, 53.4,  0, 0, 0, NULL);