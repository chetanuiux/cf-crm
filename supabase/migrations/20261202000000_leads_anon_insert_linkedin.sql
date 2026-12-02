-- get.casefunders.com is the landing page for LinkedIn Ads. Its demo form posts with the
-- public anon key, so anon inserts must also accept the 'linkedin' channel (was website-only).
DROP POLICY IF EXISTS leads_insert_website ON public.leads;
CREATE POLICY leads_insert_website ON public.leads
  FOR INSERT TO anon
  WITH CHECK (
    channel IN ('website'::public.lead_channel, 'linkedin'::public.lead_channel)
    AND status = 'new'::public.lead_status
  );

-- Move ONLY the leads captured by the get.casefunders.com form ("Schedule Demo — Get Page (LinkedIn)")
-- from 'website' to 'linkedin'. Every other website lead stays as it is.
UPDATE public.leads
SET channel = 'linkedin'::public.lead_channel
WHERE channel = 'website'::public.lead_channel
  AND message = 'Schedule Demo — Get Page (LinkedIn)'
  AND raw_payload->>'source' = 'cf-ads-v2-get';
