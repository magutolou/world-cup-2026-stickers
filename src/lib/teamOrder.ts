export const TEAM_ORDER: string[] = [
  'FWC',
  'MEX', 'RSA', 'KOR', 'CZE',
  'CAN', 'BIH', 'QAT', 'SUI',
  'BRA', 'MAR', 'HAI', 'SCO',
  'USA', 'PAR', 'AUS', 'TUR',
  'GER', 'CUW', 'CIV', 'ECU',
  'NED', 'JPN', 'SWE', 'TUN',
  'BEL', 'EGY', 'IRN', 'NZL',
  'ESP', 'CPV', 'KSA', 'URY',
  'FRA', 'SEN', 'IRQ', 'NOR',
  'ARG', 'ALG', 'AUT', 'JOR',
  'POR', 'COD', 'UZB', 'COL',
  'ENG', 'CRO', 'GHA', 'PAN',
]

const TEAM_POSITION = Object.fromEntries(TEAM_ORDER.map((id, i) => [id, i]))

export function sortTeams(ids: string[]): string[] {
  return [...ids].sort((a, b) => (TEAM_POSITION[a] ?? 99) - (TEAM_POSITION[b] ?? 99))
}
