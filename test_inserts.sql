INSERT INTO audits (audit_id, audit_location, audit_date, auditor) VALUES
  (1, 'The J', '2026-10-06', 'Jonathan'),
  (2, 'SBS', '2026-10-13', 'Devon'),
  (3, 'Library', '2026-10-20', 'Travis'),
  (4, 'Founders Hall', '2026-10-27', NULL),
  (5, 'Siemen''s Hall', '2026-11-03', 'Diego'),
  (6, 'The J', '2026-11-10', 'Jonathan');

INSERT INTO buckets (audit_id, bucket_num, waste_type, weight_lbs) VALUES
  -- Audit 1: The J
  (1, 1, 'landfill', 14.2),
  (1, 2, 'landfill', 12.4),
  (1, 3, 'recycling', 9.8),
  (1, 4, 'compost', 18.6),
  (1, 5, 'compost', 12.8),
  -- Audit 2: SBS
  (2, 1, 'landfill', 7.3),
  (2, 2, 'recycling', 6.0),
  (2, 3, 'recycling', 5.5),
  (2, 4, 'compost', 2.1),
  -- Audit 3: The Library
  (3, 1, 'landfill', 3.4),
  (3, 2, 'recycling', 8.9),
  -- Audit 4: Founders Hall (no waste recorded)
  -- Audit 5: Siemen's Hall
  (5, 1, 'landfill', 10.25),
  (5, 2, 'landfill', 5.5),
  (5, 3, 'recycling', 12.3),
  (5, 4, 'compost', 1.2),
  -- Audit 6: The J
  (6, 1, 'landfill', 22.1),
  (6, 2, 'recycling', 8.4),
  (6, 3, 'compost', 20.0),
  (6, 4, 'compost', 15.0);

INSERT INTO audit_results (
  audit_id, lbs_landfill, lbs_recycling, lbs_compost, lbs_uw_recycling, lbs_hazard, lbs_total,
  pct_landfill, pct_recycling, pct_compost, pct_uw_recycling, pct_hazard,
  hazard_found, alkaline_found, lithium_found, other_notes
) VALUES
  (1, 26.6, 9.8, 31.4, 0.0, 0.0, 67.8, 39.2, 14.5, 46.3, 0.0, 0.0, 0, 0, 0, NULL),
  (2, 7.3, 11.5, 2.1, 0.0, 0.0, 20.9, 34.9, 55.0, 10.0, 0.0, 0.0, 1, 1, 0, 'AA batteries in landfill bin'),
  (3, 3.4, 8.9, 0.0, 0.0, 0.0, 12.3, 27.6, 72.4, 0.0, 0.0, 0.0, 0, 0, 0, NULL),
  (4, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0, 0, 0, 'No waste on audit day'),
  (5, 15.75, 12.3, 1.2, 0.0, 0.0, 29.25, 53.8, 42.1, 4.1, 0.0, 0.0, 1, 1, 1, 'Phone battery and AAs found'),
  (6, 22.1, 8.4, 35.0, 0.0, 0.0, 65.5, 33.7, 12.8, 53.4, 0.0, 0.0, 0, 0, 0, NULL);