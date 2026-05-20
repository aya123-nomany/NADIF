import React from 'react';
import { View, Text } from 'react-native';
import Svg, { Path, Circle, Defs, LinearGradient, Stop } from 'react-native-svg';

interface LogoProps {
  size?: number;
  showText?: boolean;
  color?: string;
  variant?: 'vertical' | 'horizontal';
}

const Logo: React.FC<LogoProps> = ({
  size = 80,
  showText = true,
  color = "#FFFFFF",
  variant = 'vertical'
}) => {
  return (
    <View className={variant === 'vertical' ? 'items-center' : 'flex-row items-center'}>
      <Svg width={size} height={size} viewBox="0 0 100 100" fill="none">
        <Circle cx="50" cy="50" r="48" fill={color === "#FFFFFF" ? "rgba(255,255,255,0.1)" : "rgba(29,158,117,0.1)"} />
        <Path
          d="M50 25C50 25 75 35 75 55C75 75 50 85 50 85C50 85 25 75 25 55C25 35 50 25 50 25Z"
          fill={color}
        />
        <Path
          d="M50 35C50 35 65 42 65 55C65 68 50 75 50 75C50 75 35 68 35 55C35 42 50 35 50 35Z"
          fill={color === "#FFFFFF" ? "#1D9E75" : "#FFFFFF"}
          fillOpacity="0.8"
        />
      </Svg>

      {showText && (
        <View className={variant === 'vertical' ? 'mt-3 items-center' : 'ml-4'}>
          <Text
            style={{
              color: color,
              fontSize: size * 0.45,
              fontWeight: '900',
              letterSpacing: -1.5
            }}
          >
            NadiF
          </Text>
          <Text
            style={{
              color: color,
              fontSize: size * 0.12,
              fontWeight: 'bold',
              opacity: 0.7,
              letterSpacing: 1,
              textTransform: 'uppercase'
            }}
          >
            Clean City, Smart Life
          </Text>
        </View>
      )}
    </View>
  );
};

export default Logo;
