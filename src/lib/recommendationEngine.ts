import { Destination, UserPreferences } from './supabase';

interface DestinationScore {
  destination: Destination;
  score: number;
  matchDetails: {
    categoryMatch: number;
    moodMatch: number;
    climateMatch: number;
  };
}

export function scoreDestinations(
  destinations: Destination[],
  preferences: UserPreferences
): DestinationScore[] {
  return destinations
    .map((destination) => {
      const categoryMatch = destination.category === preferences.category ? 100 : 0;

      const moodMatches = preferences.moods.filter((mood) =>
        destination.moods.includes(mood)
      ).length;
      const moodMatch = (moodMatches / Math.max(preferences.moods.length, 1)) * 100;

      const climateMatch = destination.climate_type === preferences.climate ? 100 : 0;

      const totalScore = (categoryMatch * 0.4 + moodMatch * 0.35 + climateMatch * 0.25);

      return {
        destination,
        score: totalScore,
        matchDetails: {
          categoryMatch,
          moodMatch,
          climateMatch,
        },
      };
    })
    .sort((a, b) => b.score - a.score);
}

export function getMatchPercentage(score: number): number {
  return Math.round(score);
}

export function getMatchLabel(percentage: number): string {
  if (percentage >= 90) return 'Perfect Match';
  if (percentage >= 75) return 'Excellent Match';
  if (percentage >= 60) return 'Good Match';
  if (percentage >= 45) return 'Fair Match';
  return 'Consider';
}
