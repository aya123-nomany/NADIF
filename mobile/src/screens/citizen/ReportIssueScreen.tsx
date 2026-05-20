import React, { useState } from 'react';
import { View, Text, ScrollView, TouchableOpacity, TextInput, Alert, ActivityIndicator } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Camera, MapPin, ChevronLeft, Send, Crosshair, Map as MapIcon, Trash2, Ban, Wrench, Wind } from 'lucide-react-native';
import { useNavigation } from '@react-navigation/native';

const issueTypes = [
  { id: '1', label: 'Débordement', icon: <Trash2 size={22} /> },
  { id: '2', label: 'Décharge sauvage', icon: <Ban size={22} /> },
  { id: '3', label: 'Bac cassé', icon: <Wrench size={22} /> },
  { id: '4', label: 'Odeurs', icon: <Wind size={22} /> },
];

const ReportIssueScreen = () => {
  const navigation = useNavigation();
  const [selectedType, setSelectedType] = useState('');
  const [description, setDescription] = useState('');
  const [address, setAddress] = useState('');
  const [isLocating, setIsLocating] = useState(false);

  const handleSubmit = () => {
    if (!selectedType || !address) {
      Alert.alert("Attention", "Veuillez sélectionner un type et préciser le lieu.");
      return;
    }

    Alert.alert(
      "Signalement Envoyé !",
      "Votre signalement est en cours de traitement. Vous recevrez vos points dès qu'un agent aura nettoyé la zone.",
      [{ text: "Super !", onPress: () => navigation.goBack() }]
    );
  };

  const handleGetLocation = () => {
    setIsLocating(true);
    setTimeout(() => {
      setAddress("Quartier Maârif, Casablanca");
      setIsLocating(false);
    }, 1200);
  };

  return (
    <SafeAreaView className="flex-1 bg-white">
      <View className="flex-row items-center justify-between px-6 py-4 border-b border-gray-50">
        <TouchableOpacity onPress={() => navigation.goBack()} className="p-2 -ml-2">
          <ChevronLeft size={28} color="#1F2937" />
        </TouchableOpacity>
        <Text className="text-xl font-black text-dark">SIGNALER</Text>
        <View className="w-10" />
      </View>

      <ScrollView className="flex-1 px-6 pt-6" showsVerticalScrollIndicator={false}>
        <Text className="text-lg font-black text-dark mb-4">Preuve Photo</Text>
        <TouchableOpacity className="w-full h-56 bg-secondary rounded-[40px] border-2 border-primary/20 border-dashed items-center justify-center mb-8">
          <View className="bg-white p-4 rounded-full shadow-sm mb-2">
            <Camera size={32} color="#1D9E75" />
          </View>
          <Text className="text-primary font-bold">Prendre une photo</Text>
          <Text className="text-muted text-xs mt-1">Obligatoire pour validation</Text>
        </TouchableOpacity>

        <Text className="text-lg font-black text-dark mb-4">Type de problème</Text>
        <View className="flex-row flex-wrap gap-3 mb-8">
          {issueTypes.map((type) => (
            <TouchableOpacity
              key={type.id}
              onPress={() => setSelectedType(type.label)}
              className={`px-5 py-3 rounded-2xl flex-row items-center border ${
                selectedType === type.label
                  ? 'bg-primary border-primary'
                  : 'bg-gray-50 border-gray-100'
              }`}
            >
              <View className="mr-2">
                {React.cloneElement(type.icon as React.ReactElement, {
                   color: selectedType === type.label ? 'white' : '#1D9E75'
                })}
              </View>
              <Text className={`font-bold ${selectedType === type.label ? 'text-white' : 'text-muted'}`}>
                {type.label}
              </Text>
            </TouchableOpacity>
          ))}
        </View>

        <Text className="text-lg font-black text-dark mb-4">Localisation</Text>
        <View className="bg-gray-50 rounded-3xl p-4 border border-gray-100 mb-4">
           <View className="flex-row items-center mb-3">
              <MapPin size={20} color="#1D9E75" />
              <TextInput
                className="flex-1 ml-3 text-dark font-medium"
                placeholder="Adresse ou point de repère..."
                value={address}
                onChangeText={setAddress}
              />
           </View>
           <View className="flex-row gap-2 mt-2">
              <TouchableOpacity
                onPress={handleGetLocation}
                className="flex-1 bg-white py-3 rounded-2xl flex-row items-center justify-center border border-gray-200"
              >
                {isLocating ? <ActivityIndicator size="small" color="#1D9E75" /> : (
                  <>
                    <Crosshair size={18} color="#1D9E75" />
                    <Text className="text-primary font-bold ml-2">GPS</Text>
                  </>
                )}
              </TouchableOpacity>
              <TouchableOpacity className="flex-1 bg-white py-3 rounded-2xl flex-row items-center justify-center border border-gray-200">
                <MapIcon size={18} color="#1D9E75" />
                <Text className="text-primary font-bold ml-2">Carte</Text>
              </TouchableOpacity>
           </View>
        </View>

        <Text className="text-lg font-black text-dark mb-4">Description (Optionnel)</Text>
        <TextInput
          multiline
          placeholder="Ex: Près de l'entrée du parking..."
          className="bg-gray-50 p-5 rounded-[32px] border border-gray-100 text-dark mb-10"
          value={description}
          onChangeText={setDescription}
        />

        <TouchableOpacity
          onPress={handleSubmit}
          className="bg-primary py-5 rounded-3xl flex-row items-center justify-center mb-12 shadow-lg shadow-primary/30"
        >
          <Send size={20} color="white" strokeWidth={3} />
          <Text className="text-white text-lg font-black ml-3">SIGNALER LE PROBLÈME</Text>
        </TouchableOpacity>
      </ScrollView>
    </SafeAreaView>
  );
};

export default ReportIssueScreen;
