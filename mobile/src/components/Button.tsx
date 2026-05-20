import React from 'react';
import { TouchableOpacity, Text, ActivityIndicator } from 'react-native';
import { clsx, type ClassValue } from 'clsx';
import { twMerge } from 'tailwind-merge';

function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs));
}

interface ButtonProps {
  onPress: () => void;
  title: string;
  variant?: 'primary' | 'secondary' | 'outline' | 'danger';
  loading?: boolean;
  className?: string;
  textClassName?: string;
  disabled?: boolean;
}

const Button: React.FC<ButtonProps> = ({
  onPress,
  title,
  variant = 'primary',
  loading = false,
  className,
  textClassName,
  disabled,
}) => {
  const variantStyles = {
    primary: 'bg-primary shadow-lg shadow-primary/30',
    secondary: 'bg-secondary',
    outline: 'bg-transparent border border-primary',
    danger: 'bg-red-500 shadow-lg shadow-red-500/30',
  };

  const textStyles = {
    primary: 'text-white',
    secondary: 'text-primary',
    outline: 'text-primary',
    danger: 'text-white',
  };

  return (
    <TouchableOpacity
      onPress={onPress}
      disabled={disabled || loading}
      className={cn(
        'py-4 px-6 rounded-2xl items-center justify-center flex-row',
        variantStyles[variant],
        (disabled || loading) && 'opacity-60',
        className
      )}
    >
      {loading ? (
        <ActivityIndicator color={variant === 'outline' || variant === 'secondary' ? '#1D9E75' : 'white'} />
      ) : (
        <Text className={cn('text-lg font-bold', textStyles[variant], textClassName)}>
          {title}
        </Text>
      )}
    </TouchableOpacity>
  );
};

export default Button;
