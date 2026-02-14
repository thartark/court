#!/bin/bash
# simple-court-filing-setup.sh - Simple guaranteed setup

echo "⚖️  Setting up Court Filing Checker App..."
echo "=========================================="

# Check if we're in a directory with package.json
if [ -f "package.json" ]; then
    echo "⚠️  package.json already exists. Remove it first? (y/N)"
    read response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        rm -rf package.json node_modules
    else
        echo "Please run in an empty directory or remove package.json"
        exit 1
    fi
fi

# Create basic package.json immediately
cat > package.json << 'EOF'
{
  "name": "court-filing-checker",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "start": "expo start",
    "android": "expo start --android",
    "ios": "expo start --ios",
    "web": "expo start --web",
    "dev": "expo start"
  },
  "dependencies": {
    "expo": "~50.0.0",
    "expo-status-bar": "~1.11.1",
    "react": "18.2.0",
    "react-native": "0.73.0",
    "react-native-paper": "^5.12.0",
    "@react-navigation/native": "^6.1.9",
    "@react-navigation/stack": "^6.3.20"
  },
  "devDependencies": {
    "@babel/core": "^7.20.0"
  }
}
EOF

echo "✅ Created package.json"

# Install dependencies
echo "📦 Installing dependencies..."
npm install

# Create minimal project structure
echo "📁 Creating project structure..."
mkdir -p src/screens src/components src/services

# Create App.tsx
cat > App.tsx << 'EOF'
import React from 'react';
import { StyleSheet, View, Text, Button } from 'react-native';
import { Provider as PaperProvider } from 'react-native-paper';

export default function App() {
  return (
    <PaperProvider>
      <View style={styles.container}>
        <Text style={styles.title}>⚖️ Court Filing Checker</Text>
        <Text style={styles.subtitle}>Your legal document validation tool</Text>
        
        <View style={styles.card}>
          <Text style={styles.cardTitle}>Features:</Text>
          <Text>• Document formatting check</Text>
          <Text>• Citation validation</Text>
          <Text>• Court rule compliance</Text>
          <Text>• Deadline tracking</Text>
        </View>
        
        <Button title="Get Started" onPress={() => alert('App Ready!')} />
      </View>
    </PaperProvider>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#f5f5f5',
    alignItems: 'center',
    justifyContent: 'center',
    padding: 20,
  },
  title: {
    fontSize: 28,
    fontWeight: 'bold',
    color: '#1a237e',
    marginBottom: 10,
  },
  subtitle: {
    fontSize: 16,
    color: '#666',
    marginBottom: 30,
    textAlign: 'center',
  },
  card: {
    backgroundColor: 'white',
    padding: 20,
    borderRadius: 10,
    marginBottom: 30,
    width: '100%',
    elevation: 3,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
  },
  cardTitle: {
    fontSize: 18,
    fontWeight: 'bold',
    marginBottom: 10,
    color: '#333',
  },
});
EOF

# Create app.json
cat > app.json << 'EOF'
{
  "expo": {
    "name": "Court Filing Checker",
    "slug": "court-filing-checker",
    "version": "1.0.0",
    "orientation": "portrait",
    "icon": "./assets/icon.png",
    "userInterfaceStyle": "light",
    "splash": {
      "image": "./assets/splash.png",
      "resizeMode": "contain",
      "backgroundColor": "#ffffff"
    },
    "assetBundlePatterns": [
      "**/*"
    ],
    "ios": {
      "supportsTablet": true
    },
    "android": {
      "adaptiveIcon": {
        "foregroundImage": "./assets/adaptive-icon.png",
        "backgroundColor": "#ffffff"
      }
    },
    "web": {
      "favicon": "./assets/favicon.png"
    }
  }
}
EOF

# Create babel.config.js
cat > babel.config.js << 'EOF'
module.exports = function(api) {
  api.cache(true);
  return {
    presets: ['babel-preset-expo'],
  };
};
EOF

# Create basic README
cat > README.md << 'EOF'
# Court Filing Checker App

A cross-platform app for validating court filings.

## Quick Start
```bash
npm install
npm start