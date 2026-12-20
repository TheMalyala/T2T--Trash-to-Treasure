import React, { createContext, useContext, useEffect, useState } from 'react';
import { Globe, Moon, Sun } from 'lucide-react';

export type Lang = 'en' | 'te' | 'hi';
export type ThemeMode = 'dark' | 'light';

const DICT: Record<string, [string, string]> = {
  Home: ['హోమ్', 'होम'],
  'Live Network': ['లైవ్ నెట్‌వర్క్', 'लाइव नेटवर्क'],
  'How It Loops': ['ఎలా పనిచేస్తుంది', 'यह कैसे काम करता है'],
  Features: ['ఫీచర్లు', 'सुविधाएँ'],
  Dashboard: ['డాష్‌బోర్డ్', 'डैशबोर्ड'],
  'Admin Console': ['నిర్వాహక ప్యానెల్', 'प्रशासन पैनल'],
  'My Dashboard': ['నా డాష్‌బోర్డ్', 'मेरा डैशबोर्ड'],
  Enter: ['ప్రవేశించండి', 'प्रवेश करें'],
  'Demo Mode': ['డెమో మోడ్', 'डेमो मोड'],
  'Switch Role': ['పాత్ర మార్చండి', 'भूमिका बदलें'],
  'Sign Out': ['సైన్ అవుట్', 'साइन आउट'],
  'Reset Demo Data': ['డెమో డేటా రీసెట్', 'डेमो डेटा रीसेट'],
  Producer: ['ఉత్పత్తిదారు', 'उत्पादक'],
  Consumer: ['కొనుగోలుదారు', 'खरीदार'],
  Collector: ['సేకరణదారు', 'संग्राहक'],
  Admin: ['నిర్వాహకుడు', 'प्रशासक'],
  Exchange: ['మార్పిడి', 'विनिमय'],
  Operations: ['కార్యకలాపాలు', 'संचालन'],
  Oversight: ['పర్యవేక్షణ', 'निगरानी'],
  'Buy / Sell': ['కొనండి / అమ్మండి', 'खरीदें / बेचें'],
  'Explore Heatmap': ['పటం చూడండి', 'मानचित्र देखें'],
  'Reverse Request': ['కొనుగోలు అభ్యర్థన', 'खरीद अनुरोध'],
  'Bargaining & Plans': ['ధరలు & ప్రణాళికలు', 'मोलभाव और योजनाएँ'],
  'Rental & Repair': ['అద్దె & మరమ్మతు', 'किराया और मरम्मत'],
  'QR & AI Scan': ['QR & AI స్కాన్', 'QR और AI स्कैन'],
  'AI Waste Lab & XAI': ['AI వ్యర్థ ల్యాబ్ & XAI', 'AI कचरा लैब और XAI'],
  'Ask T2T AI': ['T2T AI ని అడగండి', 'T2T AI से पूछें'],
  'Live Tracking': ['ప్రత్యక్ష ట్రాకింగ్', 'लाइव ट्रैकिंग'],
  'Scrap Collection': ['స్క్రాప్ సేకరణ', 'कबाड़ संग्रह'],
  'Bio Waste': ['జీవ వ్యర్థాలు', 'जैविक कचरा'],
  'Construction & Bulk': ['నిర్మాణ & బల్క్', 'निर्माण और थोक'],
  'Orders & Pools': ['ఆర్డర్లు & పూల్స్', 'ऑर्डर और पूल'],
  'Quality Assessment': ['నాణ్యత అంచనా', 'गुणवत्ता मूल्यांकन'],
  'Quality & Security': ['నాణ్యత & భద్రత', 'गुणवत्ता और सुरक्षा'],
  'Evidence Ledger': ['ఆధారాల చిట్టా', 'प्रमाण बहीखाता'],
  'Stats & Ratings': ['గణాంకాలు & రేటింగ్', 'आँकड़े और रेटिंग'],
  'Issues & Municipal': ['సమస్యలు & మున్సిపల్', 'समस्याएँ और नगर निगम'],
  'Policy Library': ['విధానాల గ్రంథాలయం', 'नीति पुस्तकालय'],
  'Full Workspace Directory': ['పూర్తి కార్యస్థల జాబితా', 'पूर्ण कार्यस्थल निर्देशिका'],
  'Every tool, one click away': ['ప్రతి సాధనం ఒకే క్లిక్ దూరంలో', 'हर उपकरण एक क्लिक दूर'],
  'Open QR & AI Scan': ['QR & AI స్కాన్ తెరవండి', 'QR और AI स्कैन खोलें'],
  'Light mode': ['లైట్ మోడ్', 'लाइट मोड'],
  'Dark mode': ['డార్క్ మోడ్', 'डार्क मोड'],
};

interface UiPrefs {
  lang: Lang;
  setLang: (lang: Lang) => void;
  theme: ThemeMode;
  toggleTheme: () => void;
  t: (label: string) => string;
}

const UiPrefsContext = createContext<UiPrefs>({
  lang: 'en',
  setLang: () => undefined,
  theme: 'dark',
  toggleTheme: () => undefined,
  t: (s) => s,
});

function readStored<T extends string>(key: string, allowed: readonly T[], fallback: T): T {
  try {
    const val = localStorage.getItem(key) as T | null;
    if (val && allowed.includes(val)) return val;
  } catch {
    // ignore storage errors
  }
  return fallback;
}

export const UiPreferencesProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [lang, setLangState] = useState<Lang>(() => readStored('t2t_lang', ['en', 'te', 'hi'] as const, 'en'));
  const [theme, setTheme] = useState<ThemeMode>(() => readStored('t2t_theme', ['dark', 'light'] as const, 'dark'));

  useEffect(() => {
    const root = document.documentElement;
    if (theme === 'light') {
      root.classList.add('light');
      root.classList.remove('dark');
    } else {
      root.classList.add('dark');
      root.classList.remove('light');
    }
    try {
      localStorage.setItem('t2t_theme', theme);
    } catch {
      // ignore storage errors
    }
  }, [theme]);

  useEffect(() => {
    document.documentElement.lang = lang;
    try {
      localStorage.setItem('t2t_lang', lang);
    } catch {
      // ignore storage errors
    }
  }, [lang]);

  const setLang = (next: Lang) => setLangState(next);
  const toggleTheme = () => setTheme((prev) => (prev === 'dark' ? 'light' : 'dark'));
  const t = (label: string) => {
    if (lang === 'en') return label;
    const row = DICT[label];
    if (!row) return label;
    return lang === 'te' ? row[0] : row[1];
  };

  return (
    <UiPrefsContext.Provider value={{ lang, setLang, theme, toggleTheme, t }}>
      {children}
    </UiPrefsContext.Provider>
  );
};

// eslint-disable-next-line react-refresh/only-export-components
export const useUiPreferences = () => useContext(UiPrefsContext);

export const ThemeToggleButton: React.FC = () => {
  const { theme, toggleTheme, t } = useUiPreferences();
  const isLight = theme === 'light';
  return (
    <button
      type="button"
      onClick={toggleTheme}
      aria-label={isLight ? t('Dark mode') : t('Light mode')}
      title={isLight ? t('Dark mode') : t('Light mode')}
      className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full border border-white/15 bg-white/[0.06] text-white/85 transition hover:border-emerald-400/50 hover:bg-emerald-500/15 hover:text-white cursor-pointer"
    >
      {isLight ? <Moon className="h-4 w-4 text-slate-700" /> : <Sun className="h-4 w-4 text-amber-300" />}
    </button>
  );
};

export const LanguageSelector: React.FC = () => {
  const { lang, setLang } = useUiPreferences();
  return (
    <div
      className="inline-flex h-9 shrink-0 items-center gap-1 rounded-full border border-white/15 bg-white/[0.06] px-2.5 text-xs font-bold text-white/85"
      title="Language"
    >
      <Globe className="h-3.5 w-3.5 shrink-0 text-emerald-400" />
      <select
        aria-label="Language"
        value={lang}
        onChange={(e) => setLang(e.target.value as Lang)}
        className="bg-transparent pr-1 text-[11px] font-extrabold text-inherit outline-none cursor-pointer"
      >
        <option value="en" className="bg-[#0d1417] text-white">EN</option>
        <option value="te" className="bg-[#0d1417] text-white">తెలుగు</option>
        <option value="hi" className="bg-[#0d1417] text-white">हिन्दी</option>
      </select>
    </div>
  );
};
