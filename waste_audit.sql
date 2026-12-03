DROP TABLE IF EXISTS buckets;
DROP TABLE IF EXISTS audit_results;
DROP TABLE IF EXISTS audits;

PRAGMA foreign_keys = ON;

CREATE TABLE audits (
  audit_id INTEGER PRIMARY KEY,
  audit_location TEXT NOT NULL,
  audit_date TEXT NOT NULL,
  auditor TEXT
);

-- percent values are for volume, not weight
CREATE TABLE audit_results (
  audit_id INTEGER PRIMARY KEY REFERENCES audits(audit_id),
  lbs_landfill REAL NOT NULL CHECK (lbs_landfill >= 0),
  lbs_recycling REAL NOT NULL CHECK (lbs_recycling >= 0),
  lbs_compost REAL NOT NULL CHECK (lbs_compost >= 0),
  lbs_uw_recycling REAL NOT NULL CHECK (lbs_uw_recycling >= 0),
  lbs_hazard REAL NOT NULL CHECK (lbs_hazard >= 0),
  lbs_total REAL NOT NULL CHECK (lbs_total >=0),
  pct_compost REAL,
  pct_landfill REAL,
  pct_recycling REAL,
  pct_uw_recycling REAL,
  pct_hazard REAL,
  hazard_found INTEGER NOT NULL DEFAULT 0 CHECK (hazard_found IN (0, 1)),
  alkaline_found INTEGER NOT NULL DEFAULT 0,
  lithium_found INTEGER NOT NULL DEFAULT 0,
  other_notes TEXT DEFAULT NULL,
  CHECK (pct_landfill + pct_recycling + pct_compost + pct_uw_recycling + pct_hazard BETWEEN 99.5 AND 100.5 OR 
  pct_landfill + pct_recycling + pct_compost + pct_uw_recycling + pct_hazard = 0),
  CHECK (ABS(lbs_landfill + lbs_recycling + lbs_compost + lbs_uw_recycling + lbs_hazard - lbs_total)<= .25)
);

CREATE TABLE buckets (
  audit_id      INTEGER NOT NULL REFERENCES audits(audit_id) ON DELETE CASCADE,
  bucket_num    INTEGER NOT NULL,
  waste_type    TEXT NOT NULL CHECK (waste_type IN (
  'landfill', 'recycling', 'compost', 'universal waste recycling', 'hazard')),
  weight_lbs    REAL NOT NULL CHECK (weight_lbs >= 0),
  UNIQUE (audit_id, bucket_num)
);


