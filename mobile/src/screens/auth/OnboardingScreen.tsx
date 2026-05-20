import React, { useState } from 'react';
import { View, Text, TouchableOpacity, Dimensions, Image } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Camera, Coins, Gift, Trophy, ArrowRight, ChevronRight } from 'lucide-react-native';
import { useAuthStore } from '../../store/useAuthStore';

const { width } = Dimensions.get('window');

const onboardingData = [
  {
    title: "Signaler un Problème",
    description: "Prenez une photo des déchets ou d'un bac plein. L'IA de NadiF détecte automatiquement la localisation.",
    icon: <Camera size={60} color="#1D9E75" strokeWidth={1.5} />,
    color: "#1D9E75",
  },
  {
    title: "Comment Gagner des Points",
    description: "1. Prenez une photo\n2. Validation par l'agent\n3. Points ajoutés automatiquement\n4. Utilisez-les dans notre boutique",
    icon: <Coins size={60} color="#1D9E75" strokeWidth={1.5} />,
    color: "#1D9E75",
  },
  {
    title: "Échanger vos Points",
    description: "Convertissez vos Eco-Points en coupons de réduction, recharges ou cadeaux chez nos partenaires.",
    icon: <Gift size={60} color="#1D9E75" strokeWidth={1.5} />,
    color: "#1D9E75",
  },
  {
    title: "Défiez vos Amis",
    description: "Grimpez dans le classement de votre ville et gagnez des badges de Citoyen d'Or.",
    icon: <Trophy size={60} color="#1D9E75" strokeWidth={1.5} />,
    color: "#1D9E75",
  }
];

const OnboardingScreen = ({ navigation }: any) => {
  const [currentIndex, setCurrentIndex] = useState(0);
  const setAuth = useAuthStore((state) => state.setAuth);

  const completeOnboarding = useAuthStore((state) => state.completeOnboarding);

  const handleNext = () => {
    if (currentIndex < onboardingData.length - 1) {
      setCurrentIndex(currentIndex + 1);
    } else {
      // Final step: Mark as seen and go to Login
      completeOnboarding();
      navigation.navigate('Login');
    }
  };

  const skipOnboarding = () => {
    completeOnboarding();
    navigation.navigate('Login');
  };

  return (
    <View className="flex-1 bg-primary">
      <SafeAreaView className="flex-1">
        <View className="flex-row justify-between px-6 py-4">
          <Text className="text-white/60 font-bold">{currentIndex + 1} / 4</Text>
          <TouchableOpacity onPress={skipOnboarding}>
            <Text className="text-white font-bold">Passer</Text>
          </TouchableOpacity>
        </View>

        <View className="flex-1 items-center justify-center px-8">
          {/* Card Container */}
          <View className="bg-white w-full py-12 px-8 rounded-[40px] items-center shadow-2xl">
            <View className="bg-secondary p-8 rounded-full mb-8">
              {onboardingData[currentIndex].icon}
            </View>

            <Text className="text-dark text-2xl font-black text-center mb-4">
              {onboardingData[currentIndex].title}
            </Text>

            <Text className="text-muted text-center text-base leading-6">
              {onboardingData[currentIndex].description}
            </Text>

            {/* Pagination Dots */}
            <View className="flex-row mt-10 gap-2">
              {onboardingData.map((_, index) => (
                <View
                  key={index}
                  className={`h-2 rounded-full ${currentIndex === index ? 'bg-primary w-8' : 'bg-gray-200 w-2'}`}
                />
              ))}
            </View>
          </View>
        </View>

        <View className="px-8 pb-12">
          <TouchableOpacity
            onPress={handleNext}
            className="bg-white py-5 rounded-3xl flex-row items-center justify-center shadow-lg"
          >
            <Text className="text-primary text-lg font-black mr-2 uppercase">
              {currentIndex === onboardingData.length - 1 ? 'COMMENCER' : 'SUIVANT'}
            </Text>
            <ArrowRight size={20} color="#1D9E75" strokeWidth={3} />
          </TouchableOpacity>
        </View>
      </SafeAreaView>
    </View>
  );
};

export default OnboardingScreen;
