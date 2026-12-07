import { createClient } from '@supabase/supabase-js';
// Public browser configuration only. Never use service_role or database passwords here.
const url = import.meta.env.VITE_SUPABASE_URL || "https://hmdrdttllrkvfcarqwds.supabase.co";
const key = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY || "sb_publishable_jqfaXbOy0ZU7i5YnTtCdcw_m79Yg82S";
export const supabase = createClient(url, key);
