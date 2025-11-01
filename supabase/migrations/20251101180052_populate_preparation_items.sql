/*
  # Populate Preparation Items

  Items needed for each destination based on climate and activities.
*/

-- Maldives Preparation Items (Tropical Beach)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Maldives'), 'clothing', 'Light cotton shirts', 'Hot tropical climate requires breathable fabrics', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Maldives'), 'clothing', 'Swim shorts/beach wear', 'Essential for water activities and beach', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Maldives'), 'clothing', 'Lightweight dresses/skirts', 'Stay cool in tropical heat', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Maldives'), 'accessories', 'High SPF sunscreen (50+)', 'Intense sun near equator', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Maldives'), 'accessories', 'Sunglasses', 'Protect eyes from UV rays and glare', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Maldives'), 'accessories', 'Wide-brim hat', 'Sun protection for extended outdoor time', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Maldives'), 'accessories', 'Snorkel gear', 'Best way to enjoy underwater beauty', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Maldives'), 'documents', 'Valid passport', 'International travel requirement', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Maldives'), 'health', 'Malaria prophylaxis', 'Consult doctor for tropical disease prevention', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Maldives'), 'health', 'Insect repellent', 'Protection against mosquitoes', 'recommended');

-- Bali Preparation Items (Tropical Cultural)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Bali'), 'clothing', 'Loose fitting clothes', 'Respect for temples and comfort in heat', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Bali'), 'clothing', 'Sarong or wrap', 'Required attire for temple visits', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Bali'), 'clothing', 'Comfortable walking shoes', 'Temples and markets require walkable footwear', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Bali'), 'accessories', 'Sunscreen SPF 30+', 'Tropical sun protection', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Bali'), 'accessories', 'Travel insurance', 'Medical coverage for tropical destinations', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Bali'), 'documents', 'Return ticket', 'Required for entry', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Bali'), 'gadgets', 'Portable charger', 'Unreliable power in some areas', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Bali'), 'health', 'Stomach medication', 'Adjust to local cuisine', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Bali'), 'health', 'Anti-diarrhea medicine', 'Common for travelers', 'recommended');

-- Swiss Alps Preparation Items (Cold Mountain)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Swiss Alps'), 'clothing', 'Warm jacket', 'Alpine temperatures can drop significantly', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Swiss Alps'), 'clothing', 'Thermal underwear', 'Essential for cold weather hiking', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Swiss Alps'), 'clothing', 'Hiking boots', 'Mountain terrain requires sturdy footwear', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Swiss Alps'), 'clothing', 'Warm hat and gloves', 'Mountain wind requires head/hand protection', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Swiss Alps'), 'clothing', 'Waterproof jacket', 'Mountain weather is unpredictable', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Swiss Alps'), 'accessories', 'Sunscreen for mountains', 'High altitude increases UV exposure', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Swiss Alps'), 'accessories', 'Altitude sickness medication', 'Prevention at high elevations', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Swiss Alps'), 'gear', 'Hiking poles', 'Reduces strain on knees during descent', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Swiss Alps'), 'health', 'Blister relief kit', 'Essential for hiking', 'recommended');

-- Santorini Preparation Items (Mediterranean Beach)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Santorini'), 'clothing', 'Light summer dresses/shirts', 'Warm Mediterranean climate', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Santorini'), 'clothing', 'Swimwear', 'Beach and pool activities', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Santorini'), 'clothing', 'Comfortable walking shoes', 'Explore old town and cliffside paths', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Santorini'), 'accessories', 'Sunscreen SPF 50+', 'Strong Mediterranean sun', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Santorini'), 'accessories', 'Light cardigan', 'Evenings can be cool', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Santorini'), 'accessories', 'Comfortable daypack', 'For sightseeing excursions', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Santorini'), 'documents', 'EU travel card/passport', 'Required for Greece', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Santorini'), 'health', 'Pain reliever', 'For any minor aches from walking', 'optional');

-- Iceland Preparation Items (Cold Nature)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Iceland'), 'clothing', 'Heavy winter coat', 'Extreme cold protection', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Iceland'), 'clothing', 'Thermal base layers', 'Multiple layers essential for extreme cold', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Iceland'), 'clothing', 'Wool sweater', 'Insulation even when wet', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Iceland'), 'clothing', 'Warm boots (waterproof)', 'Ice and snow on ground', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Iceland'), 'clothing', 'Insulated gloves', 'Extreme cold exposure', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Iceland'), 'clothing', 'Warm hat covering ears', 'Heat loss through head', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Iceland'), 'clothing', 'Thick wool socks', 'Moisture-wicking warmth', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Iceland'), 'accessories', 'Moisturizer and lip balm', 'Arctic dry air damages skin', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Iceland'), 'gadgets', 'Camera battery backups', 'Cold drains batteries quickly', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Iceland'), 'health', 'Vitamin D supplements', 'Limited daylight hours in winter', 'recommended');

-- Tokyo Preparation Items (Urban Temperate)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Tokyo'), 'clothing', 'Comfortable walking shoes', 'Walk extensively in bustling city', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Tokyo'), 'clothing', 'Respectful clothing', 'Temples require covered shoulders/knees', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Tokyo'), 'clothing', 'Light layers', 'Temperature varies by season', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Tokyo'), 'accessories', 'IC Card/SUICA', 'Use public transportation easily', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Tokyo'), 'documents', 'Pocket WiFi rental', 'Mobile connectivity is crucial', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Tokyo'), 'documents', 'Yen cash', 'Many places still cash-only', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Tokyo'), 'gadgets', 'Translation app', 'Language barrier in some areas', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Tokyo'), 'documents', 'Credit cards with chip', 'Better payment reliability', 'essential');

-- Morocco Preparation Items (Desert Cultural)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Morocco'), 'clothing', 'Long flowing shirts', 'Sun protection and cultural respect', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Morocco'), 'clothing', 'Long pants', 'Sun protection and respect in medinas', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Morocco'), 'clothing', 'Light scarf/shawl', 'Desert sun and cultural appropriateness', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Morocco'), 'clothing', 'Comfortable walking sandals', 'Medina exploration requires easy footwear', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Morocco'), 'accessories', 'Sunscreen SPF 50+', 'Desert sun is intense', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Morocco'), 'accessories', 'Camel trek gear', 'If planning desert camping', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Morocco'), 'health', 'Stomach medication', 'Adjust to local spiced cuisine', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Morocco'), 'documents', 'Adapter plug', 'Moroccan outlets are different', 'essential');

-- New Zealand Preparation Items (Nature Adventure)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'New Zealand'), 'clothing', 'Waterproof jacket', 'Weather changes quickly', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'New Zealand'), 'clothing', 'Hiking boots', 'Trails and rugged terrain', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'New Zealand'), 'clothing', 'Warm layers', 'Temperature varies by elevation', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'New Zealand'), 'clothing', 'Quick-dry clothing', 'Outdoor adventure activities', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'New Zealand'), 'accessories', 'Bug spray', 'Sandflies in some areas', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'New Zealand'), 'accessories', 'Sun protection', 'Ozone hole means stronger UV', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'New Zealand'), 'gear', 'Daypack', 'Hiking and exploration', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'New Zealand'), 'documents', 'Travel insurance with activities', 'Adventure activities covered', 'essential');

-- Thailand Preparation Items (Tropical Cultural)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Thailand'), 'clothing', 'Loose, respectful clothing', 'Temple visits and comfort', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Thailand'), 'clothing', 'Lightweight pants/skirts', 'Coverage for temples', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Thailand'), 'clothing', 'Flip flops/sandals', 'Easy to remove for temples', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Thailand'), 'accessories', 'Sunscreen SPF 30+', 'Tropical sun protection', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Thailand'), 'accessories', 'Mosquito repellent', 'Dengue and malaria prevention', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Thailand'), 'health', 'Typhoid vaccination', 'Check with doctor', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Thailand'), 'health', 'Anti-diarrhea medicine', 'Street food adjustment', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Thailand'), 'documents', 'Hotel booking confirmation', 'May be required for entry', 'essential');

-- Peru Preparation Items (Adventure Humid)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Peru'), 'clothing', 'Lightweight moisture-wicking shirt', 'Humid rainforest conditions', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Peru'), 'clothing', 'Hiking pants', 'Dense vegetation protection', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Peru'), 'clothing', 'Waterproof rain jacket', 'Rainforest can be wet', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Peru'), 'clothing', 'Sturdy hiking boots', 'Rough jungle terrain', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Peru'), 'accessories', 'Altitude medication', 'Machu Picchu is at high altitude', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Peru'), 'accessories', 'Insect repellent (DEET)', 'Jungle bugs and malaria prevention', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Peru'), 'health', 'Yellow fever vaccination', 'Check entry requirements', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Peru'), 'gear', 'Hiking trekking poles', 'Machu Picchu trails', 'recommended');

-- Norway Preparation Items (Cold Nature)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Norway'), 'clothing', 'Waterproof warm jacket', 'Nordic weather is unpredictable', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Norway'), 'clothing', 'Thermal layers', 'Cold climate protection', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Norway'), 'clothing', 'Waterproof hiking boots', 'Fjord trails can be wet', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Norway'), 'clothing', 'Warm hat and gloves', 'Frigid Nordic air', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Norway'), 'accessories', 'Sunscreen for high latitude', 'Summer sun can be intense', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Norway'), 'gadgets', 'Camera with extra batteries', 'Cold quickly drains batteries', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Norway'), 'documents', 'Hiking map', 'Norwegian trails are extensive', 'recommended');

-- Dubai Preparation Items (Desert Urban Luxury)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Dubai'), 'clothing', 'Light, loose clothing', 'Extreme desert heat', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Dubai'), 'clothing', 'Respectful attire for malls/restaurants', 'Cultural sensitivity required', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Dubai'), 'accessories', 'SPF 50+ sunscreen', 'Intense desert sun', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Dubai'), 'accessories', 'Sunglasses with UV protection', 'Bright sand and sun', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Dubai'), 'accessories', 'Wide-brim hat', 'Sun protection outdoors', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Dubai'), 'documents', 'Tourist sim card', 'Easy local connectivity', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Dubai'), 'health', 'Moisturizer', 'Dry desert air impacts skin', 'recommended');

-- Costa Rica Preparation Items (Tropical Adventure)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Costa Rica'), 'clothing', 'Waterproof rain gear', 'Frequent tropical showers', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Costa Rica'), 'clothing', 'Quick-dry clothing', 'Humidity and water activities', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Costa Rica'), 'clothing', 'Sturdy hiking boots', 'Jungle and zipline adventures', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Costa Rica'), 'accessories', 'Insect repellent with DEET', 'Mosquitoes and other insects', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Costa Rica'), 'accessories', 'SPF 30+ sunscreen', 'Tropical location', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Costa Rica'), 'health', 'Dengue fever prevention', 'Check vaccination requirements', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Costa Rica'), 'gear', 'Waterproof dry bag', 'River activities and rain', 'recommended');

-- Egypt Preparation Items (Desert Cultural)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Egypt'), 'clothing', 'Light cotton clothing', 'Desert heat protection', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Egypt'), 'clothing', 'Long sleeves/pants', 'Sun and cultural respect', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Egypt'), 'clothing', 'Head scarf/hat', 'Sun protection and cultural appropriateness', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Egypt'), 'accessories', 'SPF 50+ sunscreen', 'Intense desert sun', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Egypt'), 'accessories', 'Sunglasses', 'Sand and sun glare', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Egypt'), 'health', 'Stomach medication', 'Adjust to local water/food', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Egypt'), 'health', 'Antacid', 'Spiced foods may cause issues', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Egypt'), 'documents', 'Travel insurance', 'Coverage for medical emergencies', 'essential');

-- Canada Preparation Items (Cold Nature)
INSERT INTO preparation_items (destination_id, category, item_name, reason, priority) VALUES
  ((SELECT id FROM destinations WHERE name = 'Canada'), 'clothing', 'Heavy insulated jacket', 'Canadian winters are cold', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Canada'), 'clothing', 'Thermal underwear', 'Layering essential for outdoor activities', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Canada'), 'clothing', 'Waterproof snow boots', 'Snow and ice on ground', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Canada'), 'clothing', 'Wool hat covering ears', 'Heat loss from head', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Canada'), 'clothing', 'Insulated gloves', 'Prolonged cold exposure', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Canada'), 'accessories', 'Sunscreen for snow', 'UV reflection from snow', 'essential'),
  ((SELECT id FROM destinations WHERE name = 'Canada'), 'accessories', 'Lip balm', 'Cold air dries lips', 'recommended'),
  ((SELECT id FROM destinations WHERE name = 'Canada'), 'gear', 'Trekking poles', 'Snow and ice trails', 'recommended');
