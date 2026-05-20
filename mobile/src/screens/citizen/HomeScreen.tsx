import React from 'react';
import { View, Text, ScrollView, TouchableOpacity, Image, Dimensions } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { MapPin, Trophy, Camera, Bell, Search, Star, ArrowUpRight, Leaf } from 'lucide-react-native';
import { useAuthStore } from '../../store/useAuthStore';
import Logo from '../../components/Logo';

const { width } = Dimensions.get('window');

const HomeScreen = () => {
  const user = useAuthStore((state) => state.user);

  return (
    <SafeAreaView className="flex-1 bg-white">
      <ScrollView className="flex-1" showsVerticalScrollIndicator={false}>

        {/* Top Header Section with Primary Color Background */}
        <View className="bg-primary pt-4 pb-12 px-6 rounded-b-[40px]">
          <View className="flex-row justify-between items-center mb-8">
            <Logo size={40} showText={false} color="#FFFFFF" />
            <View className="flex-row gap-3">
              <TouchableOpacity className="bg-white/20 p-3 rounded-2xl">
                <Search size={22} color="white" />
              </TouchableOpacity>
              <TouchableOpacity className="bg-white/20 p-3 rounded-2xl">
                <Bell size={22} color="white" />
              </TouchableOpacity>
            </View>
          </View>

          <View className="flex-row justify-between items-end">
            <View>
              <Text className="text-white/70 text-base font-medium">Salam, 👋</Text>
              <Text className="text-white text-3xl font-black">{user?.firstName || 'Ahmed'}</Text>
            </View>
            <View className="items-end">
              <View className="bg-white/20 px-4 py-2 rounded-full flex-row items-center border border-white/30">
                <Star size={16} color="#FFD700" fill="#FFD700" />
                <Text className="text-white font-bold ml-2">Gold Citizen</Text>
              </View>
            </View>
          </View>
        </View>

        {/* Floating Impact Card */}
        <View className="mx-6 -mt-8 bg-white p-6 rounded-[32px] shadow-xl shadow-black/10 flex-row justify-between items-center">
          <View>
            <Text className="text-muted text-xs font-bold uppercase tracking-wider mb-1">Votre Impact Eco</Text>
            <View className="flex-row items-baseline">
              <Text className="text-dark text-4xl font-black">3.1</Text>
              <Text className="text-primary font-bold ml-1">/ 5.0</Text>
            </View>
            <View className="flex-row items-center mt-2 bg-secondary px-3 py-1 rounded-full self-start">
              <ArrowUpRight size={14} color="#1D9E75" />
              <Text className="text-primary text-xs font-bold ml-1">+12% ce mois</Text>
            </View>
          </View>

          {/* Simulated Circular Progress */}
          <View className="w-20 h-20 items-center justify-center border-4 border-gray-50 rounded-full">
            <View className="w-16 h-16 bg-primary/10 items-center justify-center rounded-full">
              <Leaf size={30} color="#1D9E75" />
            </View>
          </View>
        </View>

        {/* Quick Actions */}
        <View className="px-6 mt-10">
          <Text className="text-xl font-black text-dark mb-4">Actions Rapides</Text>
          <View className="flex-row gap-4">
            <TouchableOpacity className="flex-1 bg-secondary p-6 rounded-[32px] items-center">
              <View className="bg-primary p-4 rounded-2xl mb-3">
                <Camera size={24} color="white" />
              </View>
              <Text className="text-primary font-black text-center">Signaler</Text>
            </TouchableOpacity>

            <TouchableOpacity className="flex-1 bg-orange-50 p-6 rounded-[32px] items-center">
              <View className="bg-orange-500 p-4 rounded-2xl mb-3">
                <MapPin size={24} color="white" />
              </View>
              <Text className="text-orange-600 font-black text-center">Bac Proche</Text>
            </TouchableOpacity>

            <TouchableOpacity className="flex-1 bg-blue-50 p-6 rounded-[32px] items-center">
              <View className="bg-blue-500 p-4 rounded-2xl mb-3">
                <Trophy size={24} color="white" />
              </View>
              <Text className="text-blue-600 font-black text-center">Points</Text>
            </TouchableOpacity>
          </View>
        </View>

        {/* Recent Reports Horizontal Scroll */}
        <View className="mt-10">
          <View className="flex-row justify-between items-center px-6 mb-4">
            <Text className="text-xl font-black text-dark">Signalements Récents</Text>
            <TouchableOpacity>
              <Text className="text-primary font-bold">Voir tout</Text>
            </TouchableOpacity>
          </View>

          <ScrollView
            horizontal
            showsHorizontalScrollIndicator={false}
            contentContainerStyle={{ paddingLeft: 24, paddingRight: 8 }}
          >
            {[1, 2, 3].map((item) => (
              <TouchableOpacity
                key={item}
                className="bg-white border border-gray-100 p-4 rounded-[32px] mr-4 shadow-sm w-72 mb-4"
              >
                <View className="w-full h-40 bg-gray-50 rounded-[24px] mb-4 items-center justify-center overflow-hidden">
                  <Image
                    source={{ uri: 'https://images.unsplash.com/photo-1530587191325-3db32d826c18?auto=format&fit=crop&q=80&w=400' }}
                    className="w-full h-full opacity-80"
                  />
                  <View className="absolute top-3 right-3 bg-white/90 px-3 py-1 rounded-full">
                    <Text className="text-primary text-[10px] font-black uppercase">En cours</Text>
                  </View>
                </View>
                <Text className="text-dark font-black text-lg">Débordement Bac</Text>
                <View className="flex-row items-center mt-1">
                  <MapPin size={14} color="#9CA3AF" />
                  <Text className="text-muted text-xs ml-1">Quartier Maârif, Casablanca</Text>
                </View>
              </TouchableOpacity>
            ))}
          </ScrollView>
        </View>

        {/* Eco-Leaderboard Preview */}
        <View className="px-6 mt-6 mb-10">
          <View className="bg-dark p-6 rounded-[32px]">
            <View className="flex-row justify-between items-center">
              <View>
                <Text className="text-white text-xl font-black">Eco-Leaderboard</Text>
                <Text className="text-white/60 text-sm">Vous êtes 12ème à Casablanca</Text>
              </View>
              <View className="bg-primary p-3 rounded-full">
                <Trophy size={20} color="white" />
              </View>
            </View>
            <TouchableOpacity className="mt-6 bg-white/10 py-3 rounded-2xl items-center border border-white/10">
              <Text className="text-white font-bold">Voir le classement complet</Text>
            </TouchableOpacity>
          </View>
        </View>

      </ScrollView>
    </SafeAreaView>
  );
};

export default HomeScreen;
