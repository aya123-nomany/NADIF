import React from 'react';
import { createBottomTabNavigator } from '@react-navigation/bottom-tabs';
import { createStackNavigator } from '@react-navigation/stack';
import { Home, Map, Trophy, User, PlusCircle } from 'lucide-react-native';

import HomeScreen from '../screens/citizen/HomeScreen';
import ReportIssueScreen from '../screens/citizen/ReportIssueScreen';
import ProfileScreen from '../screens/citizen/ProfileScreen';
import RewardsScreen from '../screens/citizen/RewardsScreen';

// Placeholders for other screens
const MapScreen = () => <HomeScreen />;

const Tab = createBottomTabNavigator();
const Stack = createStackNavigator();

const CitizenTabs = () => (
  <Tab.Navigator
    screenOptions={{
      tabBarActiveTintColor: '#1D9E75',
      tabBarInactiveTintColor: '#9CA3AF',
      tabBarStyle: {
        height: 70,
        paddingBottom: 10,
        paddingTop: 10,
        borderTopWidth: 0,
        elevation: 20,
        shadowColor: '#000',
        shadowOffset: { width: 0, height: -4 },
        shadowOpacity: 0.05,
        shadowRadius: 10,
      },
      headerShown: false,
    }}
  >
    <Tab.Screen
      name="Home"
      component={HomeScreen}
      options={{
        tabBarIcon: ({ color }) => <Home size={24} color={color} />,
      }}
    />
    <Tab.Screen
      name="Map"
      component={MapScreen}
      options={{
        tabBarIcon: ({ color }) => <Map size={24} color={color} />,
      }}
    />
    <Tab.Screen
      name="Report"
      component={ReportIssueScreen}
      options={{
        tabBarLabel: () => null,
        tabBarIcon: ({ color }) => (
          <PlusCircle size={48} color="#1D9E75" strokeWidth={2.5} style={{ marginTop: -10 }} />
        ),
      }}
    />
    <Tab.Screen
      name="Boutique"
      component={RewardsScreen}
      options={{
        tabBarIcon: ({ color }) => <Trophy size={24} color={color} />,
      }}
    />
    <Tab.Screen
      name="Profile"
      component={ProfileScreen}
      options={{
        tabBarIcon: ({ color }) => <User size={24} color={color} />,
      }}
    />
  </Tab.Navigator>
);

const AppNavigator = () => {
  return (
    <Stack.Navigator screenOptions={{ headerShown: false }}>
      <Stack.Screen name="Main" component={CitizenTabs} />
      <Stack.Screen name="ReportDetail" component={ReportIssueScreen} />
    </Stack.Navigator>
  );
};

export default AppNavigator;
