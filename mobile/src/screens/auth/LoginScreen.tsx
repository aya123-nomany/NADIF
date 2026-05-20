import React, { useState } from 'react';
import { View, Text, TextInput, TouchableOpacity, KeyboardAvoidingView, Platform, ScrollView, StatusBar, Alert, ActivityIndicator } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Mail, Lock, Eye, EyeOff, ChevronRight } from 'lucide-react-native';
import { useNavigation } from '@react-navigation/native';
import axios from 'axios';
import { useAuthStore } from '../../store/useAuthStore';
import Logo from '../../components/Logo';

const LoginScreen = () => {
  const navigation = useNavigation();
  const setAuth = useAuthStore((state) => state.setAuth);
  const [showPassword, setShowPassword] = useState(false);
  const [loading, setLoading] = useState(false);
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');

  const handleLogin = async () => {
    if (!email || !password) {
      Alert.alert('Erreur', 'Veuillez entrer votre email et mot de passe.');
      return;
    }

    setLoading(true);
    try {
      // Connect to the real backend
      const response = await axios.post('http://10.0.2.2:3000/api/auth/login', {
        email,
        password,
      });

      const { user, token } = response.data;

      // Save to persisted store
      setAuth(user, token);

      // No need to navigate manually, App.tsx will switch to AppNavigator
      // which shows Onboarding by default if hasSeenOnboarding is false
    } catch (error: any) {
      Alert.alert(
        'Erreur de connexion',
        error.response?.data?.message || 'Email ou mot de passe incorrect.'
      );
    } finally {
      setLoading(false);
    }
  };

  return (
    <View className="flex-1 bg-primary">
      <StatusBar barStyle="light-content" />
      <SafeAreaView className="flex-1">
        <KeyboardAvoidingView
          behavior={Platform.OS === 'ios' ? 'padding' : 'height'}
          className="flex-1"
        >
          <ScrollView
            contentContainerStyle={{ flexGrow: 1 }}
            showsVerticalScrollIndicator={false}
          >
            <View className="items-center justify-center pt-10 pb-12">
              <Logo size={100} color="#FFFFFF" showText={true} />
            </View>

            <View className="flex-1 bg-white rounded-t-[40px] px-8 pt-10 shadow-2xl">
              <Text className="text-3xl font-black text-dark mb-2">Bienvenue !</Text>
              <Text className="text-muted text-base mb-8">Connectez-vous pour continuer à rendre le Maroc plus propre.</Text>

              <View className="space-y-6">
                <View>
                  <Text className="text-sm font-bold text-dark mb-2 ml-1">Email</Text>
                  <View className="flex-row items-center bg-gray-50 border border-gray-100 rounded-2xl px-4 py-2">
                    <Mail size={20} color="#1D9E75" />
                    <TextInput
                      className="flex-1 p-3 text-dark text-base"
                      placeholder="votre@email.ma"
                      value={email}
                      onChangeText={setEmail}
                      keyboardType="email-address"
                      autoCapitalize="none"
                    />
                  </View>
                </View>

                <View className="mt-4">
                  <Text className="text-sm font-bold text-dark mb-2 ml-1">Mot de passe</Text>
                  <View className="flex-row items-center bg-gray-50 border border-gray-100 rounded-2xl px-4 py-2">
                    <Lock size={20} color="#1D9E75" />
                    <TextInput
                      className="flex-1 p-3 text-dark text-base"
                      placeholder="••••••••"
                      secureTextEntry={!showPassword}
                      value={password}
                      onChangeText={setPassword}
                    />
                    <TouchableOpacity onPress={() => setShowPassword(!showPassword)}>
                      {showPassword ? (
                        <EyeOff size={20} color="#9CA3AF" />
                      ) : (
                        <Eye size={20} color="#9CA3AF" />
                      )}
                    </TouchableOpacity>
                  </View>
                </View>

                <TouchableOpacity className="items-end mt-2">
                  <Text className="text-primary font-bold">Mot de passe oublié ?</Text>
                </TouchableOpacity>

                <TouchableOpacity
                  onPress={handleLogin}
                  disabled={loading}
                  className="bg-primary mt-8 py-5 rounded-3xl items-center flex-row justify-center shadow-lg shadow-primary/40"
                >
                  {loading ? (
                    <ActivityIndicator color="white" />
                  ) : (
                    <>
                      <Text className="text-white text-lg font-black mr-2">SE CONNECTER</Text>
                      <ChevronRight size={20} color="white" strokeWidth={3} />
                    </>
                  )}
                </TouchableOpacity>

                <View className="flex-row justify-center mt-8 pb-10">
                  <Text className="text-muted">Vous n'avez pas de compte ? </Text>
                  <TouchableOpacity onPress={() => navigation.navigate('Register' as never)}>
                    <Text className="text-primary font-bold text-lg">S'inscrire</Text>
                  </TouchableOpacity>
                </View>
              </View>
            </View>
          </ScrollView>
        </KeyboardAvoidingView>
      </SafeAreaView>
    </View>
  );
};

export default LoginScreen;
