CREATE POLICY "Admins can insert leads" ON public.leads
FOR INSERT TO authenticated
WITH CHECK (public.has_role(auth.uid(), 'admin'::app_role));
GRANT INSERT ON public.leads TO authenticated;