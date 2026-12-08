'use client';

import { useEffect, useState, Suspense } from 'react';
import { useSearchParams } from 'next/navigation';
import { supabase } from '@/lib/supabase';
import { Property, ABUJA_AREAS, PROPERTY_TYPES, formatNaira } from '@/lib/types';
import { PropertyCard } from '@/components/property-card';
import { Search } from 'lucide-react';

const PRICE_FILTERS = [
  { value: '', label: 'Any Price' },
  { value: '0-50000000', label: 'Under ₦50m' },
  { value: '50000000-100000000', label: '₦50m – ₦100m' },
  { value: '100000000-200000000', label: '₦100m – ₦200m' },
  { value: '200000000-400000000', label: '₦200m – ₦400m' },
  { value: '400000000-', label: '₦400m+' },
];

function priceMatches(price: number, filter: string): boolean {
  if (!filter) return true;
  const [minStr, maxStr] = filter.split('-');
  const min = minStr ? Number(minStr) : 0;
  const max = maxStr ? Number(maxStr) : Infinity;
  return price >= min && price <= max;
}

function PropertiesPageInner() {
  const searchParams = useSearchParams();
  const [properties, setProperties] = useState<Property[]>([]);
  const [loading, setLoading] = useState(true);
  const [area, setArea] = useState(searchParams.get('area') || '');
  const [type, setType] = useState(searchParams.get('type') || '');
  const [price, setPrice] = useState(searchParams.get('price') || '');

  useEffect(() => {
    setArea(searchParams.get('area') || '');
    setType(searchParams.get('type') || '');
    setPrice(searchParams.get('price') || '');
  }, [searchParams]);

  useEffect(() => {
    supabase
      .from('properties')
      .select('*')
      .order('created_at', { ascending: false })
      .then(({ data }) => {
        setProperties((data as Property[]) || []);
        setLoading(false);
      });
  }, []);

  const filtered = properties.filter(
    (p) =>
      (!area || p.area === area) &&
      (!type || p.property_type === type) &&
      priceMatches(p.price, price)
  );

  const selectClass =
    'h-11 w-full appearance-none rounded-lg border border-[#e3ddcb] bg-white px-4 text-sm text-gray-800 outline-none transition focus:border-[#0c2a1e] focus:ring-2 focus:ring-[#d4af37]/40';

  return (
    <div className="bg-[#faf8f2] pb-20">
      <section className="dark-green-gradient pb-10 pt-28">
        <div className="mx-auto max-w-7xl px-4 sm:px-6 lg:px-8">
          <h1 className="font-[family-name:var(--font-playfair)] text-3xl font-bold text-white sm:text-4xl">
            All <span className="gold-gradient-text">Properties</span>
          </h1>
          <p className="mt-2 text-white/70">
            Browse verified homes across Abuja. Filter by area, type and price.
          </p>

          <div className="mt-8 grid gap-3 rounded-2xl border border-white/15 bg-white/95 p-4 shadow-xl sm:grid-cols-3">
            <select value={area} onChange={(e) => setArea(e.target.value)} className={selectClass} aria-label="Filter by area">
              <option value="">Any Area</option>
              {ABUJA_AREAS.map((a) => (
                <option key={a} value={a}>{a}</option>
              ))}
            </select>
            <select value={type} onChange={(e) => setType(e.target.value)} className={selectClass} aria-label="Filter by type">
              <option value="">Any Type</option>
              {PROPERTY_TYPES.map((t) => (
                <option key={t} value={t}>{t}</option>
              ))}
            </select>
            <select value={price} onChange={(e) => setPrice(e.target.value)} className={selectClass} aria-label="Filter by price">
              {PRICE_FILTERS.map((p) => (
                <option key={p.value} value={p.value}>{p.label}</option>
              ))}
            </select>
          </div>
        </div>
      </section>

      <section className="mx-auto max-w-7xl px-4 pt-10 sm:px-6 lg:px-8">
        {loading ? (
          <div className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
            {[...Array(6)].map((_, i) => (
              <div key={i} className="h-96 animate-pulse rounded-xl bg-[#e8e2d2]" />
            ))}
          </div>
        ) : filtered.length === 0 ? (
          <div className="rounded-xl border border-dashed border-[#d4af37]/50 bg-white p-16 text-center">
            <Search className="mx-auto h-10 w-10 text-[#b8860b]" />
            <h2 className="mt-4 font-[family-name:var(--font-playfair)] text-xl font-semibold text-[#123528]">
              No properties match your search
            </h2>
            <p className="mt-2 text-sm text-gray-600">
              Try a different area, type or price range — or contact us and we
              will find one for you.
            </p>
          </div>
        ) : (
          <>
            <p className="mb-6 text-sm text-gray-500">
              Showing {filtered.length} {filtered.length === 1 ? 'property' : 'properties'}
            </p>
            <div className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
              {filtered.map((p) => (
                <PropertyCard key={p.id} property={p} />
              ))}
            </div>
          </>
        )}
      </section>
    </div>
  );
}

export default function PropertiesPage() {
  return (
    <Suspense
      fallback={
        <div className="flex min-h-[60vh] items-center justify-center">
          <div className="h-10 w-10 animate-spin rounded-full border-4 border-[#d4af37] border-t-transparent" />
        </div>
      }
    >
      <PropertiesPageInner />
    </Suspense>
  );
}
