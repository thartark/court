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
