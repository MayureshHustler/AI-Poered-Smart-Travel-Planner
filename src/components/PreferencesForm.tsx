import React, { useState } from 'react';
import { Button } from './Button';
import { Card } from './Card';
import { ChevronRight, ChevronLeft } from 'lucide-react';

interface PreferencesFormProps {
  onSubmit: (preferences: {
    category: string;
    moods: string[];
    climate: string;
  }) => void;
  isLoading?: boolean;
}

const CATEGORIES = ['beaches', 'mountains', 'urban', 'nature', 'cultural', 'adventure'];
const MOODS = ['peaceful', 'adventurous', 'romantic', 'family-friendly', 'spiritual', 'energetic'];
const CLIMATES = ['tropical', 'temperate', 'cold', 'arid', 'humid'];

export function PreferencesForm({ onSubmit, isLoading }: PreferencesFormProps) {
  const [step, setStep] = useState(1);
  const [selectedCategory, setSelectedCategory] = useState('');
  const [selectedMoods, setSelectedMoods] = useState<string[]>([]);
  const [selectedClimate, setSelectedClimate] = useState('');

  const toggleMood = (mood: string) => {
    setSelectedMoods((prev) =>
      prev.includes(mood) ? prev.filter((m) => m !== mood) : [...prev, mood]
    );
  };

  const handleNext = () => {
    if (step < 3) setStep(step + 1);
    else {
      onSubmit({
        category: selectedCategory,
        moods: selectedMoods,
        climate: selectedClimate,
      });
    }
  };

  const canProceed =
    (step === 1 && selectedCategory) ||
    (step === 2 && selectedMoods.length > 0) ||
    (step === 3 && selectedClimate);

  return (
    <div className="w-full max-w-2xl mx-auto">
      <div className="mb-8">
        <div className="flex gap-2">
          {[1, 2, 3].map((s) => (
            <div key={s} className="flex-1 h-2 rounded-full bg-gray-200">
              <div
                className={`h-full rounded-full transition-all duration-300 ${
                  s <= step ? 'bg-blue-600' : ''
                }`}
              />
            </div>
          ))}
        </div>
      </div>

      <Card className="p-8">
        {step === 1 && (
          <div>
            <h2 className="text-3xl font-bold text-gray-900 mb-2">Where do you want to go?</h2>
            <p className="text-gray-600 mb-8">Choose your preferred destination type</p>
            <div className="grid grid-cols-2 md:grid-cols-3 gap-4">
              {CATEGORIES.map((category) => (
                <button
                  key={category}
                  onClick={() => setSelectedCategory(category)}
                  className={`p-4 rounded-lg border-2 transition-all capitalize font-semibold ${
                    selectedCategory === category
                      ? 'border-blue-600 bg-blue-50 text-blue-600'
                      : 'border-gray-200 hover:border-gray-300 text-gray-700'
                  }`}
                >
                  {category}
                </button>
              ))}
            </div>
          </div>
        )}

        {step === 2 && (
          <div>
            <h2 className="text-3xl font-bold text-gray-900 mb-2">What is your mood?</h2>
            <p className="text-gray-600 mb-8">Select all that apply (at least one)</p>
            <div className="grid grid-cols-2 md:grid-cols-3 gap-4">
              {MOODS.map((mood) => (
                <button
                  key={mood}
                  onClick={() => toggleMood(mood)}
                  className={`p-4 rounded-lg border-2 transition-all capitalize font-semibold ${
                    selectedMoods.includes(mood)
                      ? 'border-blue-600 bg-blue-50 text-blue-600'
                      : 'border-gray-200 hover:border-gray-300 text-gray-700'
                  }`}
                >
                  {mood}
                </button>
              ))}
            </div>
          </div>
        )}

        {step === 3 && (
          <div>
            <h2 className="text-3xl font-bold text-gray-900 mb-2">What climate do you prefer?</h2>
            <p className="text-gray-600 mb-8">Select the climate that appeals to you</p>
            <div className="grid grid-cols-2 md:grid-cols-3 gap-4">
              {CLIMATES.map((climate) => (
                <button
                  key={climate}
                  onClick={() => setSelectedClimate(climate)}
                  className={`p-4 rounded-lg border-2 transition-all capitalize font-semibold ${
                    selectedClimate === climate
                      ? 'border-blue-600 bg-blue-50 text-blue-600'
                      : 'border-gray-200 hover:border-gray-300 text-gray-700'
                  }`}
                >
                  {climate}
                </button>
              ))}
            </div>
          </div>
        )}

        <div className="flex gap-4 mt-8">
          <Button
            variant="outline"
            onClick={() => setStep(Math.max(1, step - 1))}
            disabled={step === 1 || isLoading}
            className="flex-1"
          >
            <ChevronLeft size={20} />
            Back
          </Button>
          <Button
            onClick={handleNext}
            disabled={!canProceed || isLoading}
            isLoading={isLoading && step === 3}
            className="flex-1"
          >
            {step === 3 ? 'Find Destinations' : 'Next'}
            {step < 3 && <ChevronRight size={20} />}
          </Button>
        </div>
      </Card>
    </div>
  );
}
