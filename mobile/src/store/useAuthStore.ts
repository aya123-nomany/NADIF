import { create } from 'zustand';
import { persist, createJSONStorage } from 'zustand/middleware';
import AsyncStorage from '@react-native-async-storage/async-storage';

interface User {
  id: string;
  email: string;
  firstName: string;
  lastName: string;
  role: string;
  points: number;
}

interface AuthState {
  user: User | null;
  token: string | null;
  hasSeenOnboarding: boolean;
  isHydrated: boolean; // باش نعرفو واش AsyncStorage كمل
  setAuth: (user: User, token: string) => void;
  completeOnboarding: () => void;
  logout: () => void;
  setHydrated: () => void;
}

export const useAuthStore = create<AuthState>()(
  persist(
    (set) => ({
      user: null,
      token: null,
      hasSeenOnboarding: false,
      isHydrated: false,
      setAuth: (user, token) => set({ user, token }),
      completeOnboarding: () => set({ hasSeenOnboarding: true }),
      logout: () => set({ user: null, token: null, hasSeenOnboarding: false }),
      setHydrated: () => set({ isHydrated: true }),
    }),
    {
      name: 'nadif-auth-storage',
      storage: createJSONStorage(() => AsyncStorage),
      onRehydrateStorage: () => (state) => {
        state?.setHydrated();
      },
    }
  )
);
