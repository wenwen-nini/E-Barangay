
USE e_barangay;

START TRANSACTION;

INSERT INTO Uploaded_Requirements
(
    request_id,
    requirement_id,
    original_filename,
    stored_filename,
    storage_path,
    mime_type,
    file_size
)
SELECT
    r.request_id,
    x.requirement_id,
    x.filename,
    x.filename,
    CONCAT('uploads/request-requirements/', x.filename),
    'application/pdf',
    x.file_size
FROM
(
    SELECT 'DEMO-2026-001' AS demo_ref, 5 AS requirement_id,
           'demo-2026-req-001-requirement-005.pdf' AS filename, 43151 AS file_size
    UNION ALL
    SELECT 'DEMO-2026-001', 28, 'demo-2026-req-001-requirement-028.pdf', 43277
    UNION ALL
    SELECT 'DEMO-2026-002', 5, 'demo-2026-req-002-requirement-005.pdf', 42981
    UNION ALL
    SELECT 'DEMO-2026-002', 28, 'demo-2026-req-002-requirement-028.pdf', 43103
    UNION ALL
    SELECT 'DEMO-2026-003', 5, 'demo-2026-req-003-requirement-005.pdf', 43371
    UNION ALL
    SELECT 'DEMO-2026-003', 28, 'demo-2026-req-003-requirement-028.pdf', 43491
    UNION ALL
    SELECT 'DEMO-2026-004', 22, 'demo-2026-req-004-requirement-022.pdf', 43586
    UNION ALL
    SELECT 'DEMO-2026-004', 23, 'demo-2026-req-004-requirement-023.pdf', 43277
    UNION ALL
    SELECT 'DEMO-2026-005', 22, 'demo-2026-req-005-requirement-022.pdf', 43685
    UNION ALL
    SELECT 'DEMO-2026-005', 23, 'demo-2026-req-005-requirement-023.pdf', 43389
    UNION ALL
    SELECT 'DEMO-2026-006', 22, 'demo-2026-req-006-requirement-022.pdf', 43279
    UNION ALL
    SELECT 'DEMO-2026-006', 23, 'demo-2026-req-006-requirement-023.pdf', 42983
    UNION ALL
    SELECT 'DEMO-2026-007', 29, 'demo-2026-req-007-requirement-029.pdf', 44015
    UNION ALL
    SELECT 'DEMO-2026-007', 30, 'demo-2026-req-007-requirement-030.pdf', 43155
    UNION ALL
    SELECT 'DEMO-2026-008', 29, 'demo-2026-req-008-requirement-029.pdf', 44417
    UNION ALL
    SELECT 'DEMO-2026-008', 30, 'demo-2026-req-008-requirement-030.pdf', 43547
    UNION ALL
    SELECT 'DEMO-2026-009', 29, 'demo-2026-req-009-requirement-029.pdf', 44340
    UNION ALL
    SELECT 'DEMO-2026-009', 30, 'demo-2026-req-009-requirement-030.pdf', 43454
    UNION ALL
    SELECT 'DEMO-2026-010', 31, 'demo-2026-req-010-requirement-031.pdf', 43152
    UNION ALL
    SELECT 'DEMO-2026-010', 32, 'demo-2026-req-010-requirement-032.pdf', 43288
    UNION ALL
    SELECT 'DEMO-2026-011', 31, 'demo-2026-req-011-requirement-031.pdf', 43156
    UNION ALL
    SELECT 'DEMO-2026-011', 32, 'demo-2026-req-011-requirement-032.pdf', 43291
    UNION ALL
    SELECT 'DEMO-2026-012', 31, 'demo-2026-req-012-requirement-031.pdf', 43152
    UNION ALL
    SELECT 'DEMO-2026-012', 32, 'demo-2026-req-012-requirement-032.pdf', 43287
) AS x
JOIN Request r
    ON r.purpose LIKE CONCAT(x.demo_ref, ' |%')
JOIN Requirement req
    ON req.requirement_id = x.requirement_id
    AND req.document_id = r.document_id
WHERE NOT EXISTS
(
    SELECT 1
    FROM Uploaded_Requirements existing
    WHERE existing.request_id = r.request_id
      AND existing.requirement_id = x.requirement_id
);

COMMIT;

-- Verify the newly registered uploads
SELECT
    COUNT(*) AS demo_upload_records
FROM Uploaded_Requirements ur
JOIN Request r ON r.request_id = ur.request_id
WHERE r.purpose LIKE 'DEMO-2026-%';

SELECT
    r.purpose,
    COUNT(ur.uploaded_requirement_id) AS uploaded_files
FROM Request r
LEFT JOIN Uploaded_Requirements ur
    ON ur.request_id = r.request_id
WHERE r.purpose LIKE 'DEMO-2026-%'
GROUP BY r.request_id, r.purpose
ORDER BY r.request_id;
