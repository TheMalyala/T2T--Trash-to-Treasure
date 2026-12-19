import React, { useState } from 'react';
import { Recycle, Wrench } from 'lucide-react';
import { WASTE_CATEGORIES, WASTE_CATEGORY_META } from '../data/reloopData';
import type { MaterialCategory } from '../types';

export const RepairRecycleView: React.FC = () => {
  const [selectedCategory, setSelectedCategory] = useState<MaterialCategory | null>(null);

  return (
    <div className="mx-auto max-w-7xl px-4 py-8 sm:px-6 lg:px-8">
      <div>
        <span className="inline-flex items-center gap-1.5 rounded-full bg-sky-500/15 px-3 py-1 text-xs font-extrabold tracking-wide text-sky-300 uppercase">
          <Wrench className="h-3.5 w-3.5" />
          Repair & Recycle
        </span>
        <h1 className="mt-2.5 text-3xl font-extrabold tracking-[-0.03em] text-white sm:text-4xl">
          Repair / Recycle
        </h1>
        <p className="mt-1 max-w-2xl text-sm font-medium text-white/65">
          Extend product life with verified repair partners or hand over broken items for
          responsible recycling.
        </p>
      </div>

      {/* Material Category Chips */}
      <div className="mt-7 flex flex-wrap gap-2">
        {WASTE_CATEGORIES.map((mat) => {
          const meta = WASTE_CATEGORY_META[mat];
          const active = selectedCategory === mat;
          return (
            <button
              key={mat}
              type="button"
              onClick={() => setSelectedCategory(active ? null : mat)}
              className={`inline-flex items-center gap-1.5 rounded-full px-3.5 py-1.5 text-xs font-bold transition cursor-pointer ${
                active
                  ? 'bg-white text-[#07110b]'
                  : 'border border-white/12 bg-white/[0.04] text-white/75 hover:bg-white/10'
              }`}
            >
              <span
                className="h-2 w-2 rounded-full"
                style={{ backgroundColor: meta.color }}
              />
              {meta.label}
            </button>
          );
        })}
      </div>

      <div className="mt-8 flex flex-col items-center justify-center rounded-2xl border border-dashed border-white/15 py-20 text-center">
        <div className="flex h-14 w-14 items-center justify-center rounded-full bg-white/[0.06]">
          <Recycle className="h-7 w-7 text-white/50" />
        </div>
        <p className="mt-4 text-sm font-bold text-white/70">
          {selectedCategory
            ? `No ${WASTE_CATEGORY_META[selectedCategory].label.toLowerCase()} repair or recycle requests yet.`
            : 'No repair or recycle requests yet.'}
        </p>
        <p className="mt-1 max-w-md text-xs font-medium text-white/45">
          Requests from Producers, Consumers, and Collectors will appear here once they are created.
        </p>
      </div>
    </div>
  );
};
