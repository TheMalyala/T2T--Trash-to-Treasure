import { useEffect, useRef, useState } from 'react';
import * as L from 'leaflet';
import { Loader2, MapPin, Search, X } from 'lucide-react';

export interface SelectedLocation {
  /** Short display name, e.g. "Andheri West, Mumbai" */
  placeName: string;
  /** Full address returned by Nominatim */
  address: string;
  latitude: number;
  longitude: number;
}

interface NomSearchResult {
  lat: string;
  lon: string;
  display_name: string;
  name?: string;
}

interface LocationPickerProps {
  value: SelectedLocation | null;
  onChange: (loc: SelectedLocation | null) => void;
}

const DEFAULT_CENTER: [number, number] = [20.5937, 78.9629]; // India
const NOMINATIM_SEARCH =
  'https://nominatim.openstreetmap.org/search?format=jsonv2&limit=5&q=';
const NOMINATIM_REVERSE =
  'https://nominatim.openstreetmap.org/reverse?format=jsonv2';

const PIN_SVG = `
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none">
  <path d="M12 22s8-4.5 8-12a8 8 0 1 0-16 0c0 7.5 8 12 8 12z" fill="#1db947" stroke="#ffffff" stroke-width="1.4"/>
  <circle cx="12" cy="10" r="3" fill="#ffffff"/>
</svg>`;

const pickName = (displayName: string): string => {
  const parts = displayName.split(',').map((p) => p.trim()).filter(Boolean);
  return parts.slice(0, 2).join(', ') || displayName;
};

/** Interactive OpenStreetMap location picker with free Nominatim search. */
export const LocationPicker: React.FC<LocationPickerProps> = ({ value, onChange }) => {
  const containerRef = useRef<HTMLDivElement | null>(null);
  const mapRef = useRef<L.Map | null>(null);
  const markerRef = useRef<L.Marker | null>(null);
  const valueRef = useRef(value);
  valueRef.current = value;

  const [query, setQuery] = useState('');
  const [suggestions, setSuggestions] = useState<NomSearchResult[]>([]);
  const [searching, setSearching] = useState(false);
  const [geocoding, setGeocoding] = useState(false);

  const applyPosition = async (lat: number, lng: number) => {
    setGeocoding(true);
    try {
      const res = await fetch(`${NOMINATIM_REVERSE}&lat=${lat}&lon=${lng}`, {
        headers: { Accept: 'application/json' },
      });
      const data = (await res.json()) as {
        display_name?: string;
        name?: string;
        address?: { city?: string; town?: string; suburb?: string };
      };
      const address = data.display_name ?? `${lat.toFixed(5)}, ${lng.toFixed(5)}`;
      const placeName =
        data.name ??
        data.address?.suburb ??
        data.address?.town ??
        data.address?.city ??
        pickName(address);
      onChange({ placeName, address, latitude: lat, longitude: lng });
    } catch {
      onChange({
        placeName: `${lat.toFixed(5)}, ${lng.toFixed(5)}`,
        address: '',
        latitude: lat,
        longitude: lng,
      });
    } finally {
      setGeocoding(false);
    }
  };

  // Initialize the map once.
  useEffect(() => {
    const el = containerRef.current;
    if (!el || mapRef.current) return;

    const initial = valueRef.current;
    const map = L.map(el, {
      center: initial ? [initial.latitude, initial.longitude] : DEFAULT_CENTER,
      zoom: initial ? 14 : 5,
      scrollWheelZoom: true,
    });
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
      maxZoom: 19,
      attribution:
        '&copy; <a href="https://www.openstreetmap.org/copyright">OpenStreetMap</a> contributors',
    }).addTo(map);

    const icon = L.divIcon({
      className: 'reloop-loc-pin',
      html: PIN_SVG,
      iconSize: [28, 34],
      iconAnchor: [14, 34],
    });
    const marker = L.marker(
      initial ? [initial.latitude, initial.longitude] : DEFAULT_CENTER,
      { icon, draggable: true },
    ).addTo(map);

    marker.on('dragend', () => {
      const pos = marker.getLatLng();
      void applyPosition(pos.lat, pos.lng);
    });
    map.on('click', (e: L.LeafletMouseEvent) => {
      marker.setLatLng(e.latlng);
      void applyPosition(e.latlng.lat, e.latlng.lng);
    });

    mapRef.current = map;
    markerRef.current = marker;
    return () => {
      map.remove();
      mapRef.current = null;
      markerRef.current = null;
    };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  // Debounced Nominatim search.
  useEffect(() => {
    const q = query.trim();
    if (!q) {
      setSuggestions([]);
      setSearching(false);
      return;
    }
    setSearching(true);
    const timer = window.setTimeout(async () => {
      try {
        const res = await fetch(`${NOMINATIM_SEARCH}${encodeURIComponent(q)}`, {
          headers: { Accept: 'application/json' },
        });
        const data = (await res.json()) as NomSearchResult[];
        setSuggestions(Array.isArray(data) ? data.slice(0, 5) : []);
      } catch {
        setSuggestions([]);
      } finally {
        setSearching(false);
      }
    }, 350);
    return () => window.clearTimeout(timer);
  }, [query]);

  const handleSelect = (r: NomSearchResult) => {
    const lat = parseFloat(r.lat);
    const lng = parseFloat(r.lon);
    if (Number.isNaN(lat) || Number.isNaN(lng)) return;
    markerRef.current?.setLatLng([lat, lng]);
    mapRef.current?.setView([lat, lng], 15);
    onChange({
      placeName: r.name ?? pickName(r.display_name),
      address: r.display_name,
      latitude: lat,
      longitude: lng,
    });
    setQuery(r.name ?? pickName(r.display_name));
    setSuggestions([]);
  };

  return (
    <div className="overflow-hidden rounded-xl border border-white/15 bg-black/40">
      {/* Search bar */}
      <div className="relative border-b border-white/10">
        <Search className="pointer-events-none absolute top-1/2 left-3.5 h-3.5 w-3.5 -translate-y-1/2 text-white/40" />
        <input
          type="text"
          value={query}
          onChange={(e) => setQuery(e.target.value)}
          placeholder="Search a place or click the map…"
          className="w-full rounded-t-xl border-0 bg-transparent py-2.5 pr-10 pl-10 text-xs font-medium text-white placeholder-white/35 outline-none focus:border-emerald-400/60"
        />
        {searching && (
          <Loader2 className="absolute top-1/2 right-3 h-3.5 w-3.5 -translate-y-1/2 animate-spin text-emerald-400" />
        )}
        {suggestions.length > 0 && (
          <ul className="absolute top-full right-0 left-0 z-[500] max-h-44 overflow-y-auto border-t border-white/10 bg-[#0b1214] shadow-xl">
            {suggestions.map((r, i) => (
              <li key={`${r.lat}-${r.lon}-${i}`}>
                <button
                  type="button"
                  onClick={() => handleSelect(r)}
                  className="flex w-full items-start gap-2 px-3.5 py-2 text-left text-xs text-white/80 transition hover:bg-white/[0.06] hover:text-white cursor-pointer"
                >
                  <MapPin className="mt-0.5 h-3.5 w-3.5 shrink-0 text-emerald-400" />
                  <span className="line-clamp-2">{r.display_name}</span>
                </button>
              </li>
            ))}
          </ul>
        )}
      </div>

      {/* Map */}
      <div ref={containerRef} className="location-picker-dark h-52 w-full" />

      {/* Selected place summary */}
      <div className="flex items-center justify-between gap-3 border-t border-white/10 px-3.5 py-2.5">
        <div className="flex min-w-0 items-center gap-2 text-[11px]">
          {geocoding ? (
            <Loader2 className="h-3.5 w-3.5 shrink-0 animate-spin text-emerald-400" />
          ) : (
            <MapPin className="h-3.5 w-3.5 shrink-0 text-[#1db947]" />
          )}
          <div className="min-w-0">
            <p className="truncate font-bold text-white/90">
              {value ? value.placeName : 'No location selected'}
            </p>
            {value?.address && (
              <p className="truncate text-white/45">{value.address}</p>
            )}
          </div>
        </div>
        {value && (
          <button
            type="button"
            onClick={() => onChange(null)}
            className="shrink-0 rounded-full bg-white/10 p-1 text-white/60 transition hover:bg-white/20 hover:text-white cursor-pointer"
            title="Clear location"
          >
            <X className="h-3.5 w-3.5" />
          </button>
        )}
      </div>
    </div>
  );
};
