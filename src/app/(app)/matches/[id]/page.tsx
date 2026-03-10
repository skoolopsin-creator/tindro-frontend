"use client";
import { useState } from "react"
import { useParams, useRouter } from "next/navigation";
import { ArrowLeft, Heart, Star, X,Send,Gamepad2,
  Music,
  Paintbrush,
  Headphones,
  Globe,
  Camera,
  Tag,
  Utensils,
  BookOpen,
  Dumbbell,
  Mountain,
  Film,
  Sparkles,Mars,CalendarRange,Users,
  Ruler,
  Languages,ChevronLeft,ChevronRight } from "lucide-react";
import Image from "next/image";

type Profile = {
  name: string;
  age: number;
  city: string;
  img: string;
  about: string;
  interests: string[];
  gender: string;
  friends: number;
  height: string;
  speaks: string;
};

const profiles: Record<string, Profile> = {
  "1": {
    name: "James Schmidt",
    age: 20,
    city: "Hamburg, Germany",
    img: "https://randomuser.me/api/portraits/men/31.jpg",
    about: "A good listener. I love having a good talk",
    interests: ["Gaming", "Dancing", "Painting", "Music"],
    gender: "Male",
    friends: 2724,
    height: "175 cm",
    speaks: "German, English",
  },
  "2": {
    name: "Eddie",
    age: 23,
    city: "Dortmund, Germany",
    img: "https://randomuser.me/api/portraits/men/23.jpg",
    about: "Chill guy who loves traveling!",
    interests: ["Travel", "Photography"],
    gender: "Male",
    friends: 980,
    height: "180 cm",
    speaks: "English",
  },
};

export default function ProfilePage() {
    const [currentIndex, setCurrentIndex] = useState(0)

  const params = useParams<{ id: string }>();
  const router = useRouter();
  const id = params.id;

  const user = profiles[id];
 
  const photos = [
    "https://randomuser.me/api/portraits/women/44.jpg",
    "https://randomuser.me/api/portraits/women/45.jpg",
    "https://randomuser.me/api/portraits/women/46.jpg",
    "https://randomuser.me/api/portraits/women/47.jpg",
    "https://randomuser.me/api/portraits/women/48.jpg",
    "https://randomuser.me/api/portraits/women/49.jpg",
  ]

  const nextPhoto = () => setCurrentIndex((prev) => (prev + 1) % photos.length)
  const prevPhoto = () => setCurrentIndex((prev) => (prev - 1 + photos.length) % photos.length)

  if (!user) {
    return (
      <div className="flex min-h-screen items-center justify-center bg-gray-50">
        <p className="text-center text-lg text-gray-600">User not found</p>
      </div>
    );
  }

  return (
    <div className="min-h-screen bg-gray-50">
      {/* Hero Image Section */}
      {/* Hero Image Section with Slider */}
<div className="relative h-96 sm:h-[420px] overflow-hidden">
  <img
    src={photos[currentIndex]}
    alt="Profile Slide"
    className="w-full h-full object-cover transition-all duration-500"
  />

  {/* Prev Button */}
  <button
    onClick={prevPhoto}
    className="absolute left-4 top-1/2 -translate-y-1/2 flex h-10 w-10 items-center justify-center rounded-full bg-black/40 text-white"
  >
   <ChevronLeft className="w-6 h-6" />
  </button>

  {/* Next Button */}
  <button
    onClick={nextPhoto}
    className="absolute right-4 top-1/2 -translate-y-1/2 flex h-10 w-10 items-center justify-center rounded-full bg-black/40 text-white"
  >
    <ChevronRight className="w-6 h-6" />
  </button>

  {/* Dots Indicator */}
  <div className="absolute bottom-4 left-1/2 -translate-x-1/2 flex gap-2">
    {photos.map((_, index) => (
      <span
        key={index}
        className={`h-2 w-2 rounded-full ${
          index === currentIndex ? "bg-white" : "bg-white/50"
        }`}
      ></span>
    ))}
  </div>

  {/* Back Button */}
  <button
    onClick={() => router.back()}
    className="absolute top-6 left-4 flex h-10 w-10 items-center justify-center rounded-full bg-white/90 shadow-md"
  >
    <ArrowLeft size={24} />
  </button>

  {/* Distance Button */}
  <button
    onClick={() => router.back()}
    className="absolute top-6 right-4 flex h-10 w-24 items-center justify-center rounded-full bg-white/90 shadow-md"
  >
    <Send size={20} /> 7.2 Km
  </button>

  {/* Name + City */}
  <div className="absolute inset-x-0 bottom-8 text-center text-white drop-shadow-md">
    <h1 className="text-4xl font-bold">
      {user.name}, {user.age}
    </h1>
    <p className="mt-2 text-lg opacity-90">{user.city}</p>
  </div>
</div>

      {/* Profile Details Card */}
      <div className="relative mx-4 -mt-8 rounded-3xl bg-white px-6 pb-32 pt-8 shadow-xl sm:mx-auto sm:max-w-lg">
        {/* About */}
        <section>
          <h2 className="text-sm font-semibold uppercase tracking-wider text-gray-500">
            About
          </h2>
          <p className="mt-3 text-base leading-relaxed text-gray-800 font-semibold">{user.about}</p>
        </section>

       <section className="mt-10">
  <h2 className="text-sm font-semibold uppercase tracking-wider text-gray-500">
    Interests
  </h2>

  <div className="mt-4 flex flex-wrap gap-1">
    {user.interests.map((interest) => {
      // Map common interests to Lucide icons
      const iconMap: Record<string, React.ReactNode> = {
        Gaming: <Gamepad2 size={18} />,
        Dancing: <Music size={18} />,
        Painting: <Paintbrush size={18} />,
        Music: <Headphones size={18} />,
        Travel: <Globe size={18} />,
        Photography: <Camera size={18} />,
        Cooking: <Utensils size={18} />,
        Reading: <BookOpen size={18} />,
        Fitness: <Dumbbell size={18} />,
        Hiking: <Mountain size={18} />,
        Movies: <Film size={18} />,
        Yoga: <Sparkles size={18} />,
      };

      const Icon = iconMap[interest] || <Tag size={18} />; // fallback icon

      return (
        <span
          key={interest}
          className="inline-flex items-center gap-2 rounded-full border border-gray-300 bg-gray-50 px-3 py-2.5 text-sm font-medium text-gray-700 transition hover:bg-gray-100"
        >
          {Icon}
          {interest}
        </span>
      );
    })}
  </div>
</section>

     {/* Quick Stats */}
<section className="mt-8 rounded-2xl bg-pink-100 p-6">
  <div className="grid grid-cols-3 gap-6 text-center">
    
    {/* Gender */}
    <div className="flex flex-col items-center space-y-1">
      <div className="flex h-10 w-10 items-center justify-center rounded-full bg-pink-400 shadow-2xl transition hover:bg-purple-800 active:scale-95">
        <Mars size={24} className="text-white" />
      </div>
      <p className="text-sm text-gray-500">Gender</p>
      <p className="text-lg font-semibold text-gray-800">{user.gender}</p>
    </div>

    {/* Age */}
    <div className="flex flex-col items-center space-y-1">
      <div className="flex h-10 w-10 items-center justify-center rounded-full bg-pink-400 shadow-2xl transition hover:bg-purple-800 active:scale-95">
        <CalendarRange size={24} className="text-white" />
      </div>
      <p className="text-sm text-gray-500">Age</p>
      <p className="text-lg font-semibold text-gray-800">{user.age} years</p>
    </div>

    {/* Friends */}
    <div className="flex flex-col items-center space-y-1">
      <div className="flex h-10 w-10 items-center justify-center rounded-full bg-pink-400 shadow-2xl transition hover:bg-purple-800 active:scale-95">
        <Users size={24} className="text-white" />
      </div>
      <p className="text-sm text-gray-500">Friends</p>
      <p className="text-lg font-semibold text-gray-800">
        {user.friends.toLocaleString()}
      </p>
    </div>

  </div>
</section>

        {/* Additional Info */}
     <section className="mt-8 space-y-4">
 
   {/* Height */}
  <div className="flex items-center justify-between border-b pb-2">
    <div className="flex items-center gap-2">
      <Ruler className="text-pink-400" />
      <span className="text-sm text-gray-600">Height</span>
    </div>
    <span className="text-lg font-semibold text-gray-800">
      {user.height}
    </span>
  </div>
   {/* Speaks */}
  <div className="flex items-center justify-between border-b pb-2">
    <div className="flex items-center gap-2">
      <Languages className="text-pink-400" />
      <span className="text-sm text-gray-600">Speaks</span>
    </div>
    <span className="text-lg font-semibold text-gray-800">
      {user.speaks}
    </span>
  </div>

 
</section>

      </div>

      {/* Action Buttons (Fixed Bottom) */}
      <div className="fixed bottom-30 left-1/2 flex -translate-x-1/2 items-center gap-6">
        <button
          aria-label="Pass"
          className="flex h-14 w-14 items-center justify-center rounded-full bg-white shadow-2xl transition hover:shadow-xl active:scale-95"
        >
          <X size={28} className="text-gray-700" />
        </button>

        <button
          aria-label="Super like"
          className="flex h-16 w-16 items-center justify-center rounded-full bg-purple-700 shadow-2xl transition hover:bg-purple-800 active:scale-95"
        >
          <Star size={30} className="text-white" />
        </button>

        <button
          aria-label="Like"
          className="flex h-14 w-14 items-center justify-center rounded-full bg-pink-500 shadow-2xl transition hover:bg-pink-600 active:scale-95"
        >
          <Heart size={28} className="text-white" />
        </button>
      </div>
    </div>
  );
}