import React from 'react';
import { View, Text, ScrollView, TouchableOpacity } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { Navigation, MapPin, CheckCircle, AlertCircle } from 'lucide-react-native';

const AgentDashboard = () => {
  return (
    <SafeAreaView className="flex-1 bg-white">
      <ScrollView className="flex-1 px-5 pt-6">
        <View className="mb-6">
          <Text className="text-muted text-sm font-medium">Field Agent Console</Text>
          <Text className="text-2xl font-bold text-dark">Today's Tasks</Text>
        </View>

        {/* Status Overview */}
        <View className="flex-row gap-4 mb-8">
          <View className="flex-1 bg-orange-50 p-4 rounded-3xl border border-orange-100">
            <AlertCircle size={24} color="#F97316" />
            <Text className="text-orange-900 text-2xl font-bold mt-2">3</Text>
            <Text className="text-orange-700 text-xs font-medium">Pending</Text>
          </View>
          <View className="flex-1 bg-blue-50 p-4 rounded-3xl border border-blue-100">
            <Navigation size={24} color="#3B82F6" />
            <Text className="text-blue-900 text-2xl font-bold mt-2">1</Text>
            <Text className="text-blue-700 text-xs font-medium">Active</Text>
          </View>
          <View className="flex-1 bg-green-50 p-4 rounded-3xl border border-green-100">
            <CheckCircle size={24} color="#10B981" />
            <Text className="text-green-900 text-2xl font-bold mt-2">8</Text>
            <Text className="text-green-700 text-xs font-medium">Completed</Text>
          </View>
        </View>

        {/* Assigned Route Card */}
        <Text className="text-lg font-bold text-dark mb-4">Assigned Route</Text>
        <TouchableOpacity className="bg-dark p-6 rounded-3xl mb-8">
          <View className="flex-row justify-between items-start">
            <View>
              <Text className="text-white/60 text-xs font-bold uppercase tracking-widest">Route ID: #RD-2024</Text>
              <Text className="text-white text-xl font-bold mt-1">Secteur Gauthier</Text>
            </View>
            <View className="bg-primary px-3 py-1 rounded-full">
              <Text className="text-white text-xs font-bold">Optimized</Text>
            </View>
          </View>

          <View className="mt-6 flex-row items-center">
            <View className="items-center mr-4">
              <View className="w-2 h-2 rounded-full bg-white" />
              <View className="w-0.5 h-8 bg-white/20 my-1" />
              <View className="w-2 h-2 rounded-full bg-primary" />
            </View>
            <View>
              <Text className="text-white font-medium">Start: Depot Central</Text>
              <Text className="text-white/60 text-sm mt-2">Next Stop: Rue Taha Houssine</Text>
            </View>
          </View>

          <TouchableOpacity className="bg-primary mt-6 py-3 rounded-2xl items-center">
            <Text className="text-white font-bold">Start Navigation</Text>
          </TouchableOpacity>
        </TouchableOpacity>

        {/* Smart Bin Alerts */}
        <Text className="text-lg font-bold text-dark mb-4">Urgent Alerts</Text>
        <View className="bg-red-50 p-4 rounded-2xl border border-red-100 flex-row items-center mb-4">
          <View className="bg-red-100 p-2 rounded-xl mr-4">
            <AlertCircle size={24} color="#EF4444" />
          </View>
          <View className="flex-1">
            <Text className="text-red-900 font-bold">Bin Overflowing</Text>
            <Text className="text-red-700 text-sm">Bin #SB-102 • 98% Full</Text>
          </View>
          <TouchableOpacity className="bg-white px-3 py-2 rounded-xl border border-red-200">
            <Text className="text-red-600 font-bold text-xs">GO NOW</Text>
          </TouchableOpacity>
        </View>
      </ScrollView>
    </SafeAreaView>
  );
};

export default AgentDashboard;
