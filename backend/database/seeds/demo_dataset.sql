-- E-Barangay demo dataset
-- Adds 20 fictional residents and 86 demo requests (100 total including existing 14).
-- Does not delete or update existing accounts, residents, documents, requirements, or requests.
-- Run only after reviewing. Back up the database first.
USE e_barangay;
SET NAMES utf8mb4;
START TRANSACTION;

SET @demo_password_hash = '$2b$12$39Yg44qJH1cpPHOEE2BIL.O0gTpb8csdgx71AQWuzFC3I7vvkh84y';

-- 1. Create demo resident user accounts. Existing matching emails are left unchanged.
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident01@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident01@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident02@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident02@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident03@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident03@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident04@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident04@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident05@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident05@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident06@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident06@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident07@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident07@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident08@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident08@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident09@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident09@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident10@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident10@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident11@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident11@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident12@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident12@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident13@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident13@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident14@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident14@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident15@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident15@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident16@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident16@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident17@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident17@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident18@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident18@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident19@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident19@gmail.com');
INSERT INTO `User` (email, password_hash, role, account_status)
SELECT 'demo.resident20@gmail.com', @demo_password_hash, 'Resident', 'Active'
WHERE NOT EXISTS (SELECT 1 FROM `User` WHERE email = 'demo.resident20@gmail.com');

-- 2. Create resident profiles, linked by email rather than assumed numeric IDs.
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Aaron', 'Miguel', 'Santos', '1988-08-12', '123 Sampaguita Street, Barangay Balagtas, Batangas City', '09170000001'
FROM `User` u
WHERE u.email = 'demo.resident01@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Beatrice', 'Mae', 'Reyes', '1991-03-23', '45 Mabini Street, Barangay Balagtas, Batangas City', '09170000002'
FROM `User` u
WHERE u.email = 'demo.resident02@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Carlo', 'James', 'Cruz', '1994-10-07', '78 Rizal Avenue, Barangay Balagtas, Batangas City', '09170000003'
FROM `User` u
WHERE u.email = 'demo.resident03@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Danica', 'Rose', 'Garcia', '1997-05-18', '16 Narra Street, Barangay Balagtas, Batangas City', '09170000004'
FROM `User` u
WHERE u.email = 'demo.resident04@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Elijah', 'Paul', 'Mendoza', '2000-12-02', '92 Acacia Road, Barangay Balagtas, Batangas City', '09170000005'
FROM `User` u
WHERE u.email = 'demo.resident05@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Faith', 'Anne', 'Bautista', '2003-07-13', '123 Sampaguita Street, Barangay Balagtas, Batangas City', '09170000006'
FROM `User` u
WHERE u.email = 'demo.resident06@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Gabriel', 'Luis', 'Dela Cruz', '1986-02-24', '45 Mabini Street, Barangay Balagtas, Batangas City', '09170000007'
FROM `User` u
WHERE u.email = 'demo.resident07@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Hannah', 'Joy', 'Ramos', '1989-09-08', '78 Rizal Avenue, Barangay Balagtas, Batangas City', '09170000008'
FROM `User` u
WHERE u.email = 'demo.resident08@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Isaac', 'Noel', 'Villanueva', '1992-04-19', '16 Narra Street, Barangay Balagtas, Batangas City', '09170000009'
FROM `User` u
WHERE u.email = 'demo.resident09@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Jasmine', 'Claire', 'Castillo', '1995-11-03', '92 Acacia Road, Barangay Balagtas, Batangas City', '09170000010'
FROM `User` u
WHERE u.email = 'demo.resident10@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Kyle', 'Andre', 'Flores', '1998-06-14', '123 Sampaguita Street, Barangay Balagtas, Batangas City', '09170000011'
FROM `User` u
WHERE u.email = 'demo.resident11@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Leah', 'Marie', 'Aquino', '2001-01-25', '45 Mabini Street, Barangay Balagtas, Batangas City', '09170000012'
FROM `User` u
WHERE u.email = 'demo.resident12@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Marco', 'Antonio', 'Navarro', '2004-08-09', '78 Rizal Avenue, Barangay Balagtas, Batangas City', '09170000013'
FROM `User` u
WHERE u.email = 'demo.resident13@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Nicole', 'Faith', 'Gonzales', '1987-03-20', '16 Narra Street, Barangay Balagtas, Batangas City', '09170000014'
FROM `User` u
WHERE u.email = 'demo.resident14@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Oliver', 'James', 'Torres', '1990-10-04', '92 Acacia Road, Barangay Balagtas, Batangas City', '09170000015'
FROM `User` u
WHERE u.email = 'demo.resident15@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Patricia', 'Louise', 'Rivera', '1993-05-15', '123 Sampaguita Street, Barangay Balagtas, Batangas City', '09170000016'
FROM `User` u
WHERE u.email = 'demo.resident16@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Quentin', 'Ray', 'Fernandez', '1996-12-26', '45 Mabini Street, Barangay Balagtas, Batangas City', '09170000017'
FROM `User` u
WHERE u.email = 'demo.resident17@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Rica', 'Mae', 'Morales', '1999-07-10', '78 Rizal Avenue, Barangay Balagtas, Batangas City', '09170000018'
FROM `User` u
WHERE u.email = 'demo.resident18@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Samuel', 'John', 'Perez', '2002-02-21', '16 Narra Street, Barangay Balagtas, Batangas City', '09170000019'
FROM `User` u
WHERE u.email = 'demo.resident19@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);
INSERT INTO Resident
(user_id, first_name, middle_name, last_name, birth_date, complete_address, contact_number)
SELECT u.user_id, 'Trisha', 'Nicole', 'Diaz', '1985-09-05', '92 Acacia Road, Barangay Balagtas, Batangas City', '09170000020'
FROM `User` u
WHERE u.email = 'demo.resident20@gmail.com'
  AND u.role = 'Resident'
  AND NOT EXISTS (SELECT 1 FROM Resident r WHERE r.user_id = u.user_id);

-- 3. Insert 86 new demo requests. The DEMO-2026-### purpose prefix makes reruns safe.
-- First 12 are intended to receive two sample upload files each in the separate generator step.
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 3, NULL, 1,
       'DEMO-2026-001 | Application for local assistance', '2026-10-29 16:45:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident01@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-001 | Application for local assistance'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 3, 1, 1,
       'DEMO-2026-002 | Application for local assistance', '2026-06-21 14:15:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident08@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-002 | Application for local assistance'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 3, 1, 1,
       'DEMO-2026-003 | Application for local assistance', '2026-07-28 14:15:00', 'Released',
       DATE_ADD('2026-07-28 14:15:00', INTERVAL 2 DAY), DATE_ADD('2026-07-28 14:15:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident15@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-003 | Application for local assistance'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 16, 1, 1,
       'DEMO-2026-004 | Burial assistance documentation', '2026-11-23 10:30:00', 'Rejected',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident02@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-004 | Burial assistance documentation'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 16, 1, 1,
       'DEMO-2026-005 | Burial assistance documentation', '2026-10-27 11:15:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident09@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-005 | Burial assistance documentation'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 16, NULL, 2,
       'DEMO-2026-006 | Burial assistance documentation', '2026-11-04 09:00:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident17@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-006 | Burial assistance documentation'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, NULL, 2,
       'DEMO-2026-007 | Personal transaction and verification', '2026-09-14 15:15:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident04@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-007 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 2,
       'DEMO-2026-008 | Personal transaction and verification', '2026-08-04 12:45:00', 'Returned',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident11@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-008 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, NULL, 2,
       'DEMO-2026-009 | Personal transaction and verification', '2026-07-07 16:30:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident18@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-009 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 1,
       'DEMO-2026-010 | Proof of local residency', '2026-11-19 09:15:00', 'Cancelled',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident05@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-010 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 1,
       'DEMO-2026-011 | Proof of local residency', '2026-10-12 10:30:00', 'Approved',
       DATE_ADD('2026-10-12 10:30:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident13@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-011 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 1,
       'DEMO-2026-012 | Proof of local residency', '2026-10-05 16:30:00', 'Released',
       DATE_ADD('2026-10-05 16:30:00', INTERVAL 2 DAY), DATE_ADD('2026-10-05 16:30:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident20@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-012 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 1,
       'DEMO-2026-013 | Proof of local residency', '2026-10-12 12:15:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident07@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-013 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 1,
       'DEMO-2026-014 | Personal transaction and verification', '2026-11-12 09:15:00', 'Approved',
       DATE_ADD('2026-11-12 09:15:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident14@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-014 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 2,
       'DEMO-2026-015 | Personal transaction and verification', '2026-09-25 11:30:00', 'Approved',
       DATE_ADD('2026-09-25 11:30:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident01@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-015 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 1,
       'DEMO-2026-016 | Employment and personal records', '2026-06-25 10:30:00', 'Released',
       DATE_ADD('2026-06-25 10:30:00', INTERVAL 2 DAY), DATE_ADD('2026-06-25 10:30:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident09@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-016 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 16, 1, 1,
       'DEMO-2026-017 | Burial assistance documentation', '2026-10-23 13:30:00', 'Released',
       DATE_ADD('2026-10-23 13:30:00', INTERVAL 2 DAY), DATE_ADD('2026-10-23 13:30:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident16@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-017 | Burial assistance documentation'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 16, 1, 1,
       'DEMO-2026-018 | Burial assistance documentation', '2026-11-06 11:45:00', 'Approved',
       DATE_ADD('2026-11-06 11:45:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident03@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-018 | Burial assistance documentation'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 2,
       'DEMO-2026-019 | Employment and personal records', '2026-09-27 14:30:00', 'Released',
       DATE_ADD('2026-09-27 14:30:00', INTERVAL 2 DAY), DATE_ADD('2026-09-27 14:30:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident10@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-019 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 3,
       'DEMO-2026-020 | Proof of local residency', '2026-08-26 15:15:00', 'Rejected',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident17@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-020 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 1,
       'DEMO-2026-021 | Personal transaction and verification', '2026-06-28 11:00:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident05@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-021 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 1,
       'DEMO-2026-022 | Personal transaction and verification', '2026-06-04 15:15:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident12@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-022 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, NULL, 1,
       'DEMO-2026-023 | Personal transaction and verification', '2026-05-30 14:15:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident19@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-023 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 1,
       'DEMO-2026-024 | Employment and personal records', '2026-11-15 10:45:00', 'Released',
       DATE_ADD('2026-11-15 10:45:00', INTERVAL 2 DAY), DATE_ADD('2026-11-15 10:45:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident06@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-024 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 1,
       'DEMO-2026-025 | Employment and personal records', '2026-06-24 13:00:00', 'Approved',
       DATE_ADD('2026-06-24 13:00:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident13@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-025 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 2,
       'DEMO-2026-026 | Personal transaction and verification', '2026-06-28 16:15:00', 'Approved',
       DATE_ADD('2026-06-28 16:15:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident01@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-026 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 1,
       'DEMO-2026-027 | Personal transaction and verification', '2026-05-28 12:15:00', 'Released',
       DATE_ADD('2026-05-28 12:15:00', INTERVAL 2 DAY), DATE_ADD('2026-05-28 12:15:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident08@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-027 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 3, 1, 1,
       'DEMO-2026-028 | Application for local assistance', '2026-07-27 15:45:00', 'Released',
       DATE_ADD('2026-07-27 15:45:00', INTERVAL 2 DAY), DATE_ADD('2026-07-27 15:45:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident15@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-028 | Application for local assistance'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 1,
       'DEMO-2026-029 | Employment and personal records', '2026-10-22 14:30:00', 'Released',
       DATE_ADD('2026-10-22 14:30:00', INTERVAL 2 DAY), DATE_ADD('2026-10-22 14:30:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident02@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-029 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, NULL, 1,
       'DEMO-2026-030 | Personal transaction and verification', '2026-09-11 10:30:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident09@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-030 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 1,
       'DEMO-2026-031 | Personal transaction and verification', '2026-10-04 13:15:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident17@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-031 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 1,
       'DEMO-2026-032 | Proof of local residency', '2026-10-19 08:00:00', 'Released',
       DATE_ADD('2026-10-19 08:00:00', INTERVAL 2 DAY), DATE_ADD('2026-10-19 08:00:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident04@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-032 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 1,
       'DEMO-2026-033 | Employment and personal records', '2026-10-23 14:00:00', 'Approved',
       DATE_ADD('2026-10-23 14:00:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident11@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-033 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 16, 1, 1,
       'DEMO-2026-034 | Burial assistance documentation', '2026-10-19 10:00:00', 'Released',
       DATE_ADD('2026-10-19 10:00:00', INTERVAL 2 DAY), DATE_ADD('2026-10-19 10:00:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident18@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-034 | Burial assistance documentation'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, NULL, 3,
       'DEMO-2026-035 | Proof of local residency', '2026-07-26 09:45:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident05@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-035 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, NULL, 3,
       'DEMO-2026-036 | Proof of local residency', '2026-11-09 16:00:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident13@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-036 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 16, 1, 1,
       'DEMO-2026-037 | Burial assistance documentation', '2026-09-24 15:45:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident20@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-037 | Burial assistance documentation'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 1,
       'DEMO-2026-038 | Personal transaction and verification', '2026-09-05 09:00:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident07@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-038 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 3, NULL, 1,
       'DEMO-2026-039 | Application for local assistance', '2026-06-19 15:45:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident14@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-039 | Application for local assistance'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 16, 1, 1,
       'DEMO-2026-040 | Burial assistance documentation', '2026-08-18 13:45:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident01@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-040 | Burial assistance documentation'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 2,
       'DEMO-2026-041 | Personal transaction and verification', '2026-07-18 11:15:00', 'Approved',
       DATE_ADD('2026-07-18 11:15:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident09@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-041 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 1,
       'DEMO-2026-042 | Employment and personal records', '2026-07-31 15:30:00', 'Released',
       DATE_ADD('2026-07-31 15:30:00', INTERVAL 2 DAY), DATE_ADD('2026-07-31 15:30:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident16@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-042 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 1,
       'DEMO-2026-043 | Proof of local residency', '2026-09-07 10:45:00', 'Returned',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident03@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-043 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 1,
       'DEMO-2026-044 | Employment and personal records', '2026-07-20 16:15:00', 'Approved',
       DATE_ADD('2026-07-20 16:15:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident10@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-044 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, NULL, 1,
       'DEMO-2026-045 | Employment and personal records', '2026-10-17 11:00:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident17@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-045 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 3, NULL, 2,
       'DEMO-2026-046 | Application for local assistance', '2026-10-19 16:45:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident05@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-046 | Application for local assistance'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 1,
       'DEMO-2026-047 | Proof of local residency', '2026-07-24 15:30:00', 'Approved',
       DATE_ADD('2026-07-24 15:30:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident12@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-047 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 1,
       'DEMO-2026-048 | Personal transaction and verification', '2026-11-18 15:00:00', 'Returned',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident19@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-048 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, NULL, 1,
       'DEMO-2026-049 | Employment and personal records', '2026-11-21 09:15:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident06@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-049 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, NULL, 1,
       'DEMO-2026-050 | Employment and personal records', '2026-10-27 09:45:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident13@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-050 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 2,
       'DEMO-2026-051 | Employment and personal records', '2026-07-27 14:00:00', 'Cancelled',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident01@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-051 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 3, 1, 3,
       'DEMO-2026-052 | Application for local assistance', '2026-09-09 08:00:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident08@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-052 | Application for local assistance'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 16, 1, 3,
       'DEMO-2026-053 | Burial assistance documentation', '2026-06-28 14:15:00', 'Returned',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident15@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-053 | Burial assistance documentation'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 16, 1, 1,
       'DEMO-2026-054 | Burial assistance documentation', '2026-10-27 10:00:00', 'Cancelled',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident02@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-054 | Burial assistance documentation'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 1,
       'DEMO-2026-055 | Personal transaction and verification', '2026-06-12 13:15:00', 'Rejected',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident09@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-055 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 16, 1, 1,
       'DEMO-2026-056 | Burial assistance documentation', '2026-10-26 12:30:00', 'Released',
       DATE_ADD('2026-10-26 12:30:00', INTERVAL 2 DAY), DATE_ADD('2026-10-26 12:30:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident17@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-056 | Burial assistance documentation'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 3, 1, 1,
       'DEMO-2026-057 | Application for local assistance', '2026-11-15 11:45:00', 'Approved',
       DATE_ADD('2026-11-15 11:45:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident04@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-057 | Application for local assistance'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 1,
       'DEMO-2026-058 | Employment and personal records', '2026-08-09 12:30:00', 'Released',
       DATE_ADD('2026-08-09 12:30:00', INTERVAL 2 DAY), DATE_ADD('2026-08-09 12:30:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident11@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-058 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 16, 1, 2,
       'DEMO-2026-059 | Burial assistance documentation', '2026-06-25 14:45:00', 'Rejected',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident18@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-059 | Burial assistance documentation'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, NULL, 1,
       'DEMO-2026-060 | Personal transaction and verification', '2026-06-24 13:15:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident05@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-060 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 1,
       'DEMO-2026-061 | Proof of local residency', '2026-05-30 11:00:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident13@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-061 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 3, 1, 1,
       'DEMO-2026-062 | Application for local assistance', '2026-06-22 10:15:00', 'Approved',
       DATE_ADD('2026-06-22 10:15:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident20@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-062 | Application for local assistance'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 2,
       'DEMO-2026-063 | Personal transaction and verification', '2026-08-14 08:30:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident07@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-063 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 1,
       'DEMO-2026-064 | Proof of local residency', '2026-06-09 14:15:00', 'Released',
       DATE_ADD('2026-06-09 14:15:00', INTERVAL 2 DAY), DATE_ADD('2026-06-09 14:15:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident14@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-064 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 1,
       'DEMO-2026-065 | Personal transaction and verification', '2026-06-22 10:15:00', 'Released',
       DATE_ADD('2026-06-22 10:15:00', INTERVAL 2 DAY), DATE_ADD('2026-06-22 10:15:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident01@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-065 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 1,
       'DEMO-2026-066 | Proof of local residency', '2026-10-20 09:30:00', 'Returned',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident09@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-066 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, NULL, 1,
       'DEMO-2026-067 | Employment and personal records', '2026-06-26 10:00:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident16@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-067 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, NULL, 1,
       'DEMO-2026-068 | Employment and personal records', '2026-10-06 16:30:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident03@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-068 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 1,
       'DEMO-2026-069 | Proof of local residency', '2026-09-11 10:00:00', 'Rejected',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident10@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-069 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 1,
       'DEMO-2026-070 | Personal transaction and verification', '2026-06-16 10:45:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident17@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-070 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 3, 1, 2,
       'DEMO-2026-071 | Application for local assistance', '2026-06-12 14:30:00', 'Released',
       DATE_ADD('2026-06-12 14:30:00', INTERVAL 2 DAY), DATE_ADD('2026-06-12 14:30:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident05@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-071 | Application for local assistance'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 3,
       'DEMO-2026-072 | Personal transaction and verification', '2026-10-14 10:30:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident12@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-072 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 1,
       'DEMO-2026-073 | Employment and personal records', '2026-10-26 12:00:00', 'Released',
       DATE_ADD('2026-10-26 12:00:00', INTERVAL 2 DAY), DATE_ADD('2026-10-26 12:00:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident19@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-073 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 16, 1, 1,
       'DEMO-2026-074 | Burial assistance documentation', '2026-08-15 14:30:00', 'Cancelled',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident06@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-074 | Burial assistance documentation'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 2,
       'DEMO-2026-075 | Proof of local residency', '2026-08-28 14:45:00', 'Approved',
       DATE_ADD('2026-08-28 14:45:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident13@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-075 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 1,
       'DEMO-2026-076 | Employment and personal records', '2026-07-29 14:45:00', 'Under Review',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident01@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-076 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 3, NULL, 1,
       'DEMO-2026-077 | Application for local assistance', '2026-07-17 10:45:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident08@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-077 | Application for local assistance'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 2,
       'DEMO-2026-078 | Employment and personal records', '2026-07-17 16:15:00', 'Returned',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident15@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-078 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 1,
       'DEMO-2026-079 | Employment and personal records', '2026-06-11 11:15:00', 'Approved',
       DATE_ADD('2026-06-11 11:15:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident02@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-079 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 1,
       'DEMO-2026-080 | Proof of local residency', '2026-10-01 16:45:00', 'Approved',
       DATE_ADD('2026-10-01 16:45:00', INTERVAL 2 DAY), NULL, 1, 1,
       1, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident09@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-080 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, 1, 1,
       'DEMO-2026-081 | Proof of local residency', '2026-09-19 16:15:00', 'Released',
       DATE_ADD('2026-09-19 16:15:00', INTERVAL 2 DAY), DATE_ADD('2026-09-19 16:15:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident17@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-081 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 1, 1, 1,
       'DEMO-2026-082 | Employment and personal records', '2026-07-07 14:45:00', 'Rejected',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident04@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-082 | Employment and personal records'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, NULL, 1,
       'DEMO-2026-083 | Personal transaction and verification', '2026-10-04 14:00:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident11@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-083 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, NULL, 1,
       'DEMO-2026-084 | Personal transaction and verification', '2026-07-20 14:00:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident18@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-084 | Personal transaction and verification'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 18, NULL, 2,
       'DEMO-2026-085 | Proof of local residency', '2026-09-20 09:45:00', 'Pending',
       NULL, NULL, 0, 0,
       0, 0
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident05@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-085 | Proof of local residency'
  );
INSERT INTO `Request`
(resident_id, document_id, assigned_staff_id, number_of_copies, purpose, request_date, status,
 approval_date, release_date, valid_id_presented, identity_matched,
 document_and_copies_verified, collection_confirmed)
SELECT res.resident_id, 17, 1, 1,
       'DEMO-2026-086 | Personal transaction and verification', '2026-09-28 15:30:00', 'Released',
       DATE_ADD('2026-09-28 15:30:00', INTERVAL 2 DAY), DATE_ADD('2026-09-28 15:30:00', INTERVAL 4 DAY), 1, 1,
       1, 1
FROM Resident res
JOIN `User` u ON u.user_id = res.user_id
WHERE u.email = 'demo.resident13@gmail.com'
  AND NOT EXISTS (
      SELECT 1 FROM `Request` existing
      WHERE existing.purpose = 'DEMO-2026-086 | Personal transaction and verification'
  );

-- 4. Add status history for each demo request.
-- Initial Pending event is attributed to the resident; subsequent staff actions use existing staff user_id 2.
-- History rows are inserted only when the same event/remark is not already present.
INSERT INTO Request_Status_History
(request_id, changed_by_user_id, status, remarks, changed_at)
SELECT q.request_id, u.user_id, 'Pending', 'DEMO: Request submitted.',
       q.request_date
FROM `Request` q
JOIN Resident res ON res.resident_id = q.resident_id
JOIN `User` u ON u.user_id = res.user_id
WHERE q.purpose LIKE 'DEMO-2026-%'
  AND NOT EXISTS (
      SELECT 1 FROM Request_Status_History h
      WHERE h.request_id = q.request_id
        AND h.status = 'Pending'
        AND h.remarks = 'DEMO: Request submitted.'
  );
INSERT INTO Request_Status_History
(request_id, changed_by_user_id, status, remarks, changed_at)
SELECT q.request_id, 2, 'Under Review', 'DEMO: Staff started reviewing the request.',
       DATE_ADD(q.request_date, INTERVAL 1 DAY)
FROM `Request` q
WHERE q.purpose LIKE 'DEMO-2026-%'
  AND q.status IN ('Under Review','Approved','Released','Returned','Rejected')
  AND NOT EXISTS (
      SELECT 1 FROM Request_Status_History h
      WHERE h.request_id = q.request_id
        AND h.status = 'Under Review'
        AND h.remarks = 'DEMO: Staff started reviewing the request.'
  );
INSERT INTO Request_Status_History
(request_id, changed_by_user_id, status, remarks, changed_at)
SELECT q.request_id, 2, 'Approved', 'DEMO: Request approved.',
       DATE_ADD(q.request_date, INTERVAL 2 DAY)
FROM `Request` q
WHERE q.purpose LIKE 'DEMO-2026-%'
  AND q.status = 'Approved'
  AND NOT EXISTS (
      SELECT 1 FROM Request_Status_History h
      WHERE h.request_id = q.request_id
        AND h.status = 'Approved'
        AND h.remarks = 'DEMO: Request approved.'
  );
INSERT INTO Request_Status_History
(request_id, changed_by_user_id, status, remarks, changed_at)
SELECT q.request_id, 2, 'Released', 'DEMO: Document released to resident.',
       DATE_ADD(q.request_date, INTERVAL 4 DAY)
FROM `Request` q
WHERE q.purpose LIKE 'DEMO-2026-%'
  AND q.status = 'Released'
  AND NOT EXISTS (
      SELECT 1 FROM Request_Status_History h
      WHERE h.request_id = q.request_id
        AND h.status = 'Released'
        AND h.remarks = 'DEMO: Document released to resident.'
  );
INSERT INTO Request_Status_History
(request_id, changed_by_user_id, status, remarks, changed_at)
SELECT q.request_id, 2, 'Returned', 'DEMO: Request returned for correction.',
       DATE_ADD(q.request_date, INTERVAL 2 DAY)
FROM `Request` q
WHERE q.purpose LIKE 'DEMO-2026-%'
  AND q.status = 'Returned'
  AND NOT EXISTS (
      SELECT 1 FROM Request_Status_History h
      WHERE h.request_id = q.request_id
        AND h.status = 'Returned'
        AND h.remarks = 'DEMO: Request returned for correction.'
  );
INSERT INTO Request_Status_History
(request_id, changed_by_user_id, status, remarks, changed_at)
SELECT q.request_id, 2, 'Rejected', 'DEMO: Request rejected after review.',
       DATE_ADD(q.request_date, INTERVAL 2 DAY)
FROM `Request` q
WHERE q.purpose LIKE 'DEMO-2026-%'
  AND q.status = 'Rejected'
  AND NOT EXISTS (
      SELECT 1 FROM Request_Status_History h
      WHERE h.request_id = q.request_id
        AND h.status = 'Rejected'
        AND h.remarks = 'DEMO: Request rejected after review.'
  );
INSERT INTO Request_Status_History
(request_id, changed_by_user_id, status, remarks, changed_at)
SELECT q.request_id, 2, 'Cancelled', 'DEMO: Request cancelled.',
       DATE_ADD(q.request_date, INTERVAL 1 DAY)
FROM `Request` q
WHERE q.purpose LIKE 'DEMO-2026-%'
  AND q.status = 'Cancelled'
  AND NOT EXISTS (
      SELECT 1 FROM Request_Status_History h
      WHERE h.request_id = q.request_id
        AND h.status = 'Cancelled'
        AND h.remarks = 'DEMO: Request cancelled.'
  );

-- 5. Quick verification. Expected: 20 demo users, 20 demo residents, 86 demo requests, 100 total requests.
COMMIT;

SELECT COUNT(*) AS demo_resident_users FROM `User`
WHERE email LIKE 'demo.resident%@gmail.com' AND role = 'Resident';

SELECT COUNT(*) AS demo_resident_profiles FROM Resident r
JOIN `User` u ON u.user_id = r.user_id
WHERE u.email LIKE 'demo.resident%@gmail.com';

SELECT COUNT(*) AS demo_requests FROM `Request`
WHERE purpose LIKE 'DEMO-2026-%';

SELECT COUNT(*) AS total_requests FROM `Request`;

SELECT status, COUNT(*) AS request_count
FROM `Request`
WHERE purpose LIKE 'DEMO-2026-%'
GROUP BY status ORDER BY status;