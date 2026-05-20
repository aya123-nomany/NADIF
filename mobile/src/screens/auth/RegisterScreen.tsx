import React, { useState } from 'react';
import { View, Text, TextInput, TouchableOpacity, KeyboardAvoidingView, Platform, ScrollView, Alert } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Mail, Lock, User, Phone, ChevronLeft, ArrowRight } from 'lucide-react-native';
import { useNavigation } from '@react-navigation/native';
import axios from 'axios';
import Logo from '../../components/Logo';

const RegisterScreen = () => {
  const navigation = useNavigation();
  const [loading, setLoading] = useState(false);
  const [form, setForm] = useState({
    firstName: '',
    lastName: '',
    email: '',
    phone: '',
    password: '',
  });

  const handleRegister = async () => {
    if (!form.email || !form.password || !form.firstName) {
      Alert.alert('Erreur', 'Veuillez remplir tous les champs obligatoires.');
      return;
    }

    setLoading(true);
    try {
      // Talking to the backend
      const response = await axios.post('http://10.0.2.2:3000/api/auth/register', form);
      Alert.alert('Succès', 'Compte créé avec succès ! Connectez-vous اNow.');
      navigation.navigate('Login' as never);
    } catch (error: any) {
      Alert.alert('Erreur', error.response?.data?.message || 'Une erreur est survenue');
    } finally {
      setLoading(false);
    }
  };

  return (
    <View className="flex-1 bg-white">
      <SafeAreaView className="flex-1">
        <View className="px-6 pt-4">
           <TouchableOpacity onPress={() => navigation.goBack()} className="bg-gray-50 self-start p-3 rounded-2xl border border-gray-100">
              <ChevronLeft size={24} color="#1D9E75" />
           </TouchableOpacity>
        </View>

        <ScrollView showsVerticalScrollIndicator={false} className="px-8 pt-6">
          <View className="items-center mb-8">
            <Logo size={70} color="#1D9E75" showText={true} />
            <Text className="text-2xl font-black text-dark mt-6">Créer un compte</Text>
            <Text className="text-muted text-center mt-2">Rejoignez la communauté NadiF et commencez à gagner des points.</Text>
          </View>

          <View className="space-y-4">
            <View className="flex-row gap-3">
               <View className="flex-1">
                  <Text className="text-xs font-bold text-dark mb-2 ml-1">Prénom</Text>
                  <View className="flex-row items-center bg-gray-50 border border-gray-100 rounded-2xl px-4 py-1">
                    <User size={18} color="#1D9E75" />
                    <TextInput
                      className="flex-1 p-3 text-dark"
                      placeholder="Ahmed"
                      onChangeText={(text) => setForm({...form, firstName: text})}
                    />
                  </View>
               </View>
               <View className="flex-1">
                  <Text className="text-xs font-bold text-dark mb-2 ml-1">Nom</Text>
                  <View className="flex-row items-center bg-gray-50 border border-gray-100 rounded-2xl px-4 py-1">
                    <TextInput
                      className="flex-1 p-3 text-dark"
                      placeholder="Benali"
                      onChangeText={(text) => setForm({...form, lastName: text})}
                    />
                  </View>
               </View>
            </View>

            <View className="mt-4">
              <Text className="text-xs font-bold text-dark mb-2 ml-1">Email</Text>
              <View className="flex-row items-center bg-gray-50 border border-gray-100 rounded-2xl px-4 py-1">
                <Mail size={18} color="#1D9E75" />
                <TextInput
                  className="flex-1 p-3 text-dark"
                  placeholder="votre@email.ma"
                  keyboardType="email-address"
                  autoCapitalize="none"
                  onChangeText={(text) => setForm({...form, email: text})}
                />
              </View>
            </View>

            <View className="mt-4">
              <Text className="text-xs font-bold text-dark mb-2 ml-1">Téléphone</Text>
              <View className="flex-row items-center bg-gray-50 border border-gray-100 rounded-2xl px-4 py-1">
                <Phone size={18} color="#1D9E75" />
                <TextInput
                  className="flex-1 p-3 text-dark"
                  placeholder="06 00 00 00 00"
                  keyboardType="phone-pad"
                  onChangeText={(text) => setForm({...form, phone: text})}
                />
              </View>
            </View>

            <View className="mt-4">
              <Text className="text-xs font-bold text-dark mb-2 ml-1">Mot de passe</Text>
              <View className="flex-row items-center bg-gray-50 border border-gray-100 rounded-2xl px-4 py-1">
                <Lock size={18} color="#1D9E75" />
                <TextInput
                  className="flex-1 p-3 text-dark"
                  placeholder="••••••••"
                  secureTextEntry
                  onChangeText={(text) => setForm({...form, password: text})}
                />
              </View>
            </View>

            <TouchableOpacity
              onPress={handleRegister}
              disabled={loading}
              className="bg-primary mt-10 py-5 rounded-3xl items-center flex-row justify-center shadow-lg shadow-primary/30"
            >
              <Text className="text-white text-lg font-black mr-2">
                {loading ? 'INSCRIPTION...' : 'S\'INSCRIRE'}
              </Text>
              {!loading && <ArrowRight size={20} color="white" strokeWidth={3} />}
            </TouchableOpacity>

            <View className="flex-row justify-center mt-8 pb-10">
              <Text className="text-muted">Déjà un compte ? </Text>
              <TouchableOpacity onPress={() => navigation.navigate('Login' as never)}>
                <Text className="text-primary font-bold">Se connecter</Text>
              </TouchableOpacity>
            </View>
          </View>
        </ScrollView>
      </SafeAreaView>
    </View>
  );
};

export default RegisterScreen;
