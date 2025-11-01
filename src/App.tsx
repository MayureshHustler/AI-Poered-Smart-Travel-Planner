import { useState, useEffect } from 'react';
import { supabase, Destination, Hotel, PreparationItem, UserPreferences } from './lib/supabase';
import { scoreDestinations } from './lib/recommendationEngine';
import { Navigation } from './components/Navigation';
import { PreferencesForm } from './components/PreferencesForm';
import { HomePage } from './pages/HomePage';
import { ResultsPage } from './pages/ResultsPage';
import { PreparationPage } from './pages/PreparationPage';
import { HotelsPage } from './pages/HotelsPage';

type AppPage = 'home' | 'preferences' | 'results' | 'preparation' | 'hotels';

function App() {
  const [currentPage, setCurrentPage] = useState<AppPage>('home');
  const [preferences, setPreferences] = useState<UserPreferences | null>(null);
  const [destinations, setDestinations] = useState<Destination[]>([]);
  const [scoredDestinations, setScoredDestinations] = useState<Array<{ destination: Destination; score: number }>>([]);
  const [selectedDestination, setSelectedDestination] = useState<Destination | null>(null);
  const [preparationItems, setPreparationItems] = useState<PreparationItem[]>([]);
  const [hotels, setHotels] = useState<Hotel[]>([]);
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState<string | null>(null);

  useEffect(() => {
    fetchDestinations();
  }, []);

  const fetchDestinations = async () => {
    try {
      setIsLoading(true);
      const { data, error: fetchError } = await supabase
        .from('destinations')
        .select('*');

      if (fetchError) throw fetchError;
      setDestinations(data || []);
    } catch (err) {
      setError('Failed to load destinations');
      console.error(err);
    } finally {
      setIsLoading(false);
    }
  };

  const handlePreferencesSubmit = async (prefs: UserPreferences) => {
    try {
      setIsLoading(true);
      setPreferences(prefs);

      const scored = scoreDestinations(destinations, prefs);
      setScoredDestinations(scored);

      setCurrentPage('results');
    } catch (err) {
      setError('Failed to generate recommendations');
      console.error(err);
    } finally {
      setIsLoading(false);
    }
  };

  const handleSelectDestination = async (destination: Destination) => {
    try {
      setIsLoading(true);
      setSelectedDestination(destination);

      const { data: items, error: itemsError } = await supabase
        .from('preparation_items')
        .select('*')
        .eq('destination_id', destination.id);

      if (itemsError) throw itemsError;
      setPreparationItems(items || []);

      const { data: hotelsList, error: hotelsError } = await supabase
        .from('hotels')
        .select('*')
        .eq('destination_id', destination.id);

      if (hotelsError) throw hotelsError;
      setHotels(hotelsList || []);

      setCurrentPage('preparation');
    } catch (err) {
      setError('Failed to load destination details');
      console.error(err);
    } finally {
      setIsLoading(false);
    }
  };

  const handleNavigate = (page: string) => {
    if (page === 'home') {
      setCurrentPage('home');
      setPreferences(null);
      setSelectedDestination(null);
      setScoredDestinations([]);
      setPreparationItems([]);
      setHotels([]);
    }
  };

  return (
    <div className="min-h-screen bg-gray-50">
      <Navigation currentPage={currentPage} onNavigate={handleNavigate} />

      {error && (
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 mt-4">
          <div className="bg-red-50 border border-red-200 rounded-lg p-4 text-red-700">
            {error}
            <button
              onClick={() => setError(null)}
              className="ml-4 underline font-semibold"
            >
              Dismiss
            </button>
          </div>
        </div>
      )}

      <main className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        {currentPage === 'home' && <HomePage onStartPlanning={() => setCurrentPage('preferences')} />}

        {currentPage === 'preferences' && (
          <div className="py-12">
            <PreferencesForm onSubmit={handlePreferencesSubmit} isLoading={isLoading} />
          </div>
        )}

        {currentPage === 'results' && preferences && (
          <ResultsPage
            destinations={scoredDestinations}
            onSelectDestination={handleSelectDestination}
            onBack={() => setCurrentPage('preferences')}
          />
        )}

        {currentPage === 'preparation' && selectedDestination && (
          <PreparationPage
            destination={selectedDestination}
            items={preparationItems}
            onNext={() => setCurrentPage('hotels')}
            onBack={() => setCurrentPage('results')}
          />
        )}

        {currentPage === 'hotels' && selectedDestination && (
          <HotelsPage
            destination={selectedDestination}
            hotels={hotels}
            onBack={() => setCurrentPage('preparation')}
            onComplete={() => {
              setCurrentPage('home');
              setPreferences(null);
              setSelectedDestination(null);
              setScoredDestinations([]);
              setPreparationItems([]);
              setHotels([]);
            }}
          />
        )}
      </main>
    </div>
  );
}

export default App;
