import React from 'react';
import { View, StyleSheet, ScrollView, Text } from 'react-native';
import { Card, Title, Paragraph, Button, IconButton } from 'react-native-paper';
import { useNavigation } from '@react-navigation/native';

const HomeScreen = () => {
  const navigation = useNavigation();
  
  const features = [
    { title: 'Document Check', icon: 'file-document', color: '#4CAF50' },
    { title: 'Deadlines', icon: 'calendar-clock', color: '#2196F3' },
    { title: 'Citations', icon: 'format-list-checks', color: '#FF9800' },
    { title: 'Rules', icon: 'book', color: '#9C27B0' },
  ];

  return (
    <ScrollView style={styles.container}>
      <View style={styles.header}>
        <Text style={styles.title}>Court Filing Checker</Text>
        <Text style={styles.subtitle}>Validate legal documents for court compliance</Text>
      </View>
      
      <Card style={styles.statsCard}>
        <Card.Content>
          <Title>Quick Actions</Title>
          <View style={styles.buttonRow}>
            <Button mode="contained" icon="upload">Upload Document</Button>
            <Button mode="outlined" icon="calendar">Check Deadlines</Button>
          </View>
        </Card.Content>
      </Card>
      
      <Card style={styles.featuresCard}>
        <Card.Content>
          <Title>Features</Title>
          <View style={styles.featuresGrid}>
            {features.map((feature, index) => (
              <View key={index} style={styles.featureItem}>
                <IconButton icon={feature.icon} size={30} color={feature.color} />
                <Text style={styles.featureText}>{feature.title}</Text>
              </View>
            ))}
          </View>
        </Card.Content>
      </Card>
      
      <Card style={styles.infoCard}>
        <Card.Content>
          <Title>Get Started</Title>
          <Paragraph>
            Upload a legal document to check for formatting errors, 
            citation issues, and court rule compliance.
          </Paragraph>
          <Button mode="contained" style={styles.ctaButton} icon="rocket-launch">
            Start Checking
          </Button>
        </Card.Content>
      </Card>
    </ScrollView>
  );
};

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: '#f5f5f5' },
  header: { backgroundColor: '#1a237e', padding: 25, paddingTop: 50 },
  title: { fontSize: 28, fontWeight: 'bold', color: 'white', marginBottom: 5 },
  subtitle: { fontSize: 16, color: 'rgba(255,255,255,0.9)' },
  statsCard: { margin: 15, marginTop: -20, elevation: 4 },
  buttonRow: { flexDirection: 'row', justifyContent: 'space-between', marginTop: 10 },
  featuresCard: { margin: 15, marginTop: 10, elevation: 2 },
  featuresGrid: { flexDirection: 'row', flexWrap: 'wrap', justifyContent: 'space-around', marginTop: 10 },
  featureItem: { alignItems: 'center', margin: 10, width: 80 },
  featureText: { marginTop: 5, textAlign: 'center', fontSize: 12 },
  infoCard: { margin: 15, marginTop: 10, elevation: 2 },
  ctaButton: { marginTop: 15 }
});

export default HomeScreen;
