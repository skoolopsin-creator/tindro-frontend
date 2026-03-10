"use client";

import Link from "next/link";
import { ArrowLeft, SlidersHorizontal, HeartHandshake, Heart,Sparkles } from "lucide-react";
import{useState} from "react"
import Filters from "@/components/ui/Filter"
import { useRouter } from "next/navigation";
import { BoostProvider } from "@/components/ui/boost/BoostProvider"
import BoostBanner from "@/components/ui/boost/BoostBanner"
import BoostCompleted from "@/components/ui/boost/BoostCompleted"
import BoostModal from "@/components/ui/boost/BoostModal"
const matches = [
  { id: 1, name: "James", age: 20, distance: "1.3 km away", percentage: "100%", city: "HANOVER", img: "https://randomuser.me/api/portraits/men/31.jpg" },
  { id: 2, name: "Eddie", age: 23, distance: "2.1 km away", percentage: "94%", city: "DORTMUND", img: "https://randomuser.me/api/portraits/men/23.jpg" },
  { id: 3, name: "Brandon", age: 20, distance: "2.5 km away", percentage: "89%", city: "HAMBURG", img: "https://randomuser.me/api/portraits/men/41.jpg" },
  { id: 4, name: "Alfredo", age: 20, distance: "2.5 km away", percentage: "80%", city: "HAMBURG", img: "https://randomuser.me/api/portraits/men/45.jpg" },
];

export default function Matches() {
  const router = useRouter();
    const [showFilters, setShowFilters] = useState(false);
    const [open, setOpen] = useState(false)
  return (
     <BoostProvider>
    <div className="p-5">
      {/* HEADER */}
      <div className="flex justify-between items-center mb-5">
        <ArrowLeft  onClick={() => router.back()} className="w-6 h-6 text-gray-600" />
        <h1 className="text-2xl font-bold">Matches</h1>
        <SlidersHorizontal  onClick={() => setShowFilters(true)} className="w-6 h-6 text-gray-600" />
      </div>

      {/* ICONS */}
      <div className="flex gap-8 justify-center mb-8">
        <div className="flex flex-col items-center">
        <Link href="/likes">
        <div className="w-16 h-16 bg-pink-100 rounded-full flex items-center justify-center shadow-md">
            <Heart />
          </div>
        </Link>
          
          <p className="text-sm font-medium text-pink-600 mt-2">Likes 32</p>
        </div>

        <div className="flex flex-col items-center">
          <Link href="/likes">
           <div className="w-16 h-16 bg-purple-100 rounded-full flex items-center justify-center shadow-md">
            <HeartHandshake />
          </div>
          
          </Link>
         
          <p className="text-sm font-medium text-purple-600 mt-2">Connect 15</p>
        </div>

         <div className="flex flex-col items-center">
     <button
  onClick={() => setOpen(true)}
  className="w-16 h-16 bg-purple-100 rounded-full flex flex-col items-center justify-center shadow-md"
>
  <Sparkles />
  <span className="text-[10px] font-medium text-purple-600">
   <BoostBanner />
  </span>
</button>




      <p className="text-sm font-medium text-purple-600 mt-2">
        Boost 30
      </p>
    </div>
      </div>

      <h2 className="text-lg font-bold mb-3">Your Matches • 47</h2>

      {/* GRID */}
      <div className="grid grid-cols-2 gap-5">
        {matches.map((m) => (
          <Link key={m.id} href={`/matches/${m.id}`}>
            <div className="rounded-3xl overflow-hidden shadow-md relative bg-white border-2 border-pink-300">
              <img src={m.img} className="w-full h-44 object-cover" />

              <div className="absolute top-2 left-2 bg-pink-600 text-white text-xs px-2 py-1 rounded-full shadow">
                {m.percentage} Match
              </div>

              <div className="p-3">
                <p className="text-xs text-gray-500">{m.distance}</p>
                <p className="font-bold text-lg leading-tight">
                  {m.name}, {m.age}
                </p>
                <p className="text-xs text-gray-600">{m.city}</p>
              </div>
            </div>
          </Link>
        ))}
      </div>
      {showFilters && <Filters onClose={() => setShowFilters(false)} />}
    </div>
       <BoostModal open={open} onClose={() => setOpen(false)} />
    
      <BoostCompleted />
    </BoostProvider>
  );
}
