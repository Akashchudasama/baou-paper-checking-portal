-- ============================================================================
-- BAOU Examination Paper Checking Portal - Supabase Database Setup
-- Paste this entire script into the Supabase SQL Editor and click "Run".
-- ============================================================================

-- 1. Teachers Table (External & BAOU Internal Enrolments)
CREATE TABLE IF NOT EXISTS public.exam_teachers (
  id TEXT PRIMARY KEY,
  type TEXT NOT NULL CHECK (type IN ('External', 'Internal')),
  name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  phone TEXT NOT NULL,
  inst TEXT NOT NULL,
  desig TEXT NOT NULL,
  subject TEXT NOT NULL,
  status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'approved', 'rejected')),
  date TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 2. Subjects Table
CREATE TABLE IF NOT EXISTS public.exam_subjects (
  code TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- 3. Paper Allocations & Daily Checking Logs Table
CREATE TABLE IF NOT EXISTS public.exam_allocations (
  id TEXT PRIMARY KEY,
  tid TEXT NOT NULL REFERENCES public.exam_teachers(id) ON DELETE CASCADE,
  code TEXT NOT NULL,
  name TEXT NOT NULL,
  total INTEGER NOT NULL CHECK (total > 0),
  checked INTEGER NOT NULL DEFAULT 0 CHECK (checked >= 0),
  date TEXT NOT NULL,
  log JSONB NOT NULL DEFAULT '[]'::jsonb,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Indexes for fast filtering by teacher email, status, and allocation teacher ID
CREATE INDEX IF NOT EXISTS idx_exam_teachers_email ON public.exam_teachers(email);
CREATE INDEX IF NOT EXISTS idx_exam_teachers_status ON public.exam_teachers(status);
CREATE INDEX IF NOT EXISTS idx_exam_allocations_tid ON public.exam_allocations(tid);

-- Enable Row Level Security (RLS)
ALTER TABLE public.exam_teachers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.exam_subjects ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.exam_allocations ENABLE ROW LEVEL SECURITY;

-- Policies allowing public anon client access (since portal handles custom role login)
DROP POLICY IF EXISTS "Allow all on exam_teachers" ON public.exam_teachers;
CREATE POLICY "Allow all on exam_teachers" ON public.exam_teachers
  FOR ALL USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "Allow all on exam_subjects" ON public.exam_subjects;
CREATE POLICY "Allow all on exam_subjects" ON public.exam_subjects
  FOR ALL USING (true) WITH CHECK (true);

DROP POLICY IF EXISTS "Allow all on exam_allocations" ON public.exam_allocations;
CREATE POLICY "Allow all on exam_allocations" ON public.exam_allocations
  FOR ALL USING (true) WITH CHECK (true);
