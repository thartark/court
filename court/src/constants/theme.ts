import { DefaultTheme } from 'react-native-paper';
export const theme = {
  ...DefaultTheme,
  colors: {
    ...DefaultTheme.colors,
    primary: '#1a237e',
    accent: '#3949ab',
    background: '#f5f5f5',
    surface: '#ffffff',
    text: '#212121',
    error: '#d32f2f',
    success: '#388e3c',
    warning: '#f57c00'
  },
  roundness: 8,
};
export default theme;
