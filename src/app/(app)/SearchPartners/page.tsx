"use client";
import { useRouter } from "next/navigation";
import { useState } from "react";
import { Heart, Star, X,SlidersHorizontal } from "lucide-react";
import SwipeCard,{ SwipeRef }  from "./SwipeCard";
import { useRef } from "react";

import Filters from "@/components/ui/Filter"

const profiles = [
  {
    id: 1,
    name: "Alfredo Calzoni",
    age: 20,
    location: "Hamburg, Germany",
    distance: "2.5 Km away",
    match: "80%",
    image: "https://randomuser.me/api/portraits/women/44.jpg",
  },
  {
    id: 2,
    name: "James Schmidt",
    age: 20,
    location: "Hamburg, Germany",
    distance: "2.7 Km away",
    match: "75%",
    image: "https://randomuser.me/api/portraits/women/45.jpg",
  },
];

export default function SearchPartners() {
  const [cards, setCards] = useState(profiles);
  const router = useRouter();
  const removeCard = (id: number) => {
    setCards(prev => prev.filter(c => c.id !== id));
  };
  const swipeRef = useRef<SwipeRef>(null);
const [showFilters, setShowFilters] = useState(false);

  return (
    <div className=" bg-pink-100 p-4">
        <div className="mt-2 flex justify-between items-center">
        <div className="w-12 h-12 rounded-full  overflow-hidden">
              <img
                src={`https://randomuser.me/api/portraits/women/15.jpg`}
                className="w-full h-full object-cover"
              />
            </div>

          <div className="flex items-center gap-3">
            <div className="w-10 h-10 rounded-full bg-white border flex items-center justify-center shadow">
              <Heart className="w-5 h-5 text-gray-700" />
            </div>
            <div className="w-10 h-10 rounded-full bg-white border flex items-center justify-center shadow">
              <SlidersHorizontal    onClick={() => setShowFilters(true)} className="w-5 h-5 text-gray-700" />
            </div>
          </div>
        </div>
     {/* Tabs */}
      <div className="bg-gray-100 rounded-full p-1 flex items-center mt-4 mb-6">
    
        <button
        onClick={() => router.push("/home")}
         className="flex-1 py-2 text-sm font-semibold text-gray-500"
      >
        Make Friends
      </button>
         <button
        onClick={() => router.push("/SearchPartners")}
          className="flex-1 py-2 text-sm font-semibold bg-white rounded-full shadow"
      
      >
        Search Partners
      </button>
      </div>

      {/* Card Stack */}
     <div className=" bg-white rounded-3xl shadow-xl flex justify-center ">
  <div className="relative w-[90%] h-[470px]">
    
    {/* Cards */}
    {cards.map((user, index) => (
      <SwipeCard
        key={user.id}
        ref={index === cards.length - 1 ? swipeRef : null}
        user={user}
        onRemove={() => removeCard(user.id)}
      />
    ))}

    {/* Floating Buttons ON CARD */}
    <div className="absolute bottom-4 left-1/2 -translate-x-1/2 flex gap-6 z-50">
      <button
        className="bg-white w-14 h-14 rounded-full shadow flex items-center justify-center"
        onClick={() => swipeRef.current?.swipeLeft()}
      >
        <X size={28} />
      </button>

      <button
        className="bg-purple-900 w-16 h-16 rounded-full shadow flex items-center justify-center"
        onClick={() => swipeRef.current?.swipeUp()}
      >
        <Star color="white" size={30} />
      </button>

      <button
        className="bg-pink-400 w-14 h-14 rounded-full shadow flex items-center justify-center"
        onClick={() => swipeRef.current?.swipeRight()}
      >
        <Heart color="white" size={28} />
      </button>
    </div>

  </div>
</div>


    {showFilters && <Filters onClose={() => setShowFilters(false)} />}

    </div>
  );
}
