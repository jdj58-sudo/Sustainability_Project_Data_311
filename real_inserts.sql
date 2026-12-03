INSERT INTO audits (audit_id, audit_location, audit_date, auditor) 
VALUES
  (7, 'Library', '2026-10-11', 'DATA 311'),
  (8, 'Library', '2026-10-23', 'DATA 311'),
  (9, 'Library', '2026-11-04', 'DATA 311');

INSERT INTO buckets (audit_id, bucket_num, waste_type, weight_lbs) 
VALUES
  -- Audit 7: The Library 
  (7, 1, 'landfill', 2.12),
  (7, 2, 'landfill', 5.61),
  (7, 3, 'landfill', 5.38),
  (7, 4, 'landfill', 5.26),
  (7, 5, 'landfill', 3.25),
  (7, 6, 'landfill', 2.24),
  (7, 7, 'landfill', 3.87),
  (7, 8, 'landfill', 4.67),
  (7, 9, 'landfill', 6.35),
  (7, 10, 'landfill', 6.48),
  (7, 11, 'landfill', 2.20),
  (7, 12, 'landfill', 4.69),
  (7, 13, 'landfill', 3.8),
  (7, 14, 'landfill', 3.43),
  (7, 15, 'landfill', 2.96),
  (7, 16, 'recycling', 2.12),
  (7, 17, 'recycling', 5.10),
  (7, 18, 'recycling', 2.24),
  (7, 19, 'recycling', 5.12),
  (7, 20, 'recycling', 4.94),
  (7, 21, 'recycling', 3.54),
  (7, 22, 'recycling', 2.20),
  (7, 23, 'recycling', 5.28),
  (7, 24, 'recycling', 5.03),
  (7, 25, 'compost', 2.12),
  (7, 26, 'compost', 8.63),
  (7, 27, 'compost', 9.28),
  (7, 28, 'compost', 2.24),
  (7, 29, 'compost', 12.30),
  (7, 30, 'compost', 2.20),
  (7, 31, 'compost', 6.09),
  -- Audit 9: The Library
  (9, 1, 'landfill', 2.12),
  (9, 2, 'landfill', 4.01),
  (9, 3, 'landfill', 3.9),
  (9, 4, 'landfill', 3.59),
  (9, 5, 'landfill', 4.0),
  (9, 6, 'landfill', 4.51),
  (9, 7, 'landfill', 4.96),
  (9, 8, 'recycling', 2.20),
  (9, 9, 'recycling', 4.20),
  (9, 10, 'recycling', 2.12),
  (9, 11, 'recycling', 3.62),
  (9, 12, 'recycling', 2.89),
  (9, 13, 'compost', 2.20),
  (9, 14, 'compost', 7.13),
  (9, 15, 'compost', 9.62),
  (9, 16, 'compost', 7.44),
  (9, 17, 'compost', 13.95),
  (9, 18, 'compost', 2.12),
  (9, 19, 'compost', 4.46),
  (9, 20, 'universal waste recycling', 0.76);
 
 INSERT INTO audit_results (
  audit_id, lbs_landfill, lbs_recycling, lbs_compost, lbs_uw_recycling, lbs_hazard, lbs_total,
  pct_landfill, pct_recycling, pct_compost, pct_uw_recycling, pct_hazard,
  hazard_found, alkaline_found, lithium_found, other_notes
) VALUES
  (7, 29.51, 15.77, 27.62, 0.00, 0.00, 72.9, 60, 20, 20, 0.0, 0.0, 0, 0, 0, 'wires, narcan x2, computer chip, microSD'),
  (9, 27.09, 15.03, 46.92, 0.76, 0.00,  89.80, 50, 14, 35, 1, 0.0, 0, 0, 0, '1 metal fork, lots of cartons');