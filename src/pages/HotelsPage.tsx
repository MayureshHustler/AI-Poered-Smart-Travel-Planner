import React, { useState } from 'react';
import { Card } from '../components/Card';
import { Button } from '../components/Button';
import { Destination, Hotel } from '../lib/supabase';
import { Modal } from '../components/Modal';
import { Star, MapPin, Wifi, Utensils, Dumbbell, Droplet, Heart } from 'lucide-react';

interface HotelsPageProps {
  destination: Destination;
  hotels: Hotel[];
  onBack: () => void;
  onComplete: () => void;
}

interface AmenityIcon {
  [key: string]: React.ReactNode;
}

const AMENITY_ICONS: AmenityIcon = {
  wifi: <Wifi size={18} />,
  restaurant: <Utensils size={18} />,
  gym: <Dumbbell size={18} />,
  spa: <Droplet size={18} />,
};

export function HotelsPage({
  destination,
  hotels,
  onBack,
  onComplete,
}: HotelsPageProps) {
  const [selectedHotel, setSelectedHotel] = useState<Hotel | null>(null);
  const [favorites, setFavorites] = useState<Set<string>>(new Set());
  const [sortBy, setSortBy] = useState<'rating' | 'distance' | 'price'>('rating');

  const toggleFavorite = (hotelId: string) => {
    const newFavorites = new Set(favorites);
    if (newFavorites.has(hotelId)) {
      newFavorites.delete(hotelId);
    } else {
      newFavorites.add(hotelId);
    }
    setFavorites(newFavorites);
  };

  const sortedHotels = [...hotels].sort((a, b) => {
    switch (sortBy) {
      case 'rating':
        return b.rating - a.rating;
      case 'distance':
        return (a.distance_from_center || 0) - (b.distance_from_center || 0);
      case 'price':
        const priceOrder = { budget: 1, moderate: 2, luxury: 3 };
        return (priceOrder[a.price_range as keyof typeof priceOrder] || 0) -
               (priceOrder[b.price_range as keyof typeof priceOrder] || 0);
      default:
        return 0;
    }
  });

  return (
    <div className="min-h-screen bg-gray-50 py-12">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex items-start justify-between mb-12">
          <div>
            <h1 className="text-4xl font-bold text-gray-900">
              Premium Hotels in {destination.name}
            </h1>
            <p className="text-gray-600 mt-2">
              Discover the best accommodations with premium amenities
            </p>
          </div>
          <div className="flex gap-2">
            <Button variant="outline" onClick={onBack}>
              Back to Checklist
            </Button>
            <Button onClick={onComplete}>
              Complete Trip Planning
            </Button>
          </div>
        </div>

        <div className="mb-6 flex gap-3">
          <div className="text-sm font-semibold text-gray-700">Sort by:</div>
          {(['rating', 'distance', 'price'] as const).map((option) => (
            <button
              key={option}
              onClick={() => setSortBy(option)}
              className={`px-4 py-2 rounded-lg capitalize font-medium transition-all ${
                sortBy === option
                  ? 'bg-blue-600 text-white'
                  : 'bg-white text-gray-700 hover:bg-gray-100 border border-gray-200'
              }`}
            >
              {option}
            </button>
          ))}
        </div>

        <div className="grid md:grid-cols-2 lg:grid-cols-3 gap-6 mb-8">
          {sortedHotels.map((hotel) => (
            <Card
              key={hotel.id}
              className="overflow-hidden hover:shadow-xl transition-all flex flex-col"
            >
              <div className="relative h-48 bg-gray-200 overflow-hidden">
                {hotel.image_url && (
                  <img
                    src={hotel.image_url}
                    alt={hotel.name}
                    className="w-full h-full object-cover hover:scale-110 transition-transform duration-300"
                  />
                )}
                <button
                  onClick={() => toggleFavorite(hotel.id)}
                  className="absolute top-4 right-4 p-2 bg-white rounded-full shadow-md hover:bg-gray-100 transition-colors"
                >
                  <Heart
                    size={20}
                    className={favorites.has(hotel.id) ? 'fill-red-500 text-red-500' : 'text-gray-400'}
                  />
                </button>
                <div className="absolute bottom-4 left-4 bg-white bg-opacity-90 backdrop-blur rounded-lg px-3 py-1.5 flex items-center gap-1">
                  <Star size={18} className="fill-yellow-400 text-yellow-400" />
                  <span className="font-bold text-gray-900">{hotel.rating}</span>
                </div>
              </div>

              <div className="p-6 flex-1 flex flex-col">
                <h3 className="text-xl font-bold text-gray-900 mb-2">{hotel.name}</h3>

                {hotel.distance_from_center !== null && (
                  <div className="flex items-center gap-2 text-sm text-gray-600 mb-3">
                    <MapPin size={16} className="text-red-500" />
                    <span>{hotel.distance_from_center} km from center</span>
                  </div>
                )}

                <div className="mb-4">
                  <span
                    className={`inline-block px-3 py-1 rounded-full text-sm font-semibold ${
                      hotel.price_range === 'luxury'
                        ? 'bg-purple-100 text-purple-700'
                        : hotel.price_range === 'moderate'
                          ? 'bg-blue-100 text-blue-700'
                          : 'bg-green-100 text-green-700'
                    }`}
                  >
                    {hotel.price_range?.toUpperCase() || 'N/A'}
                  </span>
                </div>

                {hotel.description && (
                  <p className="text-gray-600 text-sm mb-4 line-clamp-2">
                    {hotel.description}
                  </p>
                )}

                {hotel.amenities.length > 0 && (
                  <div className="mb-4">
                    <p className="text-sm font-semibold text-gray-700 mb-2">Key Amenities:</p>
                    <div className="flex flex-wrap gap-2">
                      {hotel.amenities.slice(0, 3).map((amenity, idx) => (
                        <span
                          key={idx}
                          className="px-2 py-1 bg-blue-50 text-blue-700 text-xs rounded-full"
                        >
                          {amenity}
                        </span>
                      ))}
                      {hotel.amenities.length > 3 && (
                        <span className="px-2 py-1 bg-gray-100 text-gray-700 text-xs rounded-full">
                          +{hotel.amenities.length - 3} more
                        </span>
                      )}
                    </div>
                  </div>
                )}

                <div className="mt-auto">
                  <Button
                    onClick={() => setSelectedHotel(hotel)}
                    variant="outline"
                    className="w-full"
                  >
                    View Details
                  </Button>
                </div>
              </div>
            </Card>
          ))}
        </div>

        <Modal
          isOpen={selectedHotel !== null}
          onClose={() => setSelectedHotel(null)}
          title={selectedHotel?.name || ''}
        >
          {selectedHotel && (
            <div className="space-y-6">
              {selectedHotel.image_url && (
                <img
                  src={selectedHotel.image_url}
                  alt={selectedHotel.name}
                  className="w-full h-64 object-cover rounded-lg"
                />
              )}

              <div>
                <h3 className="text-lg font-bold text-gray-900 mb-2">About</h3>
                <p className="text-gray-700">{selectedHotel.description}</p>
              </div>

              <div className="grid md:grid-cols-2 gap-6">
                <div>
                  <h3 className="text-lg font-bold text-gray-900 mb-3">Amenities</h3>
                  <ul className="space-y-2">
                    {selectedHotel.amenities.map((amenity, idx) => (
                      <li
                        key={idx}
                        className="flex items-center gap-2 text-gray-700"
                      >
                        {AMENITY_ICONS[amenity.toLowerCase()] || <div className="w-4" />}
                        {amenity}
                      </li>
                    ))}
                  </ul>
                </div>

                <div>
                  <h3 className="text-lg font-bold text-gray-900 mb-3">Services</h3>
                  <ul className="space-y-2">
                    {selectedHotel.services.map((service, idx) => (
                      <li key={idx} className="text-gray-700">
                        ✓ {service}
                      </li>
                    ))}
                  </ul>
                </div>
              </div>

              <div className="grid grid-cols-3 gap-4 pt-4 border-t">
                <div>
                  <p className="text-sm text-gray-600">Rating</p>
                  <p className="text-2xl font-bold text-yellow-500">
                    {selectedHotel.rating}
                  </p>
                </div>
                <div>
                  <p className="text-sm text-gray-600">Price Range</p>
                  <p className="text-lg font-semibold text-gray-900 capitalize">
                    {selectedHotel.price_range}
                  </p>
                </div>
                <div>
                  <p className="text-sm text-gray-600">Distance</p>
                  <p className="text-lg font-semibold text-gray-900">
                    {selectedHotel.distance_from_center} km
                  </p>
                </div>
              </div>
            </div>
          )}
        </Modal>
      </div>
    </div>
  );
}
