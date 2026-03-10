"use client"

import { Search, SlidersHorizontal, MapPin, } from "lucide-react"
import Link from "next/link"
import{useState} from "react"
import Filters from "@/components/ui/Filter"
import InterestList from "@/components/ui/content/InterestList"
const topProfiles = [
  {
    id: 1,
    name: "Halima, 19",
    distance: "16 km away",
    city: "BERLIN",
    tag: "NEW",
    img: "https://randomuser.me/api/portraits/women/44.jpg",
  },
  {
    id: 2,
    name: "Vanessa, 18",
    distance: "4.8 km away",
    city: "MUNICH",
    tag: "NEW",
    img: "https://randomuser.me/api/portraits/women/65.jpg",
  },
  {
    id: 3,
    name: "James, 20",
    distance: "2.2 km away",
    city: "HANOVER",
    tag: "NEW",
    img: "https://randomuser.me/api/portraits/men/32.jpg",
  },
]

const interests = [
  { label: "Football",icon:"Flower2" },
  { label: "Nature" },

  { label: "Music", active: true },
  { label: "Writing" },
]


export default function Discover() {
  const [showFilters, setShowFilters] = useState(false);


  return (
    <div className="min-h-screen bg-white pb-1  ">
      {/* HEADER */}
      <div className="px-5 pt-5">
        <div className="text-sm text-gray-500 flex items-center gap-1">
          <MapPin className="w-4 h-4 text-pink-500" />
          <span className="font-medium">Germany ▾</span>
        </div>

        <div className="mt-2 flex justify-between items-center">
          <h1 className="text-3xl font-bold">Discover</h1>

          <div className="flex items-center gap-3">
            <Link href = "/SearchPage">
            
             <div className="w-10 h-10 rounded-full bg-white border flex items-center justify-center shadow">
              <Search className="w-5 h-5 text-gray-700" />
            </div>
            </Link>
           
            <div
              onClick={() => setShowFilters(true)}
              className="w-10 h-10 rounded-full bg-white border flex items-center justify-center shadow active:scale-95 transition"
            >
              <SlidersHorizontal className="w-5 h-5 text-gray-700" />
            </div>
          </div>
        </div>
      </div>

      {/* TOP PROFILES */}
      <div className="mt-6 pl-5 flex gap-5 overflow-x-auto no-scrollbar pb-2 scrollbar-hide">
        {topProfiles.map((p) => (
          <div
            key={p.id}
            className="min-w-[180px] h-[250px] rounded-2xl relative overflow-hidden shadow-md"
          >
            <img src={p.img} className="w-full h-full object-cover" />

            {/* Gradient */}
            <div className="absolute inset-0 bg-gradient-to-t from-black/70 via-black/10 to-transparent" />

            {/* NEW tag */}
            <div className="absolute top-2 left-2 bg-white text-pink-600 text-xs font-bold px-2 py-1 rounded-lg shadow">
              {p.tag}
            </div>

            {/* Text */}
            <div className="absolute bottom-3 left-3 text-white">
              <p className="text-sm opacity-90">{p.distance}</p>
              <p className="font-bold text-lg">{p.name}</p>
              <p className="text-xs tracking-widest opacity-90">{p.city}</p>
            </div>
          </div>
        ))}
      </div>

      {/* INTEREST */}
      <div className="mt-8 px-5">
        <div className="flex justify-between">
          <h2 className="text-xl font-semibold">Interest</h2>
          <button className="text-sm text-pink-600 font-medium">View all</button>
        </div>

        <div className="flex flex-wrap gap-3 mt-4">
         <InterestList/>
        </div>
      </div>

    {/* AROUND ME */}
<div className="mt-10 px-5">
  <h2 className="text-xl font-semibold">Around me</h2>
  <p className="text-sm text-gray-500">
    People with <span className="text-pink-600 font-medium">“Music”</span> interest around you
  </p>

  {/* MAP CONTAINER MUST BE RELATIVE */}
  <div className="mt-5 rounded-3xl overflow-hidden border shadow-sm relative">
    <img
      src="/map-sample.png"
      className="w-full h-[220px] object-cover"
    />

    {/* Floating Profile (inside map) */}
    <div className="absolute bottom-5 left-5 flex flex-col items-start">
      <div className="w-16 h-16 rounded-full overflow-hidden ring-4 ring-white shadow-lg">
        <img
          src="https://randomuser.me/api/portraits/women/44.jpg"
          className="w-full h-full object-cover"
        />
      </div>

      <div className="mt-2 bg-pink-600 text-white text-sm px-3 py-1 rounded-full shadow-lg">
        Connect with Clara 💌
      </div>
      
    </div>
  </div>
</div>

{showFilters && <Filters onClose={() => setShowFilters(false)} />}
    
    </div>
  )
}
