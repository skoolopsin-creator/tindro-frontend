"use client";

import { useState } from "react";
import { motion, AnimatePresence } from "framer-motion";
import RotatingTextImage from "@/components/ui/content/RotatingTextImage"
const slides = [
  {
    title: "Connect & Start Talking",
    text: "Find someone who matches your vibe and start chatting instantly.",
    image: "/onboard1.png",
  },
  {
    title: "Build Real Bonds",
    text: "Turn chats into meaningful connections. Stay engaged, express yourself.",
    image: "/onboard2.png",
  },
  {
    title: "Make It Special",
    text: "Take your connection beyond the screen. Every story deserves a chance.",
    image: "/onboard3.png",
  },
];

export default function Onboarding() {
  const [index, setIndex] = useState(0);

  const next = () => {
    if (index < slides.length - 1) setIndex(index + 1);
    else window.location.href = "/tindro"; // redirect on last slide
  };

  const skip = () => {
    window.location.href = "/tindro";
  };

  return (
    <div className="min-h-screen flex items-center justify-center p-4 ">

      <div className="relative w-[390px] h-[744px]  bg-white/10 backdrop-blur-xl shadow-2xl overflow-hidden rounded-[32px] flex flex-col">

        {/* Top Badge / Logo */}
        <div className="flex justify-center mt-2">
          <div className="px-4 py-1 rounded-full bg-white/30 text-black text-sm font-semibold">
          
          </div>
        </div>

        {/* IMAGE */}
       <div className="mt-8 flex justify-center">
  <AnimatePresence mode="wait">
    <RotatingTextImage src={slides[index].image} />
  </AnimatePresence>
</div>


        {/* TEXT */}
        <div className="mt-8 px-6 text-center">
           
          <AnimatePresence mode="wait">
            <motion.h1
              key={slides[index].title}
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: -20 }}
              transition={{ duration: 0.4 }}
              className="bg-gradient-to-r from-orange-500 to-pink-400 bg-clip-text text-transparent text-3xl font-extrabold mb-2"
            >
              {slides[index].title}
            </motion.h1>
          </AnimatePresence>

          <AnimatePresence mode="wait">
            <motion.p
              key={slides[index].text}
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              exit={{ opacity: 0 }}
              transition={{ duration: 0.4 }}
              className="text-grey/90 text-l leading-relaxed"
            >
              {slides[index].text}
            </motion.p>
          </AnimatePresence>
        </div>

        {/* DOTS */}
        <div className="flex gap-2 justify-center mt-6">
          {slides.map((_, i) => (
            <div
              key={i}
              className={`h-2 rounded-full transition-all duration-300 ${
                i === index ? "w-7 bg-purple-400" : "w-2 bg-purple-400/50"
              }`}
            />
          ))}
        </div>

        {/* BUTTONS BOTTOM */}
        <div className="absolute bottom-8 left-0 right-0 px-6 flex justify-between items-center">
          <button onClick={skip} className="text-pink-600 font-medium">
            Skip
          </button>

          <button
            onClick={next}
            className="bg-white text-pink-600 px-7 py-3 rounded-full font-bold shadow-xl hover:scale-105 transition"
          >
            {index === slides.length - 1 ? "Get Started" : "Next"}
          </button>
        </div>

      </div>
    </div>
  );
}
