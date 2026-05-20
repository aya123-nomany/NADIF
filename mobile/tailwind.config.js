/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ["./App.{js,jsx,ts,tsx}", "./src/**/*.{js,jsx,ts,tsx}"],
  presets: [require("nativewind/preset")],
  theme: {
    extend: {
      colors: {
        primary: "#1D9E75",
        secondary: "#F0FDF4",
        accent: "#DCFCE7",
        dark: "#1F2937",
        muted: "#6B7280",
      },
    },
  },
  plugins: [],
};
