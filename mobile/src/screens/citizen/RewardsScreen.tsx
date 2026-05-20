import React from 'react';
import { View, Text, ScrollView, TouchableOpacity, Image, Dimensions } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Ticket, Star, ChevronRight, Gift } from 'lucide-react-native';
import { useAuthStore } from '../../store/useAuthStore';
import Logo from '../../components/Logo';

const { width } = Dimensions.get('window');

const rewards = [
  { id: '1', title: 'Bon d\'achat 50 DH', partner: 'Marjane', points: 500, color: '#EAB308', image: 'https://seeklogo.com/images/M/marjane-logo-3066C02844-seeklogo.com.png' },
  { id: '2', title: 'Recharge 20 DH', partner: 'Inwi/IAM', points: 200, color: '#A855F7', image: 'https://upload.wikimedia.org/wikipedia/commons/d/d4/Inwi_logo.png' },
  { id: '3', title: 'Ticket de Bus Gratuit', partner: 'Alsa', points: 100, color: '#3B82F6', image: 'https://www.alsa.ma/o/alsa-theme/images/alsa_logo.png' },
];

const RewardsScreen = () => {
  const user = useAuthStore((state) => state.user);

  return (
    <SafeAreaView className="flex-1 bg-white">
      <ScrollView className="flex-1" showsVerticalScrollIndicator={false}>

        {/* Points Header */}
        <View className="bg-primary pt-6 pb-16 px-8 rounded-b-[40px] items-center">
          <Logo size={40} showText={false} color="#FFFFFF" />
          <Text className="text-white/80 font-bold mt-4 uppercase tracking-widest">Votre Solde</Text>
          <View className="flex-row items-baseline mt-2">
            <Text className="text-white text-5xl font-black">{user?.points || '1,250'}</Text>
            <Text className="text-white/80 font-bold ml-2 text-lg">PTS</Text>
          </View>
        </View>

        {/* Floating Category Info */}
        <View className="mx-8 -mt-8 bg-dark p-5 rounded-3xl flex-row items-center shadow-xl">
           <View className="bg-primary/20 p-3 rounded-2xl">
              <Star size={24} color="#1D9E75" fill="#1D9E75" />
           </View>
           <View className="ml-4">
              <Text className="text-white font-black text-base">Niveau Argent</Text>
              <Text className="text-white/50 text-xs">Plus que 250 pts pour le niveau Or</Text>
           </View>
        </View>

        {/* Rewards List */}
        <View className="px-8 mt-10 mb-10">
          <Text className="text-xl font-black text-dark mb-6">Bons & Cadeaux</Text>

          {rewards.map((item) => (
            <TouchableOpacity
              key={item.id}
              className="bg-gray-50 p-4 rounded-[32px] mb-4 flex-row items-center border border-gray-100"
            >
              <View className="w-16 h-16 bg-white rounded-2xl items-center justify-center shadow-sm">
                <Image
                  source={{ uri: item.image }}
                  style={{ width: 40, height: 40, resizeMode: 'contain' }}
                />
              </View>
              <View className="ml-4 flex-1">
                <Text className="text-dark font-black text-base">{item.title}</Text>
                <Text className="text-muted text-xs font-bold">{item.partner}</Text>
                <View className="flex-row items-center mt-1">
                   <Ticket size={14} color="#1D9E75" />
                   <Text className="text-primary font-black ml-1">{item.points} PTS</Text>
                </View>
              </View>
              <View className="bg-white p-2 rounded-full">
                <ChevronRight size={20} color="#D1D5DB" />
              </View>
            </TouchableOpacity>
          ))}
        </View>

        {/* Partners Info */}
        <View className="mx-8 bg-secondary p-6 rounded-[32px] mb-10 border border-primary/10">
           <Gift size={30} color="#1D9E75" />
           <Text className="text-dark font-black text-lg mt-3">Sponsorisez NadiF</Text>
           <Text className="text-muted text-sm mt-1">Vous êtes un commerçant ? Rejoignez notre réseau de partenaires.</Text>
           <TouchableOpacity className="bg-primary mt-4 py-3 rounded-2xl items-center">
              <Text className="text-white font-bold">En savoir plus</Text>
           </TouchableOpacity>
        </View>

      </ScrollView>
    </SafeAreaView>
  );
};

export default RewardsScreen;
