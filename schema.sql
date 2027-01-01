-- Hospital Fair Duty Roster Generator — Offline SQLite Database Schema (v2.0)
-- Developer: Dr. Yohanis Ewunetu | Copyright © 2027 Dr. Yohanis Ewunetu
-- Matches lib/database/database_helper.dart (Schema Version 2)

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL UNIQUE,           -- Fully customizable: Resident, Biomedical, Nurse, Pharmacist, etc.
    sort_order INTEGER DEFAULT 0
);

CREATE TABLE IF NOT EXISTS staff (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    staff_code TEXT NOT NULL,
    full_name TEXT NOT NULL UNIQUE,
    profession TEXT NOT NULL,            -- Matches any custom category name
    level TEXT DEFAULT '',
    department TEXT NOT NULL,
    status TEXT DEFAULT 'Active',
    max_monthly_duties INTEGER DEFAULT 30,
    restrictions TEXT DEFAULT ''
);

CREATE TABLE IF NOT EXISTS duty_requirements (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    department TEXT NOT NULL,
    location TEXT NOT NULL,
    shift_type TEXT NOT NULL,            -- Day, Night, 24h, On-Call
    required_residents INTEGER DEFAULT 0,
    required_nurses INTEGER DEFAULT 0,
    required_seniors INTEGER DEFAULT 0,
    category_counts_json TEXT DEFAULT '{}', -- Unlimited dynamic slots per custom category (JSON map)
    start_time TEXT DEFAULT '08:00',
    end_time TEXT DEFAULT '18:00',
    duration_hours REAL DEFAULT 12.0,
    min_rest_hours INTEGER DEFAULT 12,
    is_active INTEGER DEFAULT 1
);

CREATE TABLE IF NOT EXISTS leaves (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    staff_name TEXT NOT NULL,
    staff_code TEXT DEFAULT '',
    profession TEXT DEFAULT '',
    leave_type TEXT NOT NULL,
    start_date_iso TEXT NOT NULL,
    end_date_iso TEXT NOT NULL,
    status TEXT DEFAULT 'Approved',
    notes TEXT DEFAULT ''
);

CREATE TABLE IF NOT EXISTS holidays (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    date_iso TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    category TEXT DEFAULT 'National'
);

CREATE TABLE IF NOT EXISTS roster_entries (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    roster_key TEXT NOT NULL,
    date_iso TEXT NOT NULL,
    date_ec TEXT NOT NULL,
    day_name TEXT NOT NULL,
    shift_label TEXT NOT NULL,
    shift_base TEXT NOT NULL,
    day_type TEXT NOT NULL,
    location TEXT NOT NULL,
    duration_hours REAL DEFAULT 12.0,
    resident_1 TEXT DEFAULT '',
    resident_2 TEXT DEFAULT '',
    nurse_1 TEXT DEFAULT '',
    nurse_2 TEXT DEFAULT '',
    senior_1 TEXT DEFAULT '',
    assignments_json TEXT DEFAULT '{}',  -- Unlimited dynamic assignments per custom category (JSON map)
    is_locked INTEGER DEFAULT 0
);

CREATE INDEX IF NOT EXISTS idx_roster_key ON roster_entries(roster_key);
CREATE INDEX IF NOT EXISTS idx_roster_date ON roster_entries(date_iso);

CREATE TABLE IF NOT EXISTS duty_history (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    staff_code TEXT DEFAULT '',
    staff_name TEXT NOT NULL,
    profession TEXT NOT NULL,
    month_gc TEXT NOT NULL,
    month_ec TEXT DEFAULT '',
    total_duties INTEGER DEFAULT 0,
    night_duties INTEGER DEFAULT 0,
    weekend_duties INTEGER DEFAULT 0,
    holiday_duties INTEGER DEFAULT 0,
    total_hours REAL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS settings (
    key TEXT PRIMARY KEY,
    value TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS audit_logs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    timestamp TEXT NOT NULL,
    action TEXT NOT NULL,
    details TEXT NOT NULL
);
