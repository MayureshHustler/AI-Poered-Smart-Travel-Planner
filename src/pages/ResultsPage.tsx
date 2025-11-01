import React, { useState } from 'react';
import { Card } from '../components/Card';
import { Button } from '../components/Button';
import { Destination } from '../lib/supabase';
import { getMatchPercentage, getMatchLabel } from '../lib/recommendationEngine';
import { Thermometer, Eye, MapPin, Sparkles } from 'lucide-react';

interface ResultsPageProps {
  destinations: Array<{
    destination: Destination;
    score: number;
  }>;
  onSelectDestination: (destination: Destination) => void;
  onBack: () => void;
}

export function ResultsPage({ destinations, onSelectDestination, onBack }: ResultsPageProps) {
  const [selectedId, setSelectedId] = useState<string | null>(null);

  return (
    <div className="min-h-screen bg-gray-50 py-12">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex items-center justify-between mb-12">
          <div>
            <h1 className="text-4xl font-bold text-gray-900">Your Perfect Destinations</h1>
            <p className="text-gray-600 mt-2">Ranked by compatibility with your preferences</p>
          </div>
          <Button variant="outline" onClick={onBack}>
            Back to Preferences
          </Button>
        </div>

        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          {destinations.map(({ destination, score }) => {
            const matchPercentage = getMatchPercentage(score);
            const matchLabel = getMatchLabel(matchPercentage);
            const isSelected = selectedId === destination.id;

            return (
              <Card
                key={destination.id}
                onClick={() => setSelectedId(destination.id)}
                isClickable={true}
                className={`overflow-hidden transition-all ${
                  isSelected ? 'ring-2 ring-blue-600 shadow-lg' : ''
                }`}
              >
                <div className="relative h-48 bg-gray-200 overflow-hidden">
                  {destination.image_url && (
                    <img
                      src={destination.image_url}
                      alt={destination.name}
                      className="w-full h-full object-cover hover:scale-110 transition-transform duration-300"
                    />
                  )}
                  <div className="absolute top-4 right-4 bg-white bg-opacity-90 backdrop-blur rounded-lg px-3 py-1.5 flex items-center gap-2">
                    <Sparkles size={18} className="text-blue-600" />
                    <span className="font-bold text-gray-900">{matchPercentage}%</span>
                  </div>
                </div>

                <div className="p-6">
                  <h3 className="text-2xl font-bold text-gray-900 mb-2">{destination.name}</h3>

                  <p className="text-sm text-blue-600 font-semibold mb-3">{matchLabel}</p>

                  <p className="text-gray-600 text-sm mb-4 line-clamp-2">
                    {destination.description}
                  </p>

                  <div className="space-y-2 mb-6">
                    <div className="flex items-center gap-2 text-sm text-gray-700">
                      <Thermometer size={16} className="text-orange-500" />
                      <span>
                        {destination.average_temperature}°C -{' '}
                        {destination.climate_type.charAt(0).toUpperCase() +
                          destination.climate_type.slice(1)}
                      </span>
                    </div>
                    <div className="flex items-center gap-2 text-sm text-gray-700">
                      <Eye size={16} className="text-green-500" />
                      <span>{destination.best_time_to_visit}</span>
                    </div>
                    <div className="flex items-center gap-2 text-sm text-gray-700">
                      <MapPin size={16} className="text-red-500" />
                      <span>{destination.category.toUpperCase()}</span>
                    </div>
                  </div>

                  <div className="flex flex-wrap gap-2 mb-6">
                    {destination.moods.map((mood) => (
                      <span
                        key={mood}
                        className="px-3 py-1 bg-blue-50 text-blue-700 text-xs font-medium rounded-full"
                      >
                        {mood}
                      </span>
                    ))}
                  </div>

                  {isSelected && (
                    <Button
                      size="lg"
                      onClick={(e) => {
                        e.stopPropagation();
                        onSelectDestination(destination);
                      }}
                      className="w-full"
                    >
                      Explore This Destination
                    </Button>
                  )}
                </div>
              </Card>
            );
          })}
        </div>
      </div>
    </div>
  );
}
