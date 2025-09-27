-- Opt-in Form Table for Landing Page
-- Simple table to store name and email from the opt-in form

CREATE TABLE public.webinar_opt_ins (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  opt_in_date TIMESTAMPTZ DEFAULT NOW(),
  source_form TEXT DEFAULT 'landing_page',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create index for email lookups
CREATE INDEX idx_webinar_opt_ins_email ON public.webinar_opt_ins(email);

-- Create index for opt-in date queries
CREATE INDEX idx_webinar_opt_ins_date ON public.webinar_opt_ins(opt_in_date);

-- Enable Row Level Security
ALTER TABLE public.webinar_opt_ins ENABLE ROW LEVEL SECURITY;

-- RLS Policy: Only allow reading for authenticated users (admin access)
CREATE POLICY "Admin can view all opt-ins" ON public.webinar_opt_ins
  FOR SELECT USING (auth.role() = 'authenticated');

-- Allow public inserts (for the opt-in form)
CREATE POLICY "Anyone can opt-in" ON public.webinar_opt_ins
  FOR INSERT WITH CHECK (true);