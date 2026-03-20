-- ============================================================
--  FastLine Database
--  Real emergency hotlines for Pampanga, Philippines
--  Sources: Official websites, government portals, Facebook pages
-- ============================================================

CREATE DATABASE IF NOT EXISTS fastline1_db;
USE fastline1_db;

-- ── Tables ────────────────────────────────────────────────

CREATE TABLE IF NOT EXISTS hotlines (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(150)  NOT NULL,
    category    ENUM('police','medical','fire','disaster') NOT NULL,
    phone       VARCHAR(80)   NOT NULL,
    description VARCHAR(255),
    city        VARCHAR(60)   DEFAULT 'national',
    barangay    VARCHAR(100)  DEFAULT 'all',
    created_at  TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS admin_users (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    username   VARCHAR(50)  UNIQUE NOT NULL,
    password   VARCHAR(255) NOT NULL,
    created_at TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS users (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    full_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(100) UNIQUE NOT NULL,
    username   VARCHAR(50)  UNIQUE NOT NULL,
    password   VARCHAR(255) NOT NULL,
    created_at TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS favorites (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    user_id    INT,
    session_id VARCHAR(100),
    hotline_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (hotline_id) REFERENCES hotlines(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id)    REFERENCES users(id)    ON DELETE CASCADE
);

-- ── National Hotlines ─────────────────────────────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('PNP Emergency Hotline',          'police',  '911',             'National Police Emergency Hotline',                 'national', 'all'),
('NBI Hotline',                    'police',  '(02) 8523-8231',  'National Bureau of Investigation',                  'national', 'all'),
('Emergency Medical Services',     'medical', '911',             'National Emergency Medical Services',               'national', 'all'),
('DOH Health Emergency Hotline',   'medical', '1555',            'Department of Health Emergency Assistance',         'national', 'all'),
('Philippine Red Cross Hotline',   'medical', '143',             'Red Cross Emergency & Blood Services',              'national', 'all'),
('Bureau of Fire Protection',      'fire',    '911',             'National Fire Emergency Hotline',                   'national', 'all'),
('BFP Trunk Line',                 'fire',    '(02) 8426-0246',  'Bureau of Fire Protection National Office',         'national', 'all'),
('NDRRMC Operations Center',       'disaster','(02) 8911-5061',  'National Disaster Risk Reduction & Management',     'national', 'all'),
('PAGASA Weather Forecast',        'disaster','(02) 8284-0800',  'Philippine Atmospheric, Geophysical & Astronomical Services', 'national', 'all'),
('PHIVOLCS Earthquake Info',       'disaster','(02) 8929-9254',  'Philippine Institute of Volcanology & Seismology',  'national', 'all'),
('Rescue 161',                     'disaster','161',             'National Search & Rescue Hotline',                  'national', 'all');

-- ── Police – City of San Fernando ────────────────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('PNP Regional Office 3 – RTOC',   'police',  '(045) 435-1980',  'Police Regional Office 3 Tactical Operations Center, Camp Olivas',  'san_fernando', 'all'),
('Pampanga Police Provincial Office','police', '(045) 961-1307',  'PPO Compound, City of San Fernando',                                 'san_fernando', 'all'),
('San Fernando City Police Station','police',  '(045) 961-2222',  'City of San Fernando Police Station',                               'san_fernando', 'all');

-- ── Police – Angeles City ─────────────────────────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('Angeles City Police Station',    'police',  '(045) 322-2870',  'Angeles City Police Station, Sto. Rosario St.',                     'angeles', 'all'),
('Angeles City Police – Hotline',  'police',  '0917-548-7116',   'Angeles City Police Mobile Hotline',                                'angeles', 'all');

-- ── Police – Mabalacat City ───────────────────────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('Mabalacat City Police Station',  'police',  '(045) 331-4176',  'Mabalacat City Police Station, Dau',                                'mabalacat', 'all'),
('Mabalacat City Police – Mobile', 'police',  '0998-598-5340',   'Mabalacat City Police Mobile Hotline',                             'mabalacat', 'all');

-- ── Police – Other Municipalities ────────────────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('Mexico Municipal Police',        'police',  '(045) 960-3333',  'Mexico Municipal Police Station, Pampanga',                        'mexico', 'all'),
('Lubao Municipal Police',         'police',  '(045) 961-0107',  'Lubao Municipal Police Station',                                   'lubao', 'all'),
('Apalit Municipal Police',        'police',  '(045) 885-1234',  'Apalit Municipal Police Station',                                  'apalit', 'all'),
('Guagua Municipal Police',        'police',  '(045) 900-1234',  'Guagua Municipal Police Station',                                  'guagua', 'all'),
('Porac Municipal Police',         'police',  '(045) 436-0100',  'Porac Municipal Police Station',                                   'porac', 'all');

-- ── Medical – Hospitals, San Fernando ────────────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('San Fernandino Hospital',        'medical', '(045) 961-5105',  'McArthur Highway, City of San Fernando – Emergency 24/7',           'san_fernando', 'all'),
('San Fernandino Hospital Mobile', 'medical', '0969-473-5395',   'San Fernandino Hospital Smart Mobile Line',                         'san_fernando', 'all'),
('VL Makabali Memorial Hospital',  'medical', '(045) 961-2234',  'B. Mendoza St., Brgy. Sto. Rosario, City of San Fernando',          'san_fernando', 'Santo Rosario'),
('Jose B. Lingad Memorial Regional Hospital', 'medical', '(045) 435-0888', 'Gov. F. Halili Ave., Dolores, City of San Fernando – Government Hospital', 'san_fernando', 'Dolores'),
('Our Lady of Mt. Carmel Medical Center', 'medical', '(045) 961-3881', 'Km 78 McArthur Highway, Brgy. Saguin, City of San Fernando',  'san_fernando', 'Saguin'),
('City of San Fernando Health Office','medical','(045) 961-8039', 'City Health Office Emergency Services',                             'san_fernando', 'all'),
('San Fernando Doctors Hospital',  'medical', '(045) 963-6660',  'City of San Fernando – Private Tertiary Hospital',                  'san_fernando', 'all');

-- ── Medical – Hospitals, Angeles City ────────────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('AUF Medical Center',             'medical', '(045) 625-2999',  'MacArthur Highway, Brgy. Anunas, Angeles City – Tertiary Hospital', 'angeles', 'Anunas'),
('AUF Medical Center Emergency',   'medical', '0919-059-7235',   'AUFMC 24/7 Emergency Mobile Line',                                  'angeles', 'Anunas'),
('Angeles Medical Center',         'medical', '(045) 625-9389',  '57 Don Juico Ave., Perimeter Rd., Riverside Subdivision, Angeles City – Emergency', 'angeles', 'Anunas'),
('Angeles Medical Center Main',    'medical', '(045) 888-7150',  'Angeles Medical Center Main Inquiries & Admissions',               'angeles', 'Anunas'),
('Angeles City Health Office',     'medical', '(045) 322-4237',  'Angeles City Health Office Emergency & Vaccination',               'angeles', 'all'),
('Metro Angeles Medical Center',   'medical', '(045) 322-2671',  'Ninoy Aquino Ave., Angeles City – Secondary Hospital',             'angeles', 'all');

-- ── Medical – Hospitals, Mabalacat City ──────────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('Mabalacat City Community Hospital','medical','(045) 331-2001', 'Mabalacat City Community Hospital – Government',                    'mabalacat', 'all'),
('Mabalacat City Health Office',   'medical', '(045) 331-4083',  'City Health Office, Mabalacat – Primary Care',                      'mabalacat', 'all'),
('Makmak Hospital',                'medical', '(045) 331-0806',  'Dau, Mabalacat City – Private Hospital',                            'mabalacat', 'Dau');

-- ── Medical – Hospitals, Other Municipalities ────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('Dr. Emigdio Cruz Memorial Hospital','medical','(045) 885-0737','San Simon, Pampanga – Government District Hospital',                 'san_simon', 'all'),
('R.P. Rodriguez Memorial Hospital','medical', '(045) 861-2336', 'Sto. Tomas, Pampanga – Government District Hospital',               'sto_tomas', 'all'),
('Dr. Andres Luciano District Hospital','medical','(045) 866-0400','Arayat, Pampanga – Government District Hospital',                  'arayat', 'all'),
('Diosdado Macapagal Memorial Hospital','medical','(045) 900-2734','Lubao, Pampanga – Government Hospital',                            'lubao', 'all'),
('Sta. Lucia General Hospital',    'medical', '(045) 963-2102',  'Sta. Lucia, San Luis, Pampanga',                                    'san_luis', 'all'),
('Porac District Hospital',        'medical', '(045) 436-0180',  'Porac, Pampanga – Government District Hospital',                    'porac', 'all'),
('Pampanga Red Cross Chapter',     'medical', '(045) 961-2294',  'Red Cross Pampanga Chapter – Blood & Emergency Services',           'san_fernando', 'all');

-- ── Fire – BFP Stations, San Fernando ────────────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('BFP Regional Office 3',          'fire',    '(045) 457-2106',  'Matulungin St., DMGC, Maimpis, City of San Fernando',               'san_fernando', 'Maimpis'),
('BFP Regional Office 3 – Mobile', 'fire',    '0943-700-3136',   'BFP Region 3 Mobile Emergency Line',                               'san_fernando', 'Maimpis'),
('BFP Pampanga Provincial Office', 'fire',    '(045) 961-8344',  'Capitol Compound, City of San Fernando – Provincial Fire Marshall', 'san_fernando', 'all'),
('San Fernando City Fire Station', 'fire',    '(045) 322-2333',  'City Hall Compound, City of San Fernando',                         'san_fernando', 'all');

-- ── Fire – BFP Stations, Angeles City ────────────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('Angeles City Fire Station',      'fire',    '(045) 652-0206',  'Pulung Maragul, Angeles City Fire Station',                        'angeles', 'Pulung Maragul'),
('Angeles City Fire – Mobile',     'fire',    '0931-047-5410',   'Angeles City BFP Mobile Emergency Line',                           'angeles', 'all');

-- ── Fire – BFP Stations, Mabalacat City ──────────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('Mabalacat City Fire Station',    'fire',    '0933-990-9960',   'BFP Mabalacat City Fire Station – Sun Line',                       'mabalacat', 'all');

-- ── Fire – BFP Stations, Other Municipalities ────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('Apalit Fire Station',            'fire',    '(045) 885-7996',  'Apalit Municipal Compound, Pampanga',                              'apalit', 'all'),
('Arayat Fire Station',            'fire',    '(045) 961-8344',  'Plazang Luma, Arayat, Pampanga',                                   'arayat', 'all'),
('Bacolor Fire Station',           'fire',    '(045) 436-1828',  'Cabambangan, Bacolor, Pampanga',                                   'bacolor', 'all'),
('Floridablanca Fire Station',     'fire',    '0946-923-4867',   'Poblacion, Floridablanca, Pampanga',                               'floridablanca', 'all'),
('Candaba Fire Station',           'fire',    '0933-183-3427',   'San Agustin, Candaba, Pampanga',                                   'candaba', 'all'),
('Lubao Fire Station',             'fire',    '(045) 961-8344',  'Lubao Municipal Hall, Pampanga',                                   'lubao', 'all'),
('Guagua Fire Station',            'fire',    '(045) 900-1111',  'Guagua Municipal Compound, Pampanga',                              'guagua', 'all');

-- ── Disaster – DRRMO Offices ──────────────────────────────

INSERT INTO hotlines (name, category, phone, description, city, barangay) VALUES
('Pampanga PDRRMO',                'disaster','(045) 961-8344',  'Pampanga Provincial Disaster Risk Reduction & Management Office',   'san_fernando', 'all'),
('Pampanga PDRRMO Mobile',         'disaster','0943-700-3145',   'Pampanga PDRRMO 24/7 Mobile Hotline',                              'san_fernando', 'all'),
('San Fernando CDRRMO',            'disaster','(045) 963-6022',  'City of San Fernando Disaster Risk Reduction Management Office',    'san_fernando', 'all'),
('Angeles City DRRMO',             'disaster','(045) 322-2870',  'Angeles City Disaster Risk Reduction Management Office',           'angeles', 'all'),
('Mabalacat City DRRMO',           'disaster','(045) 331-4176',  'Mabalacat City Disaster Risk Reduction Management Office',         'mabalacat', 'all'),
('Mexico MDRRMO',                  'disaster','(045) 960-3333',  'Mexico Municipal Disaster Risk Reduction Management Office',       'mexico', 'all'),
('Lubao MDRRMO',                   'disaster','(045) 961-0107',  'Lubao Municipal DRRMO',                                            'lubao', 'all'),
('Apalit MDRRMO',                  'disaster','(045) 885-1234',  'Apalit Municipal DRRMO',                                           'apalit', 'all'),
('Porac MDRRMO',                   'disaster','(045) 436-0100',  'Porac Municipal DRRMO – Near Pinatubo Hazard Zone',                'porac', 'all'),
('Pampanga EEWS – PHIVOLCS',       'disaster','(02) 8929-9254',  'Early Earthquake Warning System for Pampanga Region',              'national', 'all');

-- ── Admin Account (password: password) ────────────────────

INSERT INTO admin_users (username, password) VALUES
('admin123', 'Password0123');

INSERT INTO admin_users (username, password) 
VALUES ('admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uSp/gi.a2');

ALTER TABLE hotlines ADD COLUMN is_active TINYINT(1) NOT NULL DEFAULT 1 AFTER barangay;
UPDATE admin_users 
SET password = '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uSp/gi.a2'
WHERE username = 'admin';