import React from 'react';
import { Leaf, Sprout } from 'lucide-react';

export const BiowasteView: React.FC = () => {
  return (
    <div className="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
      <div>
        <span className="inline-flex items-center gap-1.5 rounded-full bg-lime-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-lime-300 uppercase">
          <Leaf className="h-3.5 w-3.5" />
          Organic Streams
        </span>
        <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
          Biowaste
        </h1>
        <p className="mt-1 max-w-2xl text-sm font-medium text-white/65">
          Compostable and organic waste collection, digestion, and nutrient-loop tracking.
        </p>
      </div>

      <div className="mt-10 flex flex-col items-center justify-center rounded-2xl border border-dashed border-white/15 py-20 text-center">
        <div className="flex h-14 w-14 items-center justify-center rounded-full bg-white/[0.06]">
          <Sprout className="h-7 w-7 text-white/50" />
        </div>
        <p className="mt-4 text-sm font-bold text-white/70">No biowaste streams logged yet.</p>
        <p className="mt-1 max-w-md text-xs font-medium text-white/45">
          Organic waste streams from Producers, Consumers, and Municipal partners will appear here
          once they are created.
        </p>
      </div>
    </div>
  );
};
