import React, { useEffect, useMemo, useState } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import {
  AlertTriangle,
  ArrowRight,
  Building2,
  Factory,
  Home,
  Package,
  Recycle,
  Route,
  Sparkles,
  Truck,
  X,
} from 'lucide-react';
import {
  NETWORK_NODES,
  NETWORK_ROUTES,
  WASTE_CATEGORY_META,
} from '../data/reloopData';
import { useUiPreferences } from '../i18n';
import type { AppTab, MaterialCategory, NetworkNode, NetworkRoute, NodeRole } from '../types';

const ROTATING_WASTE_WORDS: { text: string; color: string; gradient: string }[] = [
  { text: 'waste', color: '#f7c552', gradient: 'linear-gradient(90deg, #f7c552 0%, #ff8c3a 52%, #ff8c3a 100%)' },
  { text: 'paper waste', color: '#fde68a', gradient: 'linear-gradient(90deg, #fde68a 0%, #f7c552 50%, #fb923c 100%)' },
  { text: 'e-waste', color: '#ff8a65', gradient: 'linear-gradient(90deg, #ff8a65 0%, #ff4d2e 52%, #ff8c3a 100%)' },
  { text: 'plastic waste', color: '#ffb347', gradient: 'linear-gradient(90deg, #ffb347 0%, #ff6a1a 52%, #f59e0b 100%)' },
  { text: 'carton waste', color: '#facc15', gradient: 'linear-gradient(90deg, #facc15 0%, #f59e0b 52%, #ff6a1a 100%)' },
  { text: 'metal scrap', color: '#6ee7b7', gradient: 'linear-gradient(90deg, #6ee7b7 0%, #1db947 52%, #34d399 100%)' },
  { text: 'glass waste', color: '#7dd3fc', gradient: 'linear-gradient(90deg, #7dd3fc 0%, #38bdf8 52%, #22d3ee 100%)' },
];

const ROLE_META: Record<
  NodeRole,
  { label: string; color: string; bg: string; ring: string; desc: string }
> = {
  producer: {
    label: 'Producer',
    color: '#f7c552',
    bg: 'rgba(247, 197, 82, 0.16)',
    ring: 'rgba(247, 197, 82, 0.55)',
    desc: 'Material supply',
  },
  collector: {
    label: 'Collector',
    color: '#ff6a1a',
    bg: 'rgba(255, 106, 26, 0.18)',
    ring: 'rgba(255, 106, 26, 0.55)',
    desc: 'Transit & sort',
  },
  consumer: {
    label: 'Consumer',
    color: '#ff8c3a',
    bg: 'rgba(242, 53, 44, 0.18)',
    ring: 'rgba(242, 53, 44, 0.58)',
    desc: 'Recycling demand',
  },
};

const MATERIAL_FILTERS: { key: 'all' | MaterialCategory; label: string }[] = [
  { key: 'all', label: 'All Flows' },
  { key: 'carton waste', label: 'Carton' },
  { key: 'paper waste', label: 'Paper' },
  { key: 'e-waste', label: 'E-Waste' },
  { key: 'plastic waste', label: 'Plastic' },
  { key: 'metal scrap', label: 'Metal' },
  { key: 'glass waste', label: 'Glass' },
];

function NodeGlyph({ icon, color }: { icon: NetworkNode['icon']; color: string }) {
  const props = { size: 17, strokeWidth: 2.35, color };
  switch (icon) {
    case 'package':
      return <Package {...props} />;
    case 'building':
      return <Building2 {...props} />;
    case 'home':
      return <Home {...props} />;
    case 'truck':
      return <Truck {...props} />;
    case 'route':
      return <Route {...props} />;
    case 'recycle':
      return <Recycle {...props} />;
    case 'factory':
      return <Factory {...props} />;
    case 'alert':
    default:
      return <AlertTriangle {...props} />;
  }
}

interface LandingNetworkProps {
  onEnterApp: (initialTab?: AppTab) => void;
  focusNodeId?: string | null;
  nodes?: NetworkNode[];
  routes?: NetworkRoute[];
}

export const LandingNetwork: React.FC<LandingNetworkProps> = ({
  onEnterApp,
  focusNodeId,
  nodes,
  routes,
}) => {
  const { t } = useUiPreferences();
  const activeNodes = nodes && nodes.length > 0 ? nodes : NETWORK_NODES;
  const activeRoutes = routes && routes.length > 0 ? routes : NETWORK_ROUTES;
  const [wordIndex, setWordIndex] = useState(0);
  const [hoveredNodeId, setHoveredNodeId] = useState<string | null>(null);
  const [selectedNodeId, setSelectedNodeId] = useState<string | null>(focusNodeId ?? null);
  const [activeMaterial, setActiveMaterial] = useState<'all' | MaterialCategory>('all');
  const [routeCycle, setRouteCycle] = useState(0);

  useEffect(() => {
    if (focusNodeId) {
      setSelectedNodeId(focusNodeId);
    }
  }, [focusNodeId]);

  useEffect(() => {
    const id = window.setInterval(() => {
      setWordIndex((prev) => (prev + 1) % ROTATING_WASTE_WORDS.length);
    }, 2400);
    return () => window.clearInterval(id);
  }, []);

  const selectedNode = useMemo(
    () => activeNodes.find((n) => n.id === selectedNodeId) ?? null,
    [activeNodes, selectedNodeId]
  );

  const hoveredNode = useMemo(
    () => activeNodes.find((n) => n.id === hoveredNodeId) ?? null,
    [activeNodes, hoveredNodeId]
  );

  /** Compute matched route & node sets when a user clicks a node or filters by material */
  const { highlightedRouteIds, highlightedNodeIds } = useMemo(() => {
    const rIds = new Set<string>();
    const nIds = new Set<string>();

    if (selectedNodeId) {
      nIds.add(selectedNodeId);
      // Direct 1st hop
      activeRoutes.forEach((r) => {
        if (r.from === selectedNodeId || r.to === selectedNodeId) {
          rIds.add(r.id);
          nIds.add(r.from);
          nIds.add(r.to);
        }
      });
      // 2nd hop so Producer -> Collector -> Consumer lights up as a complete chain
      const firstHopNodes = Array.from(nIds);
      const nodeObj = activeNodes.find((n) => n.id === selectedNodeId);
      activeRoutes.forEach((r) => {
        if (firstHopNodes.includes(r.from) || firstHopNodes.includes(r.to)) {
          if (nodeObj?.role === 'producer' && r.from !== selectedNodeId && firstHopNodes.includes(r.from)) {
            const target = activeNodes.find((n) => n.id === r.to);
            if (target?.role === 'consumer' || target?.role === 'collector') {
              rIds.add(r.id);
              nIds.add(r.to);
            }
          }
          if (nodeObj?.role === 'consumer' && r.to !== selectedNodeId && firstHopNodes.includes(r.to)) {
            const src = activeNodes.find((n) => n.id === r.from);
            if (src?.role === 'producer' || src?.role === 'collector') {
              rIds.add(r.id);
              nIds.add(r.from);
            }
          }
        }
      });
    } else if (activeMaterial !== 'all') {
      activeRoutes.forEach((r) => {
        const src = activeNodes.find((n) => n.id === r.from);
        const dst = activeNodes.find((n) => n.id === r.to);
        const matchesMaterial =
          r.material === activeMaterial ||
          (src?.materials.includes(activeMaterial) && dst?.materials.includes(activeMaterial));
        if (matchesMaterial) {
          rIds.add(r.id);
          nIds.add(r.from);
          nIds.add(r.to);
        }
      });
      activeNodes.forEach((n) => {
        if (n.materials.includes(activeMaterial)) {
          nIds.add(n.id);
        }
      });
    } else {
      activeRoutes.forEach((r) => rIds.add(r.id));
      activeNodes.forEach((n) => nIds.add(n.id));
    }

    return { highlightedRouteIds: rIds, highlightedNodeIds: nIds };
  }, [activeNodes, activeRoutes, selectedNodeId, activeMaterial]);

  const hasSelection = Boolean(selectedNodeId) || activeMaterial !== 'all';

  const handleMaterialSelect = (mat: 'all' | MaterialCategory) => {
    setActiveMaterial(mat);
    setSelectedNodeId(null);
    setRouteCycle((c) => c + 1);
  };

  const handleNodeClick = (node: NetworkNode, e: React.MouseEvent) => {
    e.stopPropagation();
    setSelectedNodeId((prev) => (prev === node.id ? null : node.id));
    setRouteCycle((c) => c + 1);
  };

  const currentWord = ROTATING_WASTE_WORDS[wordIndex];

  return (
    <section
      id="network-hero"
      className="relative min-h-[100svh] w-full overflow-hidden bg-[#070b0d]"
      onClick={() => setSelectedNodeId(null)}
    >
      {/* Unified SVG Canvas: background satellite terrain + animated glowing network locked in exact 16:9 alignment */}
      <div className="absolute inset-0">
        <svg
          viewBox="0 0 1600 900"
          preserveAspectRatio="xMidYMid slice"
          className="h-full w-full select-none"
          role="img"
          aria-label="Interactive aerial circular economy network connecting Producers, Collectors, and Consumers"
        >
          <defs>
            {/* Subtle cinematic atmospheric grading on aerial terrain */}
            <filter id="terrain-grade">
              <feColorMatrix
                type="saturate"
                values="0.82"
              />
              <feComponentTransfer>
                <feFuncR type="linear" slope="0.86" />
                <feFuncG type="linear" slope="0.88" />
                <feFuncB type="linear" slope="0.9" />
              </feComponentTransfer>
            </filter>

            {/* Intense laser glow for orange-red routes */}
            <filter id="route-glow-wide" x="-30%" y="-30%" width="160%" height="160%">
              <feGaussianBlur stdDeviation="11" result="blur1" />
              <feMerge>
                <feMergeNode in="blur1" />
                <feMergeNode in="blur1" />
                <feMergeNode in="SourceGraphic" />
              </feMerge>
            </filter>

            <filter id="route-glow-tight" x="-20%" y="-20%" width="140%" height="140%">
              <feGaussianBlur stdDeviation="3.8" result="blur" />
              <feMerge>
                <feMergeNode in="blur" />
                <feMergeNode in="SourceGraphic" />
              </feMerge>
            </filter>

            {/* Soft marker bloom */}
            <filter id="node-bloom" x="-80%" y="-80%" width="260%" height="260%">
              <feGaussianBlur stdDeviation="7" result="b" />
              <feMerge>
                <feMergeNode in="b" />
                <feMergeNode in="SourceGraphic" />
              </feMerge>
            </filter>

            <linearGradient id="beam-primary" x1="0%" y1="0%" x2="100%" y2="100%">
              <stop offset="0%" stopColor="#f7c552" />
              <stop offset="38%" stopColor="#ff6a1a" />
              <stop offset="78%" stopColor="#ff3b22" />
              <stop offset="100%" stopColor="#ff8c3a" />
            </linearGradient>

            <linearGradient id="beam-emerald" x1="0%" y1="0%" x2="100%" y2="0%">
              <stop offset="0%" stopColor="#ff6a1a" />
              <stop offset="55%" stopColor="#f59e0b" />
              <stop offset="100%" stopColor="#22c55e" />
            </linearGradient>

            <radialGradient id="radar-spotlight" cx="50%" cy="50%" r="50%">
              <stop offset="0%" stopColor="#ff3b24" stopOpacity="0.46" />
              <stop offset="45%" stopColor="#3a120d" stopOpacity="0.34" />
              <stop offset="78%" stopColor="#090c0e" stopOpacity="0.22" />
              <stop offset="100%" stopColor="#090c0e" stopOpacity="0" />
            </radialGradient>

            <radialGradient id="amber-aura" cx="50%" cy="50%" r="50%">
              <stop offset="0%" stopColor="#f7c552" stopOpacity="0.72" />
              <stop offset="50%" stopColor="#f7c552" stopOpacity="0.22" />
              <stop offset="100%" stopColor="#f7c552" stopOpacity="0" />
            </radialGradient>

            <radialGradient id="orange-aura" cx="50%" cy="50%" r="50%">
              <stop offset="0%" stopColor="#ff6a1a" stopOpacity="0.72" />
              <stop offset="50%" stopColor="#ff6a1a" stopOpacity="0.22" />
              <stop offset="100%" stopColor="#ff6a1a" stopOpacity="0" />
            </radialGradient>

            <radialGradient id="red-aura" cx="50%" cy="50%" r="50%">
              <stop offset="0%" stopColor="#ff8c3a" stopOpacity="0.82" />
              <stop offset="50%" stopColor="#ff8c3a" stopOpacity="0.25" />
              <stop offset="100%" stopColor="#ff8c3a" stopOpacity="0" />
            </radialGradient>

            <radialGradient id="green-aura" cx="50%" cy="50%" r="50%">
              <stop offset="0%" stopColor="#1db947" stopOpacity="0.78" />
              <stop offset="50%" stopColor="#1db947" stopOpacity="0.24" />
              <stop offset="100%" stopColor="#1db947" stopOpacity="0" />
            </radialGradient>

            {/* Cinematic dark vignette gradient */}
            <radialGradient id="vignette" cx="50%" cy="52%" r="68%">
              <stop offset="40%" stopColor="#06090b" stopOpacity="0.06" />
              <stop offset="78%" stopColor="#06090b" stopOpacity="0.48" />
              <stop offset="100%" stopColor="#05080a" stopOpacity="0.84" />
            </radialGradient>

            <linearGradient id="top-scrim" x1="0%" y1="0%" x2="0%" y2="100%">
              <stop offset="0%" stopColor="#05080a" stopOpacity="0.88" />
              <stop offset="28%" stopColor="#05080a" stopOpacity="0.42" />
              <stop offset="56%" stopColor="#05080a" stopOpacity="0.05" />
              <stop offset="100%" stopColor="#05080a" stopOpacity="0.72" />
            </linearGradient>
          </defs>

          {/* 1. Aerial Satellite Landscape */}
          <image
            href="/images/reloop-terrain.png"
            width="1600"
            height="900"
            preserveAspectRatio="xMidYMid slice"
            filter="url(#terrain-grade)"
          />

          {/* 2. Dark cinematic atmospheric overlays */}
          <rect width="1600" height="900" fill="url(#vignette)" />
          <rect width="1600" height="900" fill="url(#top-scrim)" />

          {/* 3. Neutral backdrop (nodes appear as live network data arrives) */}
          {activeNodes.length === 0 && (
            <g opacity="0.35">
              <circle cx="800" cy="450" r="240" fill="none" stroke="#ffffff" strokeWidth="1" strokeDasharray="4 14" />
              <circle cx="800" cy="450" r="150" fill="none" stroke="#ffffff" strokeWidth="1" strokeDasharray="4 14" opacity="0.7" />
            </g>
          )}

          {/* 4. Glowing Connecting Routes */}
          <g key={`routes-${routeCycle}`}>
            {activeRoutes.map((route, idx) => {
              const isHighlighted = highlightedRouteIds.has(route.id);
              const targetNode = activeNodes.find((n) => n.id === route.to);
              const strokeGrad =
                targetNode?.accent === 'green' ? 'url(#beam-emerald)' : 'url(#beam-primary)';
              const baseOpacity = isHighlighted
                ? route.isPrimary
                  ? 1
                  : 0.88
                : hasSelection
                  ? 0.14
                  : 0.72;
              const particleDur = route.isPrimary ? 2.9 : 3.7 + (idx % 3) * 0.5;

              return (
                <g
                  key={route.id}
                  style={{
                    opacity: baseOpacity,
                    transition: 'opacity 450ms ease',
                  }}
                >
                  {/* Wide ambient orange-red outer glow */}
                  <motion.path
                    d={route.path}
                    fill="none"
                    stroke={targetNode?.accent === 'green' ? '#22c55e' : '#ff471a'}
                    strokeWidth={route.isPrimary ? 20 : 12}
                    strokeLinecap="round"
                    opacity={route.isPrimary ? 0.34 : 0.22}
                    filter="url(#route-glow-wide)"
                    initial={{ pathLength: 0 }}
                    animate={{ pathLength: 1 }}
                    transition={{
                      duration: route.isPrimary ? 1.35 : 1.15,
                      delay: route.isPrimary ? 0.1 : 0.28 + idx * 0.06,
                      ease: [0.22, 1, 0.36, 1],
                    }}
                  />

                  {/* Main laser corridor line */}
                  <motion.path
                    d={route.path}
                    fill="none"
                    stroke={strokeGrad}
                    strokeWidth={route.isPrimary ? 6.5 : 3.8}
                    strokeLinecap="round"
                    filter="url(#route-glow-tight)"
                    initial={{ pathLength: 0 }}
                    animate={{ pathLength: 1 }}
                    transition={{
                      duration: route.isPrimary ? 1.2 : 1.05,
                      delay: route.isPrimary ? 0.08 : 0.24 + idx * 0.05,
                      ease: [0.22, 1, 0.36, 1],
                    }}
                  />

                  {/* Bright inner hot-core filament */}
                  <motion.path
                    d={route.path}
                    fill="none"
                    stroke="#fff3c4"
                    strokeWidth={route.isPrimary ? 1.85 : 1.1}
                    strokeLinecap="round"
                    opacity={route.isPrimary ? 0.85 : 0.55}
                    initial={{ pathLength: 0 }}
                    animate={{ pathLength: 1 }}
                    transition={{
                      duration: route.isPrimary ? 1.3 : 1.1,
                      delay: route.isPrimary ? 0.18 : 0.3 + idx * 0.05,
                      ease: [0.22, 1, 0.36, 1],
                    }}
                  />

                  {/* Subtle animated moving shimmer pulse along highlighted corridors */}
                  {isHighlighted && (
                    <path
                      d={route.path}
                      fill="none"
                      stroke="#ffffff"
                      strokeWidth={route.isPrimary ? 2.8 : 1.7}
                      strokeLinecap="round"
                      strokeDasharray="34 260"
                      className="route-shimmer"
                      opacity={0.78}
                    />
                  )}

                  {/* Trailing dotted corridor extension past main red beacon (exact reference detail) */}
                  {route.trailPath && (
                    <path
                      d={route.trailPath}
                      fill="none"
                      stroke="#fff1b5"
                      strokeWidth="2.8"
                      strokeLinecap="round"
                      strokeDasharray="1 13"
                      opacity={isHighlighted ? 0.88 : 0.25}
                      className="route-dash-flow"
                    />
                  )}

                  {/* Traveling glowing material particles */}
                  {isHighlighted && (
                    <>
                      <circle r={route.isPrimary ? 4.4 : 3.2} fill="#fff7cc" filter="url(#node-bloom)">
                        <animateMotion
                          dur={`${particleDur}s`}
                          repeatCount="indefinite"
                          path={route.path}
                          begin={`${idx * 0.28}s`}
                        />
                      </circle>
                      {route.isPrimary && (
                        <circle r="3.4" fill="#ff9f43" filter="url(#node-bloom)">
                          <animateMotion
                            dur={`${particleDur}s`}
                            repeatCount="indefinite"
                            path={route.path}
                            begin={`${idx * 0.28 + particleDur / 2}s`}
                          />
                        </circle>
                      )}
                    </>
                  )}

                  {/* Reference-style micro waypoints (glowing lime dot & crisp white ring) */}
                  {route.waypoints?.map((wp, wi) => (
                    <g key={wi} opacity={isHighlighted ? 1 : 0.25}>
                      {wp.kind === 'lime' ? (
                        <>
                          <circle cx={wp.x} cy={wp.y} r="13" fill="#c9ff3c" opacity="0.24" className="node-halo" />
                          <circle cx={wp.x} cy={wp.y} r="6.5" fill="#d9ff52" filter="url(#node-bloom)" />
                          <circle cx={wp.x} cy={wp.y} r="3.2" fill="#ffffff" opacity="0.9" />
                        </>
                      ) : (
                        <>
                          <circle
                            cx={wp.x}
                            cy={wp.y}
                            r="12"
                            fill="rgba(12,18,20,0.45)"
                            stroke="#ffffff"
                            strokeWidth="2.1"
                            opacity="0.92"
                          />
                          <circle cx={wp.x} cy={wp.y} r="3.6" fill="#ffffff" />
                        </>
                      )}
                    </g>
                  ))}
                </g>
              );
            })}
          </g>

          {/* 5. Interactive Glowing Role Nodes */}
          {activeNodes.map((node) => {
            const isHighlighted = highlightedNodeIds.has(node.id);
            const isSelected = selectedNodeId === node.id;
            const isHovered = hoveredNodeId === node.id;
            const accent = node.accent ?? (node.role === 'producer' ? 'amber' : node.role === 'collector' ? 'orange' : 'red');

            const fillColor =
              accent === 'amber'
                ? '#f7c552'
                : accent === 'orange'
                  ? '#ff6a1a'
                  : accent === 'green'
                    ? '#1db947'
                    : '#ff8c3a';

            const auraUrl =
              accent === 'amber'
                ? 'url(#amber-aura)'
                : accent === 'orange'
                  ? 'url(#orange-aura)'
                  : accent === 'green'
                    ? 'url(#green-aura)'
                    : 'url(#red-aura)';

            const iconColor = accent === 'amber' ? '#1c1608' : '#ffffff';
            const radius = node.isPrimary ? 23 : 19;
            const showRadar = accent === 'red' || isSelected || isHovered || node.isPrimary;

            return (
              <g
                key={node.id}
                transform={`translate(${node.x}, ${node.y})`}
                className="cursor-pointer outline-none"
                style={{
                  opacity: isHighlighted ? 1 : hasSelection ? 0.28 : 0.94,
                  transition: 'opacity 380ms ease',
                }}
                onMouseEnter={() => setHoveredNodeId(node.id)}
                onMouseLeave={() => setHoveredNodeId((prev) => (prev === node.id ? null : prev))}
                onClick={(e) => handleNodeClick(node, e)}
                role="button"
                tabIndex={0}
                aria-label={`${ROLE_META[node.role].label}: ${node.name}`}
              >
                {/* Hit area for easy touch/hover */}
                <circle r={38} fill="transparent" />

                {/* Expanding concentric radar rings */}
                {showRadar && (
                  <>
                    <circle
                      r={radius + 14}
                      fill="none"
                      stroke={fillColor}
                      strokeWidth={accent === 'red' || isSelected ? 2 : 1.4}
                      className="radar-ring"
                    />
                    <circle
                      r={radius + 14}
                      fill="none"
                      stroke={fillColor}
                      strokeWidth={accent === 'red' || isSelected ? 1.8 : 1.2}
                      className="radar-ring radar-ring-delay-1"
                    />
                    {(accent === 'red' || isSelected) && (
                      <circle
                        r={radius + 14}
                        fill="none"
                        stroke={fillColor}
                        strokeWidth={1.5}
                        className="radar-ring radar-ring-delay-2"
                      />
                    )}
                  </>
                )}

                {/* Soft glowing outer halo */}
                <circle r={radius + 22} fill={auraUrl} className="node-halo" />

                {/* White active selection border */}
                {(isSelected || isHovered) && (
                  <circle
                    r={radius + 6}
                    fill="none"
                    stroke="#ffffff"
                    strokeWidth="2.2"
                    opacity="0.92"
                  />
                )}

                {/* Solid glowing circular node core */}
                <circle
                  r={isHovered || isSelected ? radius + 2.5 : radius}
                  fill={fillColor}
                  stroke={accent === 'amber' ? '#fff3c4' : 'rgba(255,255,255,0.65)'}
                  strokeWidth={node.isPrimary ? 2.2 : 1.6}
                  filter="url(#node-bloom)"
                  style={{ transition: 'r 220ms ease' }}
                />

                {/* Minimal role icon centered inside marker */}
                <foreignObject x={-10} y={-10} width={20} height={20} className="pointer-events-none">
                  <div className="flex h-full w-full items-center justify-center">
                    <NodeGlyph icon={node.icon} color={iconColor} />
                  </div>
                </foreignObject>

                {/* Crisp micro-label under primary nodes or when hovered/selected */}
                {(node.isPrimary || isHovered || isSelected) && (() => {
                  const badgeText = `${ROLE_META[node.role].label.toUpperCase()} · ${node.capacityLabel}`;
                  const pillW = Math.max(136, Math.round(badgeText.length * 6.5) + 26);
                  return (
                    <g transform={`translate(0, ${radius + 21})`} className="pointer-events-none">
                      <rect
                        x={-pillW / 2}
                        y={-11}
                        width={pillW}
                        height={22}
                        rx={11}
                        fill="rgba(7,12,14,0.82)"
                        stroke={fillColor}
                        strokeWidth="1"
                        strokeOpacity="0.65"
                      />
                      <text
                        textAnchor="middle"
                        y={4}
                        fill="#ffffff"
                        fontSize="11"
                        fontWeight="700"
                        fontFamily="Plus Jakarta Sans, sans-serif"
                        letterSpacing="0.01em"
                      >
                        {badgeText}
                      </text>
                    </g>
                  );
                })()}
              </g>
            );
          })}
        </svg>
      </div>

      {/* Hero Typography Layer — cleanly positioned over the upper misty ridge so the glowing network shines */}
      <div className="pointer-events-none relative z-20 mx-auto flex max-w-7xl flex-col items-center px-4 pt-20 text-center sm:px-6 sm:pt-20 lg:pt-22">
        <div className="mb-2.5 inline-flex items-center gap-2 rounded-full border border-white/15 bg-black/40 px-3.5 py-1.5 text-[11px] font-bold tracking-[0.12em] text-emerald-300 uppercase backdrop-blur-md">
          <span className="h-2 w-2 rounded-full bg-[#1db947] shadow-[0_0_10px_#1db947]" />
          <span>{t('Live Circular Economy Network')}</span>
        </div>

        <h1 className="max-w-5xl text-[clamp(2.2rem,5.2vw,4.35rem)] leading-[1.1] font-extrabold tracking-[-0.035em] text-white">
          <span style={{ textShadow: '0 8px 26px rgba(0,0,0,0.75)' }}>{t('No')} </span>
          <span className="inline-flex justify-center align-baseline">
            <AnimatePresence mode="wait">
              <motion.span
                key={currentWord.text}
                initial={{ opacity: 0, y: 12 }}
                animate={{ opacity: 1, y: 0 }}
                exit={{ opacity: 0, y: -10 }}
                transition={{ duration: 0.24, ease: [0.22, 1, 0.36, 1] }}
                className="inline-block whitespace-nowrap pb-1"
              >
                <span
                  style={{
                    color: currentWord.color,
                    backgroundImage: currentWord.gradient,
                    backgroundClip: 'text',
                    WebkitBackgroundClip: 'text',
                    WebkitTextFillColor: 'transparent',
                    display: 'inline-block',
                  }}
                >
                  {t(currentWord.text)}
                </span>
              </motion.span>
            </AnimatePresence>
          </span>
          <span style={{ textShadow: '0 8px 26px rgba(0,0,0,0.75)' }}> {t('left behind')}</span>
        </h1>

        <p className="mt-3 max-w-2xl text-base font-bold tracking-[-0.01em] text-white/90 drop-shadow-[0_4px_18px_rgba(0,0,0,0.85)] sm:text-lg md:text-[1.22rem]">
          {t('The Reason We Exist? We Love the Planet.')} <span aria-hidden="true">❤️</span>
        </p>

        {/* Minimal inline legend (NO side dashboard cards!) */}
        <div className="pointer-events-auto mt-4 flex flex-wrap items-center justify-center gap-2 sm:gap-3">
          {(['producer', 'collector', 'consumer'] as NodeRole[]).map((role) => (
            <button
              key={role}
              type="button"
              onClick={(e) => {
                e.stopPropagation();
                const firstNode = activeNodes.find((n) => n.role === role && n.isPrimary);
                if (firstNode) setSelectedNodeId(firstNode.id);
              }}
              className="flex items-center gap-2 rounded-full border border-white/15 bg-[#090e10]/65 px-3.5 py-1.5 text-xs font-bold text-white/90 backdrop-blur-md transition hover:border-white/35 hover:bg-[#090e10]/85 cursor-pointer"
            >
              <span
                className="h-2.5 w-2.5 rounded-full"
                style={{
                  backgroundColor: ROLE_META[role].color,
                  boxShadow: `0 0 10px ${ROLE_META[role].color}`,
                }}
              />
              <span>{t(ROLE_META[role].label)}</span>
              <span className="hidden text-white/50 sm:inline">· {t(ROLE_META[role].desc)}</span>
            </button>
          ))}
        </div>
      </div>

      {/* Hover Tooltip Overlay (elegant compact floating label when hovering a node) */}
      <AnimatePresence>
        {hoveredNode && hoveredNode.id !== selectedNodeId && (
          <motion.div
            key={hoveredNode.id}
            initial={{ opacity: 0, y: 8, scale: 0.96 }}
            animate={{ opacity: 1, y: 0, scale: 1 }}
            exit={{ opacity: 0, y: 4, scale: 0.96 }}
            transition={{ duration: 0.16 }}
            className="pointer-events-none fixed bottom-24 left-1/2 z-30 w-[min(92vw,340px)] -translate-x-1/2 rounded-2xl border border-white/15 bg-[#080d10]/88 p-3.5 text-left shadow-2xl backdrop-blur-xl sm:bottom-24"
          >
            <div className="flex items-center justify-between gap-2">
              <span
                className="inline-flex items-center gap-1.5 rounded-full px-2.5 py-0.5 text-[10px] font-extrabold tracking-wider uppercase"
                style={{
                  color: ROLE_META[hoveredNode.role].color,
                  backgroundColor: ROLE_META[hoveredNode.role].bg,
                }}
              >
                <span
                  className="h-1.5 w-1.5 rounded-full"
                  style={{ backgroundColor: ROLE_META[hoveredNode.role].color }}
                />
                {ROLE_META[hoveredNode.role].label}
              </span>
              <span className="text-[11px] font-semibold text-white/55">{hoveredNode.status}</span>
            </div>
            <p className="mt-1.5 text-sm font-extrabold text-white">{hoveredNode.name}</p>
            <p className="text-xs text-white/65">{hoveredNode.zone}</p>
            <div className="mt-2 flex flex-wrap gap-1.5">
              {hoveredNode.materials.map((m) => (
                <span
                  key={m}
                  className="rounded-md border border-white/10 bg-white/[0.06] px-2 py-0.5 text-[10px] font-semibold text-white/85 capitalize"
                >
                  {m}
                </span>
              ))}
            </div>
          </motion.div>
        )}
      </AnimatePresence>

      {/* Contextual Node Details Popover (appears only when user clicks a node!) */}
      <AnimatePresence>
        {selectedNode && (
          <motion.aside
            key={selectedNode.id}
            initial={{ opacity: 0, x: 32, scale: 0.97 }}
            animate={{ opacity: 1, x: 0, scale: 1 }}
            exit={{ opacity: 0, x: 24, scale: 0.97 }}
            transition={{ duration: 0.25, ease: [0.22, 1, 0.36, 1] }}
            onClick={(e) => e.stopPropagation()}
            className="fixed right-4 bottom-24 z-40 w-[min(92vw,370px)] rounded-2xl border border-white/15 bg-[#080d10]/88 p-5 text-white shadow-[0_24px_70px_rgba(0,0,0,0.72)] backdrop-blur-2xl sm:right-6"
          >
            <div className="flex items-start justify-between gap-3">
              <div>
                <div className="flex items-center gap-2">
                  <span
                    className="inline-flex items-center gap-1.5 rounded-full px-2.5 py-0.5 text-[11px] font-extrabold tracking-wide uppercase"
                    style={{
                      color: ROLE_META[selectedNode.role].color,
                      backgroundColor: ROLE_META[selectedNode.role].bg,
                      border: `1px solid ${ROLE_META[selectedNode.role].ring}`,
                    }}
                  >
                    <Sparkles className="h-3 w-3" />
                    {ROLE_META[selectedNode.role].label}
                  </span>
                  <span className="text-[11px] font-bold text-emerald-300">{selectedNode.status}</span>
                </div>
                <h3 className="mt-2 text-lg leading-tight font-extrabold text-white">
                  {selectedNode.name}
                </h3>
                <p className="text-xs font-medium text-white/60">{selectedNode.zone}</p>
              </div>

              <button
                type="button"
                onClick={() => setSelectedNodeId(null)}
                className="flex h-8 w-8 shrink-0 items-center justify-center rounded-full border border-white/10 bg-white/5 text-white/70 transition hover:bg-white/15 hover:text-white cursor-pointer"
                aria-label="Close node details"
              >
                <X className="h-4 w-4" />
              </button>
            </div>

            <p className="mt-3 text-xs leading-relaxed text-white/75">{selectedNode.summary}</p>

            {/* Materials tags */}
            <div className="mt-3 flex flex-wrap gap-1.5">
              {selectedNode.materials.map((m) => (
                <button
                  key={m}
                  type="button"
                  onClick={() => handleMaterialSelect(m)}
                  className="inline-flex items-center gap-1.5 rounded-full border border-white/10 bg-white/[0.06] px-2.5 py-1 text-[11px] font-bold text-white/90 capitalize transition hover:border-white/30 hover:bg-white/15 cursor-pointer"
                >
                  <span
                    className="h-1.5 w-1.5 rounded-full"
                    style={{ backgroundColor: WASTE_CATEGORY_META[m].color }}
                  />
                  {m}
                </button>
              ))}
            </div>

            {/* Key live metrics */}
            <div className="mt-4 divide-y divide-white/[0.08] rounded-xl border border-white/[0.08] bg-white/[0.03] px-3.5">
              {selectedNode.details.map((d) => (
                <div key={d.label} className="flex items-center justify-between gap-3 py-2.5 text-xs">
                  <span className="font-medium text-white/55">{d.label}</span>
                  <span className="text-right font-bold text-white">{d.value}</span>
                </div>
              ))}
            </div>

            <button
              type="button"
              onClick={() =>
                onEnterApp(selectedNode.role === 'collector' ? 'scrap' : 'marketplace')
              }
              className="mt-4 flex w-full items-center justify-center gap-2 rounded-xl bg-gradient-to-r from-[#1db947] to-[#15983a] px-4 py-2.5 text-sm font-extrabold text-white shadow-lg shadow-emerald-950/60 transition hover:brightness-110 cursor-pointer"
            >
              <span>
                {selectedNode.role === 'producer'
                  ? 'Trade on Marketplace'
                  : selectedNode.role === 'collector'
                    ? 'Open Scrap Waste'
                    : 'Fulfill Demand in App'}
              </span>
              <ArrowRight className="h-4 w-4" />
            </button>
          </motion.aside>
        )}
      </AnimatePresence>

      {/* Bottom Floating Material Exchange Filter Bar */}
      <div
        className="pointer-events-auto absolute inset-x-0 bottom-5 z-30 flex justify-center px-3 sm:bottom-6"
        onClick={(e) => e.stopPropagation()}
      >
        <div className="flex max-w-full items-center gap-1 overflow-x-auto rounded-full border border-white/15 bg-[#080d10]/72 p-1.5 shadow-[0_12px_40px_rgba(0,0,0,0.6)] backdrop-blur-xl">
          {MATERIAL_FILTERS.map((f) => {
            const active = activeMaterial === f.key && !selectedNodeId;
            return (
              <button
                key={f.key}
                type="button"
                onClick={() => handleMaterialSelect(f.key)}
                className={`shrink-0 rounded-full px-3.5 py-1.5 text-xs font-bold transition-all cursor-pointer ${
                  active
                    ? 'bg-gradient-to-r from-[#f7c552] via-[#ff6a1a] to-[#ff8c3a] text-[#090b0c] shadow-[0_0_18px_rgba(255,106,26,0.45)]'
                    : 'text-white/75 hover:bg-white/10 hover:text-white'
                }`}
              >
                {t(f.label)}
              </button>
            );
          })}
        </div>
      </div>
    </section>
  );
};
