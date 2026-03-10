// tailwind.config.ts
import type { Config } from "tailwindcss"

const config = {
  darkMode: "class",
  content: [
    "./src/pages/**/*.{ts,tsx}",
    "./src/components/**/*.{ts,tsx}",
    "./src/app/**/*.{ts,tsx}",
  ],
  theme: {
    container: {
      center: true,
      padding: "2rem",
      screens: {
        "2xl": "1400px",
      },
    },
    extend: {
      colors: {
        primary: {
          DEFAULT: "#FF3040", // Tinder red-hot
          50: "#FFF0F2",
          100: "#FFE2E5",
          500: "#FF3040",
          600: "#E62A38",
          900: "#991B25",
        },
        spark: "#FF5864",
        rose: "#FF2D55",
        purple: "#9D4EDD",
      },
      borderRadius: {
        lg: "var(--radius)",
        md: "calc(var(--radius) - 2px)",
        sm: "calc(var(--radius) - 4px)",
      },
      keyframes: {
        "float": {
          "0%, 100%": { transform: "translateY(0px) rotate(0deg)" },
          "50%": { transform: "translateY(-20px) rotate(5deg)" },
        },
        "swipe-right": {
          "0%": { transform: "translateX(0) rotate(0deg)" },
          "100%": { transform: "translateX(120vw) rotate(30deg)" },
        },
        "swipe-left": {
          "0%": { transform: "translateX(0) rotate(0deg)" },
          "100%": { transform: "translateX(-120vw) rotate(-30deg)" },
        },
      },
      animation: {
        float: "float 8s ease-in-out infinite",
        "swipe-right": "swipe-right 0.6s ease-out forwards",
        "swipe-left": "swipe-left 0.6s ease-out forwards",
      },
    },
  },
  plugins: [require("tailwindcss-animate")],
} satisfies Config

export default config