import React from 'react';

interface BrandLogoProps {
  theme?: 'dark' | 'light';
  onClick?: () => void;
}

export const BrandLogo: React.FC<BrandLogoProps> = ({ theme = 'dark', onClick }) => {
  return (
    <button
      type="button"
      onClick={onClick}
      className="group flex items-center gap-2.5 text-left focus:outline-none cursor-pointer"
      aria-label="T2T Home"
    >
      <img
        src="/images/t2t-logo.jpg"
        alt="T2T logo"
        className="h-9 w-9 shrink-0 rounded-lg object-cover ring-1 ring-white/10 transition-transform duration-300 group-hover:scale-105"
      />
      <div className="flex flex-col leading-none">
        <span
          className={`text-[1.22rem] font-extrabold tracking-[-0.03em] ${
            theme === 'dark' ? 'text-white' : 'text-[#0b2b18]'
          }`}
        >
          T2T
        </span>
        <span
          className={`mt-1 text-[9px] font-bold tracking-[0.14em] uppercase ${
            theme === 'dark' ? 'text-white/55' : 'text-[#455a4c]'
          }`}
        >
          Trash to Treasure
        </span>
      </div>
    </button>
  );
};
