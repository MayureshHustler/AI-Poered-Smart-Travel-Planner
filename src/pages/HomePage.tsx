import React from 'react';
import { Button } from '../components/Button';
import { MapPin, CheckCircle, Hotel } from 'lucide-react';

interface HomePageProps {
  onStartPlanning: () => void;
}

export function HomePage({ onStartPlanning }: HomePageProps) {
  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 to-green-50">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-20">
        <div className="text-center mb-16">
          <div className="inline-flex items-center gap-3 mb-6 px-4 py-2 bg-blue-100 text-blue-700 rounded-full">
            <MapPin size={20} />
            <span className="font-semibold">Discover Your Perfect Destination</span>
          </div>
          <h1 className="text-5xl md:text-7xl font-bold text-gray-900 mb-6 leading-tight">
            Your AI-Powered <span className="text-blue-600">Travel Planner</span>
          </h1>
          <p className="text-xl text-gray-600 max-w-2xl mx-auto mb-10">
            Tell us your preferences and we'll recommend the perfect destination, prepare you with a personalized checklist, and show you the best luxury hotels.
          </p>
          <Button
            size="lg"
            onClick={onStartPlanning}
            className="inline-flex gap-2"
          >
            <MapPin size={24} />
            Start Planning Now
          </Button>
        </div>

        <div className="grid md:grid-cols-3 gap-8 mb-16">
          <div className="bg-white rounded-lg shadow-md p-8 hover:shadow-lg transition-shadow">
            <div className="w-12 h-12 bg-blue-100 rounded-lg flex items-center justify-center mb-4">
              <MapPin className="text-blue-600" size={24} />
            </div>
            <h3 className="text-xl font-bold text-gray-900 mb-3">Share Your Preferences</h3>
            <p className="text-gray-600">
              Tell us about your favorite destination types, moods, and climate preferences through a simple guided process.
            </p>
          </div>

          <div className="bg-white rounded-lg shadow-md p-8 hover:shadow-lg transition-shadow">
            <div className="w-12 h-12 bg-green-100 rounded-lg flex items-center justify-center mb-4">
              <CheckCircle className="text-green-600" size={24} />
            </div>
            <h3 className="text-xl font-bold text-gray-900 mb-3">Get Smart Recommendations</h3>
            <p className="text-gray-600">
              Receive AI-powered destination recommendations matched to your preferences with a compatibility score.
            </p>
          </div>

          <div className="bg-white rounded-lg shadow-md p-8 hover:shadow-lg transition-shadow">
            <div className="w-12 h-12 bg-amber-100 rounded-lg flex items-center justify-center mb-4">
              <Hotel className="text-amber-600" size={24} />
            </div>
            <h3 className="text-xl font-bold text-gray-900 mb-3">Plan Your Stay</h3>
            <p className="text-gray-600">
              Get a personalized packing list and discover premium hotels with amenities perfect for your trip.
            </p>
          </div>
        </div>

        <div className="bg-white rounded-lg shadow-md p-12 mb-16">
          <h2 className="text-3xl font-bold text-gray-900 mb-8 text-center">How It Works</h2>
          <div className="grid md:grid-cols-4 gap-6">
            <div className="text-center">
              <div className="w-12 h-12 bg-blue-600 text-white rounded-full flex items-center justify-center font-bold text-lg mx-auto mb-4">
                1
              </div>
              <h3 className="font-semibold text-gray-900 mb-2">Preferences</h3>
              <p className="text-gray-600 text-sm">Choose your destination type, mood, and climate</p>
            </div>
            <div className="text-center">
              <div className="w-12 h-12 bg-blue-600 text-white rounded-full flex items-center justify-center font-bold text-lg mx-auto mb-4">
                2
              </div>
              <h3 className="font-semibold text-gray-900 mb-2">Destinations</h3>
              <p className="text-gray-600 text-sm">Browse AI-recommended places matching your style</p>
            </div>
            <div className="text-center">
              <div className="w-12 h-12 bg-blue-600 text-white rounded-full flex items-center justify-center font-bold text-lg mx-auto mb-4">
                3
              </div>
              <h3 className="font-semibold text-gray-900 mb-2">Preparation</h3>
              <p className="text-gray-600 text-sm">Get personalized packing and prep checklists</p>
            </div>
            <div className="text-center">
              <div className="w-12 h-12 bg-blue-600 text-white rounded-full flex items-center justify-center font-bold text-lg mx-auto mb-4">
                4
              </div>
              <h3 className="font-semibold text-gray-900 mb-2">Hotels</h3>
              <p className="text-gray-600 text-sm">Explore premium accommodations nearby</p>
            </div>
          </div>
        </div>

        <div className="text-center">
          <h2 className="text-3xl font-bold text-gray-900 mb-6">Ready to explore the world?</h2>
          <Button
            size="lg"
            onClick={onStartPlanning}
            className="inline-flex gap-2"
          >
            Start Your Journey
          </Button>
        </div>
      </div>
    </div>
  );
}
