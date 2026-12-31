-- ==============================================================================
-- NOTIFICATIONS TABLE, RLS POLICIES & AUTOMATIC TRIGGERS
-- Automatically notifies:
--   • Admins on new enquiries, complaints, reviews/ratings, and bookings
--   • Users on new bookings and booking status changes
-- Works for Android, iOS, Web, and guest submissions!
-- ==============================================================================

CREATE TABLE IF NOT EXISTS public.notifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
    title TEXT NOT NULL,
    body TEXT NOT NULL,
    category TEXT DEFAULT 'general',
    type TEXT DEFAULT 'general',
    is_read BOOLEAN DEFAULT false,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Ensure columns exist on existing databases
ALTER TABLE public.notifications ADD COLUMN IF NOT EXISTS body TEXT DEFAULT '';
ALTER TABLE public.notifications ADD COLUMN IF NOT EXISTS category TEXT DEFAULT 'general';
ALTER TABLE public.notifications ADD COLUMN IF NOT EXISTS type TEXT DEFAULT 'general';
ALTER TABLE public.notifications ADD COLUMN IF NOT EXISTS is_read BOOLEAN DEFAULT false;

-- Enable RLS
ALTER TABLE public.notifications ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Users view own or broadcast notifications" ON public.notifications;
CREATE POLICY "Users view own or broadcast notifications"
ON public.notifications FOR SELECT
TO authenticated
USING (
    auth.uid() = user_id
    OR type = 'announcement'
    OR category = 'announcement'
    OR EXISTS (
        SELECT 1 FROM public.profiles
        WHERE profiles.id = auth.uid()
        AND LOWER(TRIM(profiles.role)) IN ('admin', 'staff')
    )
);

DROP POLICY IF EXISTS "Users update own notifications" ON public.notifications;
CREATE POLICY "Users update own notifications"
ON public.notifications FOR UPDATE
TO authenticated
USING (
    auth.uid() = user_id
    OR EXISTS (
        SELECT 1 FROM public.profiles
        WHERE profiles.id = auth.uid()
        AND LOWER(TRIM(profiles.role)) IN ('admin', 'staff')
    )
);

DROP POLICY IF EXISTS "Authenticated users insert notifications" ON public.notifications;
CREATE POLICY "Authenticated users insert notifications"
ON public.notifications FOR INSERT
TO authenticated
WITH CHECK (true);

-- Helper: notify all admins
CREATE OR REPLACE FUNCTION public.notify_all_admins(
    p_title TEXT,
    p_body TEXT,
    p_category TEXT DEFAULT 'admin_alert'
) RETURNS VOID
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
    INSERT INTO public.notifications (user_id, title, body, category, type, is_read, created_at)
    SELECT p.id, p_title, p_body, p_category, p_category, false, NOW()
    FROM public.profiles p
    WHERE LOWER(TRIM(p.role)) = 'admin';
END;
$$;

-- Trigger 1: New Enquiry -> notify all admins
CREATE OR REPLACE FUNCTION public.trg_notify_new_enquiry()
RETURNS TRIGGER LANGUAGE plpgsql SECURITY DEFINER AS $$
BEGIN
    PERFORM public.notify_all_admins(
        'New Enquiry Received',
        COALESCE(NEW.subject, 'A customer submitted a new enquiry.'),
        'support'
    );
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_support_inquiry_insert_notify ON public.support_inquiries;
CREATE TRIGGER on_support_inquiry_insert_notify
AFTER INSERT ON public.support_inquiries
FOR EACH ROW EXECUTE FUNCTION public.trg_notify_new_enquiry();

-- Trigger 2: New Complaint -> notify all admins
CREATE OR REPLACE FUNCTION public.trg_notify_new_complaint()
RETURNS TRIGGER LANGUAGE plpgsql SECURITY DEFINER AS $$
BEGIN
    PERFORM public.notify_all_admins(
        'New Complaint Submitted',
        COALESCE(LEFT(NEW.content, 120), 'A user submitted a complaint.'),
        'support'
    );
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_complaint_insert_notify ON public.complaints;
CREATE TRIGGER on_complaint_insert_notify
AFTER INSERT ON public.complaints
FOR EACH ROW EXECUTE FUNCTION public.trg_notify_new_complaint();

-- Trigger 3: New Trek Rating / Review -> notify all admins
CREATE OR REPLACE FUNCTION public.trg_notify_new_review()
RETURNS TRIGGER LANGUAGE plpgsql SECURITY DEFINER AS $$
BEGIN
    PERFORM public.notify_all_admins(
        'New Trek Rating (' || COALESCE(NEW.rating::TEXT, '5') || '★)',
        COALESCE(NEW.user_name, 'A trekker') || ' posted a review: ' || COALESCE(LEFT(NEW.comment, 100), ''),
        'achievement'
    );
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_review_insert_notify ON public.reviews;
CREATE TRIGGER on_review_insert_notify
AFTER INSERT ON public.reviews
FOR EACH ROW EXECUTE FUNCTION public.trg_notify_new_review();

-- Trigger 4: New Booking -> notify user + all admins
CREATE OR REPLACE FUNCTION public.trg_notify_new_booking()
RETURNS TRIGGER LANGUAGE plpgsql SECURITY DEFINER AS $$
DECLARE
    v_trip_title TEXT;
    v_user_name TEXT;
BEGIN
    SELECT title INTO v_trip_title FROM public.trips WHERE id = NEW.trip_id LIMIT 1;
    v_trip_title := COALESCE(v_trip_title, 'your trek');

    IF NEW.user_id IS NOT NULL THEN
        SELECT full_name INTO v_user_name FROM public.profiles WHERE id = NEW.user_id LIMIT 1;
        INSERT INTO public.notifications (user_id, title, body, category, type, is_read, created_at)
        VALUES (
            NEW.user_id,
            'Booking Confirmed',
            'Your booking for ' || v_trip_title || ' has been received.',
            'booking',
            'booking',
            false,
            NOW()
        );
    END IF;

    PERFORM public.notify_all_admins(
        'New Booking Received',
        COALESCE(v_user_name, 'A user') || ' booked ' || v_trip_title || '.',
        'admin_booking'
    );
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_booking_insert_notify ON public.bookings;
CREATE TRIGGER on_booking_insert_notify
AFTER INSERT ON public.bookings
FOR EACH ROW EXECUTE FUNCTION public.trg_notify_new_booking();

-- Trigger 5: Booking Status Updated -> notify user
CREATE OR REPLACE FUNCTION public.trg_notify_booking_status()
RETURNS TRIGGER LANGUAGE plpgsql SECURITY DEFINER AS $$
DECLARE
    v_trip_title TEXT;
BEGIN
    IF NEW.user_id IS NOT NULL AND NEW.status IS DISTINCT FROM OLD.status THEN
        SELECT title INTO v_trip_title FROM public.trips WHERE id = NEW.trip_id LIMIT 1;
        v_trip_title := COALESCE(v_trip_title, 'your trek');

        INSERT INTO public.notifications (user_id, title, body, category, type, is_read, created_at)
        VALUES (
            NEW.user_id,
            'Booking Status Updated',
            'Your booking for ' || v_trip_title || ' is now ' || COALESCE(UPPER(NEW.status), 'UPDATED') || '.',
            'booking',
            'booking',
            false,
            NOW()
        );
    END IF;
    RETURN NEW;
END;
$$;

DROP TRIGGER IF EXISTS on_booking_status_update_notify ON public.bookings;
CREATE TRIGGER on_booking_status_update_notify
AFTER UPDATE ON public.bookings
FOR EACH ROW EXECUTE FUNCTION public.trg_notify_booking_status();

-- Reload PostgREST schema cache
NOTIFY pgrst, 'reload schema';

