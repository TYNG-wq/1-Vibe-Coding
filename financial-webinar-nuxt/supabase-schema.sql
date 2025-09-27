-- Financial Webinar Application Database Schema
-- Run these SQL statements in your Supabase SQL Editor

-- 1. User Profiles Table (extends Supabase auth.users)
CREATE TABLE public.user_profiles (
  id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
  email TEXT NOT NULL,
  full_name TEXT,
  company TEXT,
  job_title TEXT,
  phone TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 2. Webinar Sessions Table
CREATE TABLE public.webinar_sessions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  description TEXT,
  presenter_name TEXT NOT NULL,
  presenter_bio TEXT,
  session_date TIMESTAMPTZ NOT NULL,
  duration_minutes INTEGER DEFAULT 60,
  max_attendees INTEGER,
  registration_deadline TIMESTAMPTZ,
  meeting_link TEXT,
  recording_link TEXT,
  status TEXT DEFAULT 'scheduled' CHECK (status IN ('scheduled', 'live', 'completed', 'cancelled')),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. Webinar Registrations Table
CREATE TABLE public.webinar_registrations (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES public.user_profiles(id) ON DELETE CASCADE,
  session_id UUID REFERENCES public.webinar_sessions(id) ON DELETE CASCADE,
  registration_date TIMESTAMPTZ DEFAULT NOW(),
  attendance_status TEXT DEFAULT 'registered' CHECK (attendance_status IN ('registered', 'attended', 'no_show', 'cancelled')),
  special_requests TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(user_id, session_id)
);

-- 4. Create indexes for better performance
CREATE INDEX idx_webinar_sessions_date ON public.webinar_sessions(session_date);
CREATE INDEX idx_webinar_registrations_user ON public.webinar_registrations(user_id);
CREATE INDEX idx_webinar_registrations_session ON public.webinar_registrations(session_id);

-- 5. Enable Row Level Security (RLS)
ALTER TABLE public.user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.webinar_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.webinar_registrations ENABLE ROW LEVEL SECURITY;

-- 6. RLS Policies

-- User Profiles: Users can only see and edit their own profile
CREATE POLICY "Users can view own profile" ON public.user_profiles
  FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update own profile" ON public.user_profiles
  FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can insert own profile" ON public.user_profiles
  FOR INSERT WITH CHECK (auth.uid() = id);

-- Webinar Sessions: Anyone can view, only authenticated users
CREATE POLICY "Anyone can view webinar sessions" ON public.webinar_sessions
  FOR SELECT USING (true);

-- Webinar Registrations: Users can only see their own registrations
CREATE POLICY "Users can view own registrations" ON public.webinar_registrations
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can register for webinars" ON public.webinar_registrations
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own registrations" ON public.webinar_registrations
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can cancel own registrations" ON public.webinar_registrations
  FOR DELETE USING (auth.uid() = user_id);

-- 7. Functions and Triggers

-- Function to automatically update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ language 'plpgsql';

-- Triggers to automatically update updated_at
CREATE TRIGGER update_user_profiles_updated_at
  BEFORE UPDATE ON public.user_profiles
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_webinar_sessions_updated_at
  BEFORE UPDATE ON public.webinar_sessions
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_webinar_registrations_updated_at
  BEFORE UPDATE ON public.webinar_registrations
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- 8. Sample Data (Optional)
INSERT INTO public.webinar_sessions (title, description, presenter_name, presenter_bio, session_date, duration_minutes, max_attendees, registration_deadline) VALUES
('Introduction to Financial Planning', 'Learn the basics of personal financial planning and investment strategies.', 'John Smith', 'Certified Financial Planner with 15 years of experience.', '2024-03-15 14:00:00+00', 90, 100, '2024-03-14 23:59:59+00'),
('Advanced Investment Strategies', 'Deep dive into advanced investment techniques and portfolio management.', 'Sarah Johnson', 'Portfolio Manager and Investment Advisor.', '2024-03-22 15:00:00+00', 120, 50, '2024-03-21 23:59:59+00'),
('Retirement Planning Workshop', 'Comprehensive guide to planning for retirement and building wealth.', 'Michael Brown', 'Retirement Planning Specialist.', '2024-03-29 13:00:00+00', 60, 75, '2024-03-28 23:59:59+00');