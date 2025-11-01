import { createClient } from '@supabase/supabase-js';

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
const supabaseKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

export const supabase = createClient(supabaseUrl, supabaseKey);

export type Destination = {
  id: string;
  name: string;
  description: string;
  category: string;
  climate_type: string;
  moods: string[];
  image_url: string | null;
  latitude: number | null;
  longitude: number | null;
  best_time_to_visit: string | null;
  average_temperature: number | null;
  created_at: string;
};

export type Hotel = {
  id: string;
  destination_id: string;
  name: string;
  description: string | null;
  image_url: string | null;
  rating: number;
  price_range: string | null;
  amenities: string[];
  services: string[];
  distance_from_center: number | null;
  created_at: string;
};

export type PreparationItem = {
  id: string;
  destination_id: string;
  category: string;
  item_name: string;
  reason: string | null;
  priority: string;
  created_at: string;
};

export type UserPreferences = {
  category: string;
  moods: string[];
  climate: string;
};
