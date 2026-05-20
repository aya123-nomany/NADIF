import React from 'react';
import { createStackNavigator } from '@react-navigation/stack';
import LoginScreen from '../screens/auth/LoginScreen';
import RegisterScreen from '../screens/auth/RegisterScreen';
import OnboardingScreen from '../screens/auth/OnboardingScreen';
import { useAuthStore } from '../store/useAuthStore';

const Stack = createStackNavigator();

const AuthNavigator = () => {
  const hasSeenOnboarding = useAuthStore((state) => state.hasSeenOnboarding);

  return (
    <Stack.Navigator
      // إلى كان ديجا شاف الـ Steps، دوزو نيشان لـ Login
      initialRouteName={hasSeenOnboarding ? "Login" : "Onboarding"}
      screenOptions={{ headerShown: false }}
    >
      <Stack.Screen name="Onboarding" component={OnboardingScreen} />
      <Stack.Screen name="Login" component={LoginScreen} />
      <Stack.Screen name="Register" component={RegisterScreen} />
    </Stack.Navigator>
  );
};

export default AuthNavigator;
