const tintColorLight = '#0a7ea4';
const tintColorDark = '#818CF8'; // Electric Indigo (pulse-indigo)

export const Colors = {
  light: {
    text: '#11181C',
    background: '#fff',
    tint: tintColorLight,
    icon: '#687076',
    tabIconDefault: '#687076',
    tabIconSelected: tintColorLight,
    
    // Stitch future minimalist equivalents for light mode fallback
    bgDeep: '#F8FAFC',
    surface: '#FFFFFF',
    surfaceContainer: '#F1F5F9',
    surfaceGlass: 'rgba(255, 255, 255, 0.7)',
    textMuted: '#64748B',
    primary: '#0F172A',
    secondary: '#4F46E5',
    tertiary: '#0EA5E9',
    border: 'rgba(0, 0, 0, 0.08)',
    error: '#EF4444',
    success: '#10B981',
    warning: '#F59E0B',
  },
  dark: {
    text: '#F8FAFC', // text-primary
    background: '#020617', // bg-deep
    tint: tintColorDark,
    icon: '#94A3B8', // text-muted
    tabIconDefault: '#94A3B8',
    tabIconSelected: tintColorDark,

    // Stitch Future Minimalist tokens
    bgDeep: '#020617',
    surface: '#131315', // surface-dim / slate base
    surfaceContainer: '#1f1f21', // surface-container
    surfaceGlass: 'rgba(30, 41, 59, 0.5)',
    textMuted: '#94A3B8',
    primary: '#bec6e0',
    secondary: '#818CF8', // pulse-indigo / Electric Indigo
    tertiary: '#22D3EE', // pulse-cyan / Soft Cyan
    border: 'rgba(255, 255, 255, 0.08)',
    error: '#ffb4ab',
    errorDim: 'rgba(239, 68, 68, 0.15)',
    success: '#10B981',
    warning: '#F59E0B',
  },
};

