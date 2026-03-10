"use client";

import { Search, SlidersHorizontal, X } from "lucide-react";
import{useState} from "react"
import Filters from "@/components/ui/Filter"
import Link from "next/link";
const categories = [
  "Long-term Partner",
  "Serious Date",
  "Free Tonight",
  "New friends",
];

const profiles = [
  {
    name: "Halima, 19",
    city: "BERLIN",
    distance: "16 km away",
    img: "https://randomuser.me/api/portraits/women/44.jpg",
  },
  {
    name: "Vanessa, 18",
    city: "MUNICH",
    distance: "4.8 km away",
    img: "https://randomuser.me/api/portraits/women/65.jpg",
  },
  {
    name: "James, 20",
    city: "HANOVER",
    distance: "2.2 km away",
    img: "https://randomuser.me/api/portraits/men/32.jpg",
  },
];

export default function SearchPage() {
      const [showFilters, setShowFilters] = useState(false);
  return (
    <div className="min-h-screen bg-white px-5 py-4 space-y-6">

      {/* 🔍 Search Bar */}
      <div className="flex items-center gap-3">
        <div className="flex items-center bg-gray-100 rounded-full px-4 py-2 flex-1">
          <Search className="w-5 h-5 text-gray-500" />
          <input
            placeholder="Search"
            className="bg-transparent outline-none px-2 text-sm flex-1"
          />
          <Link href="/discover">
               <X className="w-5 h-5 text-gray-400" />

          </Link>
        
        </div>

        <div 
         onClick={() => setShowFilters(true)}
        className="w-10 h-10 rounded-full bg-white border flex items-center justify-center shadow">
          <SlidersHorizontal className="w-5 h-5 text-gray-700" />
        </div>
      </div>

      {/* 🔥 CATEGORY SECTIONS */}
      {categories.map((title, index) => (
        <div key={index} className="space-y-3">
          {/* Header */}
          <div className="flex justify-between items-center">
            <div className="flex items-center gap-1">
              <span className="text-green-500 text-xl">🔥</span>
              <h2 className="font-semibold">{title}</h2>
            </div>

            <button className="text-sm text-pink-600 font-medium">
              View all
            </button>
          </div>

          {/* Profile Scroll List */}
          <div className="flex gap-4 overflow-x-auto pb-2 scrollbar-hide">
            {profiles.map((p, idx) => (
              <div
                key={idx}
                className="min-w-[130px] h-[190px] rounded-2xl overflow-hidden shadow relative"
              >
                <img
                  src={p.img}
                  className="w-full h-full object-cover"
                />

                {/* Gradient */}
                <div className="absolute inset-0 bg-gradient-to-t from-black/85 via-black/20 to-transparent" />

                {/* Distance */}
                <span className="absolute top-2 left-2 bg-white/80 text-gray-700 px-2 py-1 rounded-full text-[10px]">
                  {p.distance}
                </span>

                {/* Name */}
                <div className="absolute bottom-3 left-2 text-white text-sm font-semibold leading-none">
                  {p.name}
                </div>

                {/* City */}
                <div className="absolute bottom-1 left-2 text-gray-300 text-[10px] tracking-widest">
                  {p.city}
                </div>
              </div>
            ))}
          </div>
        </div>
      ))}
{showFilters && <Filters onClose={() => setShowFilters(false)} />}
    </div>
  );
}
