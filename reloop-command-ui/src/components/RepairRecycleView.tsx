import React, { useEffect, useState } from 'react';
import { AlertTriangle, CheckCircle2, Plus, Wrench } from 'lucide-react';
import { reloopApi } from '../services/api';
import { SectionView } from './SectionView';

interface RepairRecycleViewProps {
  isAuthenticated: boolean;
  currentUserId?: number;
  onRequireAuth: () => void;
}

interface AssetRecord {
  id: number;
  serial: string;
  asset: string;
  mode: 'rental' | 'repair' | 'lease';
  condition: string;
  dueDate: string;
  status: string;
}

/** Repair / Recycle section + Rental / Repair / Lease circular asset tracker. */
export const RepairRecycleView: React.FC<RepairRecycleViewProps> = ({
  isAuthenticated,
  currentUserId,
  onRequireAuth,
}) => {
  const [tab, setTab] = useState<'all' | 'rental' | 'repair' | 'lease'>('all');
  const [assets, setAssets] = useState<AssetRecord[]>([]);
  const [serial, setSerial] = useState('');
  const [name, setName] = useState('');
  const [mode, setMode] = useState<'rental' | 'repair' | 'lease'>('rental');
  const [dueDate, setDueDate] = useState('2026-12-30');

  useEffect(() => {
    reloopApi.getAssets().then(setAssets).catch(() => setAssets([]));
  }, []);

  const addAsset = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!serial.trim() || !name.trim()) return;
    const saved = await reloopApi.createAsset({
      serial: serial.trim().toUpperCase(),
      asset: name.trim(),
      mode,
      condition: mode === 'repair' ? 'Needs Repair' : 'Good',
      dueDate,
    });
    setAssets((prev) => [saved, ...prev]);
    setSerial('');
    setName('');
  };

  const visible = tab === 'all' ? assets : assets.filter((a) => a.mode === tab);

  return (
    <div>
      <SectionView
        section="repair_recycle"
        isAuthenticated={isAuthenticated}
        currentUserId={currentUserId}
        onRequireAuth={onRequireAuth}
      />

      <section className="mx-auto max-w-7xl px-4 pb-10 sm:px-6 lg:px-8">
        <div className="rounded-2xl border border-white/10 bg-[#0d1417]/95 p-6 text-xs">
          <div className="flex flex-wrap items-center justify-between gap-3">
            <div>
              <h2 className="flex items-center gap-2 text-lg font-extrabold text-white">
                <Wrench className="h-5 w-5 text-sky-300" /> Rental, Repair &amp; Lease Asset Register
              </h2>
              <p className="mt-0.5 text-white/55">
                Separate asset-custody register tracking serials, due dates, and overdue returns.
              </p>
            </div>
            <div className="flex gap-1 rounded-full bg-black/40 p-1">
              {(['all', 'rental', 'repair', 'lease'] as const).map((t) => (
                <button
                  key={t}
                  type="button"
                  onClick={() => setTab(t)}
                  className={`rounded-full px-3 py-1 font-extrabold capitalize cursor-pointer ${
                    tab === t ? 'bg-[#1db947] text-white' : 'text-white/65'
                  }`}
                >
                  {t}
                </button>
              ))}
            </div>
          </div>

          <form onSubmit={addAsset} className="mt-4 grid gap-2 sm:grid-cols-5">
            <input value={serial} onChange={(e) => setSerial(e.target.value)} placeholder="Serial (e.g. BIN-104)" className="rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white" />
            <input value={name} onChange={(e) => setName(e.target.value)} placeholder="Asset name" className="rounded-xl border border-white/15 bg-black/40 px-3 py-2 text-white sm:col-span-2" />
            <select value={mode} onChange={(e) => setMode(e.target.value as typeof mode)} className="rounded-xl border border-white/15 bg-[#0b1214] px-3 py-2 text-white">
              <option value="rental">Rental</option>
              <option value="repair">Repair</option>
              <option value="lease">Lease</option>
            </select>
            <div className="flex gap-2">
              <input type="date" value={dueDate} onChange={(e) => setDueDate(e.target.value)} className="min-w-0 flex-1 rounded-xl border border-white/15 bg-black/40 px-2 py-2 text-white" />
              <button type="submit" className="inline-flex items-center justify-center rounded-xl bg-[#1db947] px-3 font-extrabold text-white cursor-pointer" aria-label="Save asset">
                <Plus className="h-4 w-4" />
              </button>
            </div>
          </form>

          <div className="mt-4 grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
            {visible.map((a) => {
              const overdue = a.status === 'overdue';
              return (
                <div
                  key={a.id}
                  className={`rounded-xl border p-4 ${
                    overdue ? 'border-amber-400/40 bg-amber-500/[0.08]' : 'border-white/10 bg-black/30'
                  }`}
                >
                  <div className="flex items-center justify-between gap-2">
                    <span className="font-mono font-extrabold text-[#f7c552]">{a.serial}</span>
                    <span
                      className={`inline-flex items-center gap-1 rounded-full px-2 py-0.5 text-[10px] font-bold uppercase ${
                        overdue ? 'bg-amber-500/20 text-amber-300' : 'bg-emerald-500/15 text-emerald-300'
                      }`}
                    >
                      {overdue ? <AlertTriangle className="h-3 w-3" /> : <CheckCircle2 className="h-3 w-3" />}
                      {a.status}
                    </span>
                  </div>
                  <p className="mt-1 text-sm font-extrabold text-white">{a.asset}</p>
                  <p className="mt-0.5 text-white/55 capitalize">
                    {a.mode} · {a.condition} · Due {a.dueDate}
                  </p>
                </div>
              );
            })}
          </div>
        </div>
      </section>
    </div>
  );
};
