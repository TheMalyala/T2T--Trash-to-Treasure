const seedClock = '2026-12-19T04:30:00Z';
const roles = [
  'producer',
  'seller1',
  'seller2',
  'seller3',
  'buyer',
  'buyer2',
  'driver',
  'inspector',
  'resident',
  'resident2',
  'resident3',
  'caseDesk',
  'finance',
  'admin',
];

void guardMode(String mode, bool demo) {
  if (demo && mode != 'development' && mode != 'test') {
    throw StateError('Demo access is forbidden outside local environments');
  }
}

void guardReset(String database, String mode) {
  if (mode != 'development' || database != 't2t_demo') {
    throw StateError('Reset refused outside t2t_demo');
  }
}
