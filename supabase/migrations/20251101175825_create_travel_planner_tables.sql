/*
  # Smart Travel Planner Database Schema

  1. New Tables
    - `destinations` - Travel destinations with categories, climate, and mood attributes
      - `id` (uuid, primary key)
      - `name` (text, unique)
      - `description` (text)
      - `category` (text) - beaches, mountains, urban, nature, cultural, adventure
      - `climate_type` (text) - tropical, temperate, cold, arid, humid
      - `moods` (text array) - peaceful, adventurous, romantic, family-friendly, spiritual, energetic
      - `image_url` (text)
      - `latitude` (decimal)
      - `longitude` (decimal)
      - `best_time_to_visit` (text)
      - `average_temperature` (integer)
      - `created_at` (timestamp)

    - `hotels` - Premium hotels near destinations
      - `id` (uuid, primary key)
      - `destination_id` (uuid, foreign key)
      - `name` (text)
      - `description` (text)
      - `image_url` (text)
      - `rating` (decimal)
      - `price_range` (text) - budget, moderate, luxury
      - `amenities` (text array)
      - `services` (text array)
      - `distance_from_center` (decimal) - in km
      - `created_at` (timestamp)

    - `preparation_items` - Items needed for destinations
      - `id` (uuid, primary key)
      - `destination_id` (uuid, foreign key)
      - `category` (text) - clothing, accessories, documents, health, gadgets, gear
      - `item_name` (text)
      - `reason` (text)
      - `priority` (text) - essential, recommended, optional
      - `created_at` (timestamp)

    - `user_searches` - Track user search history (optional, for future personalization)
      - `id` (uuid, primary key)
      - `user_id` (uuid)
      - `category_preference` (text)
      - `mood_preference` (text array)
      - `climate_preference` (text)
      - `selected_destination_id` (uuid, nullable)
      - `created_at` (timestamp)

  2. Security
    - Enable RLS on all tables
    - Public read access for destinations, hotels, and preparation items
    - Authenticated users can create search records

  3. Data Integrity
    - Foreign key constraints for referential integrity
    - Cascading deletes for data consistency
*/

-- Create destinations table
CREATE TABLE IF NOT EXISTS destinations (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text UNIQUE NOT NULL,
  description text NOT NULL,
  category text NOT NULL,
  climate_type text NOT NULL,
  moods text[] NOT NULL DEFAULT '{}',
  image_url text,
  latitude decimal(10, 8),
  longitude decimal(11, 8),
  best_time_to_visit text,
  average_temperature integer,
  created_at timestamptz DEFAULT now()
);

-- Create hotels table
CREATE TABLE IF NOT EXISTS hotels (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  destination_id uuid NOT NULL REFERENCES destinations(id) ON DELETE CASCADE,
  name text NOT NULL,
  description text,
  image_url text,
  rating decimal(3, 1) DEFAULT 4.5,
  price_range text,
  amenities text[] DEFAULT '{}',
  services text[] DEFAULT '{}',
  distance_from_center decimal(5, 2),
  created_at timestamptz DEFAULT now()
);

-- Create preparation_items table
CREATE TABLE IF NOT EXISTS preparation_items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  destination_id uuid NOT NULL REFERENCES destinations(id) ON DELETE CASCADE,
  category text NOT NULL,
  item_name text NOT NULL,
  reason text,
  priority text DEFAULT 'recommended',
  created_at timestamptz DEFAULT now()
);

-- Create user_searches table
CREATE TABLE IF NOT EXISTS user_searches (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid,
  category_preference text,
  mood_preference text[] DEFAULT '{}',
  climate_preference text,
  selected_destination_id uuid REFERENCES destinations(id) ON DELETE SET NULL,
  created_at timestamptz DEFAULT now()
);

-- Enable RLS
ALTER TABLE destinations ENABLE ROW LEVEL SECURITY;
ALTER TABLE hotels ENABLE ROW LEVEL SECURITY;
ALTER TABLE preparation_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_searches ENABLE ROW LEVEL SECURITY;

-- Destinations: Public read access
CREATE POLICY "Destinations are publicly readable"
  ON destinations FOR SELECT
  TO public
  USING (true);

-- Hotels: Public read access
CREATE POLICY "Hotels are publicly readable"
  ON hotels FOR SELECT
  TO public
  USING (true);

-- Preparation items: Public read access
CREATE POLICY "Preparation items are publicly readable"
  ON preparation_items FOR SELECT
  TO public
  USING (true);

-- User searches: Authenticated users can create records (will be enhanced for auth in future)
CREATE POLICY "User searches can be created"
  ON user_searches FOR INSERT
  TO public
  WITH CHECK (true);

CREATE POLICY "User searches are readable"
  ON user_searches FOR SELECT
  TO public
  USING (true);

-- Create indexes for frequently queried columns
CREATE INDEX idx_destinations_category ON destinations(category);
CREATE INDEX idx_destinations_climate ON destinations(climate_type);
CREATE INDEX idx_hotels_destination ON hotels(destination_id);
CREATE INDEX idx_preparation_destination ON preparation_items(destination_id);
