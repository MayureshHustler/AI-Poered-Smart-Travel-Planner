/*
  # Populate Hotels Data

  Premium hotels for each destination with amenities and services.
*/

-- Maldives Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Maldives'), 'The Muraka Resort', 'Luxury overwater bungalows with direct lagoon access and underwater restaurant views.', 'https://images.pexels.com/photos/2156881/pexels-photo-2156881.jpeg', 4.8, 'luxury', ARRAY['Overwater bungalows', 'Private beach', 'Spa', 'Water sports', 'Infinity pool'], ARRAY['Room service', 'Concierge', 'Snorkeling', 'Diving lessons'], 2.5),
  ((SELECT id FROM destinations WHERE name = 'Maldives'), 'Soneva Jani', 'Ultra-luxury resort with glass villas and astronomical experiences. Premium all-inclusive.', 'https://images.pexels.com/photos/1268855/pexels-photo-1268855.jpeg', 4.9, 'luxury', ARRAY['Glass villas', 'Observatory', 'Slide to lagoon', 'Cinema', 'Spa'], ARRAY['Personalized service', 'Private chef', 'Water activities'], 3.0),
  ((SELECT id FROM destinations WHERE name = 'Maldives'), 'Emerald Maldives', 'Stylish mid-range resort with excellent food and water sports facilities.', 'https://images.pexels.com/photos/2156881/pexels-photo-2156881.jpeg', 4.4, 'moderate', ARRAY['Beachfront rooms', 'Restaurant', 'Bar', 'Diving center', 'Fitness'], ARRAY['Scuba diving', 'Island hopping', 'Fishing'], 1.5);

-- Bali Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Bali'), 'Bulgari Resort Bali', 'Luxury clifftop resort with private beach, yoga, and spiritual experiences.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.7, 'luxury', ARRAY['Private beach', 'Yoga center', 'Spa', 'Villa pool', 'Fine dining'], ARRAY['Spiritual guidance', 'Meditation', 'Healing arts'], 8.0),
  ((SELECT id FROM destinations WHERE name = 'Bali'), 'Ubud Terrace Hotel', 'Mid-range hotel nestled in rice paddies with cultural immersion activities.', 'https://images.pexels.com/photos/1458457/pexels-photo-1458457.jpeg', 4.3, 'moderate', ARRAY['Rice paddy views', 'Yoga', 'Restaurant', 'Library', 'Garden'], ARRAY['Cultural tours', 'Art classes', 'Cooking classes'], 0.5),
  ((SELECT id FROM destinations WHERE name = 'Bali'), 'The Pavilions Bali', 'Boutique resort combining tradition and modern luxury with excellent dining.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.5, 'luxury', ARRAY['Private pools', 'Fine dining', 'Spa', 'Library', 'Lounge'], ARRAY['Concierge', 'Guest relations', 'Activities'], 5.0);

-- Swiss Alps Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Swiss Alps'), 'The Chedi Andermatt', 'Luxury mountain resort with wellness and alpine activities.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.7, 'luxury', ARRAY['Spa', 'Fine dining', 'Fireplace lounge', 'Library', 'View'], ARRAY['Mountain guide', 'Ski lessons', 'Wellness'], 2.0),
  ((SELECT id FROM destinations WHERE name = 'Swiss Alps'), 'Alpenrose Hotel', 'Family-friendly alpine hotel with great hiking access and traditional charm.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.2, 'moderate', ARRAY['Restaurant', 'Bar', 'Hiking maps', 'Equipment storage', 'Terrace'], ARRAY['Hiking guides', 'Peak reservations', 'Equipment rental'], 0.8);

-- Santorini Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Santorini'), 'Astra Suites', 'Clifftop luxury with caldera views and romantic sunset experiences.', 'https://images.pexels.com/photos/3155666/pexels-photo-3155666.jpeg', 4.8, 'luxury', ARRAY['Infinity pool', 'Caldera views', 'Spa', 'Fine dining', 'Jacuzzi'], ARRAY['Concierge', 'Wine tours', 'Sunset viewing'], 2.5),
  ((SELECT id FROM destinations WHERE name = 'Santorini'), 'Chromata Hotel', 'Charming mid-range hotel with stunning views and excellent breakfast.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.4, 'moderate', ARRAY['Rooftop bar', 'Restaurant', 'Pool', 'Library', 'Views'], ARRAY['Car rental', 'Tour booking', 'Restaurant'], 1.0);

-- Iceland Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Iceland'), 'The Retreat at Blue Lagoon', 'Luxury resort integrated with Iceland famous geothermal spa.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.9, 'luxury', ARRAY['Blue Lagoon access', 'Spa', 'Sauna', 'Restaurant', 'Minimalist design'], ARRAY['Spa treatments', 'Island tours', 'Northern lights'], 40.0),
  ((SELECT id FROM destinations WHERE name = 'Iceland'), 'Hotel Borg', 'Historic hotel in central Reykjavik with modern amenities and central location.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.3, 'moderate', ARRAY['Restaurant', 'Bar', 'Fitness', 'Central location', 'Library'], ARRAY['Tour booking', 'Car rental', 'Information'], 0.2);

-- Tokyo Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Tokyo'), 'Park Hyatt Tokyo', 'Iconic luxury hotel with stunning city views and multiple fine dining restaurants.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.8, 'luxury', ARRAY['City views', 'Fine dining', 'Spa', 'Pool', 'Bars'], ARRAY['Concierge', 'Room service', 'Cultural tours'], 5.0),
  ((SELECT id FROM destinations WHERE name = 'Tokyo'), 'Hotel Gracery Shinjuku', 'Modern mid-range hotel in vibrant Shinjuku district with great value and location.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.2, 'moderate', ARRAY['Rooftop bar', 'Restaurant', 'Fitness', 'Central location', 'Business center'], ARRAY['City tours', 'Restaurant reservation', 'Transport'], 0.1);

-- Morocco Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Morocco'), 'Luxury Riad Karmola', 'Authentic riad in Marrakech medina with rooftop terrace and cultural immersion.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.6, 'luxury', ARRAY['Rooftop terrace', 'Hammam', 'Courtyard', 'Restaurant', 'Library'], ARRAY['Medina tours', 'Hammam service', 'Cooking classes'], 0.3),
  ((SELECT id FROM destinations WHERE name = 'Morocco'), 'Desert Camp Merzouga', 'Authentic desert experience with Berber camps and camel trekking.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.4, 'moderate', ARRAY['Desert view', 'Campfire', 'Moroccan food', 'Guides', 'Camels'], ARRAY['Camel trekking', 'Star gazing', 'Cultural guides'], 15.0);

-- New Zealand Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'New Zealand'), 'Hilton Lake Taupo', 'Luxury lakeside resort with spa and adventure activity access.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.6, 'luxury', ARRAY['Lake views', 'Spa', 'Restaurant', 'Pool', 'Activities desk'], ARRAY['Adventure tours', 'Spa', 'Equipment rental'], 2.0),
  ((SELECT id FROM destinations WHERE name = 'New Zealand'), 'Hobbiton Movie Set Tours Hotel', 'Unique mid-range accommodation near Hobbiton with movie set access.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.5, 'moderate', ARRAY['Movie set access', 'Restaurant', 'Tours', 'Garden', 'Lounge'], ARRAY['Movie tours', 'Dining', 'Transport'], 2.5);

-- Thailand Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Thailand'), 'Banyan Tree Bangkok', 'Ultra-luxury hotel with spa, fine dining, and skyline views.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.7, 'luxury', ARRAY['Spa', 'Fine dining', 'Infinity pool', 'Fitness', 'Views'], ARRAY['Concierge', 'Spa', 'Restaurant'], 5.0),
  ((SELECT id FROM destinations WHERE name = 'Thailand'), 'Chiang Mai Old City Hotel', 'Charming mid-range hotel in the heart of old city with temple nearby.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.3, 'moderate', ARRAY['Rooftop terrace', 'Restaurant', 'Cultural center', 'Courtyard', 'Temple views'], ARRAY['Temple tours', 'Cooking classes', 'City tours'], 0.5);

-- Peru Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Peru'), 'Inkaterra Machu Picchu Pueblo Hotel', 'Luxury eco-lodge near Machu Picchu with guided nature experiences.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.7, 'luxury', ARRAY['Cloud forest', 'Naturalist guides', 'Spa', 'Restaurant', 'Observatory'], ARRAY['Machu Picchu tours', 'Nature walks', 'Spa'], 6.0),
  ((SELECT id FROM destinations WHERE name = 'Peru'), 'Lima Tower Hotel', 'Modern mid-range hotel in Lima with easy access to attractions.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.2, 'moderate', ARRAY['Restaurant', 'Bar', 'Fitness', 'Central location', 'Tour desk'], ARRAY['City tours', 'Restaurant reservation', 'Transport'], 1.0);

-- Norway Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Norway'), 'Flam Railway Hotel', 'Scenic hotel on Norways most beautiful railway route with fjord views.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.5, 'moderate', ARRAY['Fjord views', 'Restaurant', 'Railway access', 'Hiking', 'Scenic'], ARRAY['Railway bookings', 'Hiking guides', 'Boat tours'], 0.5);

-- Dubai Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Dubai'), 'Burj Al Arab Jumeirah', 'Iconic luxury sail-shaped hotel with private beach and ultra-premium service.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.8, 'luxury', ARRAY['Private beach', 'Infinity pool', 'Spa', 'Fine dining', 'Helicopter pad'], ARRAY['Concierge', 'Beach service', 'Fine dining'], 25.0),
  ((SELECT id FROM destinations WHERE name = 'Dubai'), 'Jumeirah Creekside Hotel', 'Luxury creek-side resort with garden access and multiple amenities.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.6, 'luxury', ARRAY['Creek views', 'Garden', 'Spa', 'Pool', 'Fine dining'], ARRAY['Spa', 'Dining', 'Activities'], 3.0);

-- Costa Rica Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Costa Rica'), 'Four Seasons Resort Peninsula Papagayo', 'Ultra-luxury beachfront resort with wildlife and adventure activities.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.8, 'luxury', ARRAY['Private beach', 'Spa', 'Fine dining', 'Zip-line', 'Wildlife'], ARRAY['Adventure tours', 'Spa', 'Concierge'], 15.0),
  ((SELECT id FROM destinations WHERE name = 'Costa Rica'), 'Arenal Springs Resort', 'Eco-luxury resort near Arenal volcano with hot springs and nature activities.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.5, 'moderate', ARRAY['Hot springs', 'Volcano view', 'Restaurant', 'Trails', 'Naturalist'], ARRAY['Volcano tours', 'Nature walks', 'Activities'], 2.5);

-- Egypt Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Egypt'), 'Sofitel Legend Old Cataract Aswan', 'Historic luxury hotel overlooking the Nile with Nubian heritage.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.7, 'luxury', ARRAY['Nile views', 'Spa', 'Fine dining', 'Library', 'Terrace'], ARRAY['Nile cruises', 'Historical tours', 'Dining'], 1.0),
  ((SELECT id FROM destinations WHERE name = 'Egypt'), 'Giza Plateau Hotel', 'Mid-range hotel with direct pyramid views and easy tour access.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.2, 'moderate', ARRAY['Pyramid views', 'Restaurant', 'Tour desk', 'Garden', 'Terrace'], ARRAY['Pyramid tours', 'Guide service', 'Transport'], 0.5);

-- Canada Hotels
INSERT INTO hotels (destination_id, name, description, image_url, rating, price_range, amenities, services, distance_from_center) VALUES
  ((SELECT id FROM destinations WHERE name = 'Canada'), 'Fairmont Lake Louise', 'Iconic mountain resort with glacier views and alpine activities.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.7, 'luxury', ARRAY['Lake views', 'Spa', 'Fine dining', 'Activities', 'Scenic'], ARRAY['Mountain guides', 'Adventure', 'Dining'], 1.0),
  ((SELECT id FROM destinations WHERE name = 'Canada'), 'Whistler Village Hotel', 'Mountain resort near ski slopes with year-round adventure activities.', 'https://images.pexels.com/photos/1631317/pexels-photo-1631317.jpeg', 4.4, 'moderate', ARRAY['Ski access', 'Restaurant', 'Fitness', 'Activities', 'Village center'], ARRAY['Ski lessons', 'Mountain tours', 'Equipment rental'], 0.2);
