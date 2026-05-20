import "./global.css";
import React, { useState, useEffect } from 'react';
import { View, Animated } from 'react-native';
import { NavigationContainer } from '@react-navigation/native';
import { StatusBar } from 'expo-status-bar';
import { GestureHandlerRootView } from 'react-native-gesture-handler';
import { useAuthStore } from './src/store/useAuthStore';
import AuthNavigator from './src/navigation/AuthNavigator';
import AppNavigator from './src/navigation/AppNavigator';
import Logo from './src/components/Logo';

export default function App() {
  const { token, isHydrated } = useAuthStore();
  const [showSplash, setShowSplash] = useState(true);
  const fadeAnim = new Animated.Value(1);

  useEffect(() => {
    // Wait for data to hydrate AND at least 2.5 seconds for branding
    if (isHydrated) {
      const timer = setTimeout(() => {
        // Smooth fade out animation
        Animated.timing(fadeAnim, {
          toValue: 0,
          duration: 800,
          useNativeDriver: true,
        }).start(() => setShowSplash(false));
      }, 2500);

      return () => clearTimeout(timer);
    }
  }, [isHydrated]);

  // هادي هي الـ Splash Screen الاحترافية (بـحال الصورة اللي صيفطتي)
  if (showSplash) {
    return (
      <View className="flex-1 bg-primary items-center justify-center">
        <Animated.View style={{ opacity: fadeAnim, transform: [{ scale: fadeAnim }] }}>
          <Logo size={140} color="#FFFFFF" showText={true} />
        </Animated.View>
        <StatusBar style="light" />
      </View>
    );
  }

  return (
    <GestureHandlerRootView style={{ flex: 1 }}>
      <NavigationContainer>
        {token ? <AppNavigator /> : <AuthNavigator />}
        <StatusBar style="auto" />
      </NavigationContainer>
    </GestureHandlerRootView>
  );
}
