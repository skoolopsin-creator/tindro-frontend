"use client";

import { motion } from "framer-motion";
import { useRouter } from "next/navigation";
import { useEffect } from "react";
import {Heart} from "lucide-react"
export default function Splash() {
  const router = useRouter();

   useEffect(() => {
    const timer = setTimeout(() => {
      const isLoggedIn = localStorage.getItem("auth");

      if (isLoggedIn) router.replace("/home");
      else router.replace("/onboarding");
    }, 2000);

    return () => clearTimeout(timer);
  }, [router]);

  return (
        <div className="min-h-screen flex items-center justify-center p-4 ">
    <div className="relative w-[390px] h-[744px] rounded-[32px] overflow-hidden shadow-2xl">

      {/* Background Image */}
      <img
        src="/splash.png"   // <-- your splash image
        className="absolute inset-0 w-full h-full object-cover"
      />

      {/* Overlay */}
      

      {/* Center Content */}
      <div className="relative w-full h-full flex items-center justify-center">
        <motion.div
          initial={{ opacity: 0, scale: 0.7 }}
          animate={{ opacity: 1, scale: 1 }}
          transition={{ duration: 0.7 }}
          className="flex flex-col items-center"
        >
         

        

          <p className="text-gray-700 mt-22 text-lg font-semibold flex items-center gap-1">
  India ka Apna Dating App 
  <Heart className="w-5 h-5 text-red-500 fill-red-500" />
</p>

        </motion.div>
      </div>
    </div>
    </div>
  );
}
