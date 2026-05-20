import React from 'react';
import { View, Text, ScrollView, TouchableOpacity, Alert, Dimensions } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { LogOut, ChevronRight, Award, History, Heart, Settings, User as UserIcon } from 'lucide-react-native';
import { useAuthStore } from '../../store/useAuthStore';
import Logo from '../../components/Logo';

const { height } = Dimensions.get('window');

const ProfileScreen = () => {
  const { user, logout } = useAuthStore();

  const handleLogout = () => {
    Alert.alert(
      "Déconnexion",
      "Êtes-vous sûr de vouloir vous déconnecter ?",
      [
        { text: "Annuler", style: "cancel" },
        { text: "Déconnexion", style: "destructive", onPress: () => logout() }
      ]
    );
  };

  const menuItems = [
    { icon: <History size={22} color="#1D9E75" />, title: "Mes Signalements", subtitle: "12 signalements effectués" },
    { icon: <Award size={22} color="#1D9E75" />, title: "Mes Badges", subtitle: "4 badges débloqués" },
    { icon: <Heart size={22} color="#1D9E75" />, title: "Favoris", subtitle: "Lieux et bacs enregistrés" },
    { icon: <Settings size={22} color="#1D9E75" />, title: "Paramètres", subtitle: "Compte, notifications, langue" },
  ];

  return (
    <View className="flex-1 bg-white">
      <SafeAreaView className="flex-1" edges={['top']}>
        {/* Fixed Header */}
        <View className="flex-row justify-between items-center px-6 py-4 border-b border-gray-50 bg-white">
          <Logo size={35} showText={false} color="#1D9E75" />
          <Text className="text-dark font-black text-lg">MON PROFIL</Text>
          <TouchableOpacity
            onPress={handleLogout}
            className="bg-red-50 p-2.5 rounded-xl border border-red-100"
          >
            <LogOut size={20} color="#EF4444" />
          </TouchableOpacity>
        </View>

        <ScrollView
          className="flex-1"
          showsVerticalScrollIndicator={false}
          contentContainerStyle={{ flexGrow: 1, paddingBottom: 120 }} // زدنا padding كبير لتحت
        >
          {/* User Card */}
          <View className="mx-6 bg-secondary p-6 rounded-[32px] mt-6 flex-row items-center border border-primary/5 shadow-sm">
            <View className="w-20 h-20 bg-primary rounded-[24px] items-center justify-center shadow-md">
              <Text className="text-white text-3xl font-black">
                {user?.firstName?.charAt(0) || 'A'}
              </Text>
            </View>
            <View className="ml-5 flex-1">
              <Text className="text-dark text-2xl font-black" numberOfLines={1}>
                {user?.firstName} {user?.lastName}
              </Text>
              <Text className="text-muted text-sm font-medium" numberOfLines={1}>
                {user?.email}
              </Text>
              <View className="bg-primary/10 self-start px-3 py-1 rounded-full mt-2 border border-primary/20">
                <Text className="text-primary text-[10px] font-black uppercase">Citoyen Actif</Text>
              </View>
            </View>
          </View>

          {/* Stats Grid */}
          <View className="flex-row px-6 mt-6 gap-4">
            <View className="flex-1 bg-gray-50 p-6 rounded-[32px] items-center border border-gray-100">
              <Text className="text-primary text-3xl font-black">1,250</Text>
              <Text className="text-muted text-[10px] font-bold uppercase mt-1">Eco Points</Text>
            </View>
            <View className="flex-1 bg-gray-50 p-6 rounded-[32px] items-center border border-gray-100">
              <Text className="text-dark text-3xl font-black">12</Text>
              <Text className="text-muted text-[10px] font-bold uppercase mt-1">Signalements</Text>
            </View>
          </View>

          {/* Menu Items */}
          <View className="px-6 mt-10">
            <Text className="text-xl font-black text-dark mb-4 ml-2">Général</Text>
            {menuItems.map((item, index) => (
              <TouchableOpacity
                key={index}
                className="flex-row items-center bg-white p-5 rounded-[28px] mb-4 border border-gray-100 shadow-sm"
              >
                <View className="bg-secondary p-3.5 rounded-2xl">
                  {item.icon}
                </View>
                <View className="ml-4 flex-1">
                  <Text className="text-dark font-black text-base">{item.title}</Text>
                  <Text className="text-muted text-xs font-medium">{item.subtitle}</Text>
                </View>
                <ChevronRight size={18} color="#D1D5DB" />
              </TouchableOpacity>
            ))}
          </View>

          {/* App Info Footer */}
          <View className="items-center mt-8 px-6">
             <View className="h-[1px] w-full bg-gray-100 mb-6" />
             <Text className="text-gray-300 text-[10px] font-bold uppercase tracking-[2px] text-center">
               NadiF Moroccan Startup • v1.0.2
             </Text>
             <Text className="text-gray-200 text-[9px] mt-2 text-center px-10">
               En utilisant NadiF, vous participez à rendre nos villes plus propres et plus durables.
             </Text>
          </View>

        </ScrollView>
      </SafeAreaView>
    </View>
  );
};

export default ProfileScreen;
