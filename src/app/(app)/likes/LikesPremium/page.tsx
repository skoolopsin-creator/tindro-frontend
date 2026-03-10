"use client";

import { useEffect, useState } from "react";
import { Crown, X, CheckCircle, Heart } from "lucide-react";
import { useRouter } from "next/navigation";
const likedUsers = [
  {
    name: "Halima",
    age: 19,
    city: "Berlin",
    img: "https://randomuser.me/api/portraits/women/40.jpg",
  },
  {
    name: "Vanessa",
    age: 18,
    city: "Munich",
    img: "https://randomuser.me/api/portraits/women/41.jpg",
  },
  {
    name: "James",
    age: 20,
    city: "Hamburg",
    img: "https://randomuser.me/api/portraits/men/39.jpg",
  },
  {
    name: "Clara",
    age: 22,
    city: "Bremen",
    img: "https://randomuser.me/api/portraits/women/35.jpg",
  },
  {
    name: "Leo",
    age: 23,
    city: "Cologne",
    img: "https://randomuser.me/api/portraits/men/42.jpg",
  },
];
export default function LikesPremiumList() {
  const targetLikes = likedUsers.length;
  const [count, setCount] = useState(0);
const router = useRouter();

  // animated count
  useEffect(() => {
    let start = 0;
    const timer = setInterval(() => {
      start++;
      setCount(start);
      if (start === targetLikes) clearInterval(timer);
    }, 40);
    return () => clearInterval(timer);
  }, []);

  return (
    <div className="min-h-screen bg-gradient-to-br from-purple-600 via-pink-500 to-rose-500 text-white">

      {/* Header */}
      <div className="p-6 flex justify-between items-center">
        <h1 className="text-2xl font-bold">Likes</h1>
        <X  onClick={() => router.back()} className="w-6 h-6" />
      </div>

      {/* Premium Active */}
      <div className="flex items-center gap-2 bg-white/20 backdrop-blur-xl mx-6 px-4 py-2 rounded-full">
        <Crown className="text-yellow-400" />
        <p className="font-semibold">Premium Active</p>
        <CheckCircle className="text-green-400" />
      </div>

      {/* Stats */}
      <div className="text-center mt-6">
        <h2 className="text-4xl font-black">You’re Popular 🎉</h2>
        <p className="opacity-90">People who liked you</p>

        <div className="bg-white/20 backdrop-blur-xl rounded-3xl p-6 mx-6 mt-4">
          <div className="text-5xl font-black">{count}</div>
          <p className="text-lg">Total Likes</p>
        </div>
      </div>

      {/* LIST VIEW */}
      <div className="mt-6 bg-white rounded-t-3xl text-black p-5 min-h-[55vh]">
        <h3 className="font-semibold text-lg mb-3">
          Recent Likes
        </h3>

        <div className="space-y-4 overflow-y-auto max-h-[65vh]">

          {likedUsers.map((u, i) => (
            <div
              key={i}
              className="flex items-center gap-4 bg-gray-100 rounded-2xl p-3 shadow-sm"
            >
              {/* Avatar */}
              <img
                src={u.img}
                className="w-16 h-16 rounded-2xl object-cover"
              />

              {/* Info */}
              <div className="flex-1">
                <p className="font-bold text-lg">
                  {u.name}, {u.age}
                </p>
                <p className="text-gray-600 text-sm">{u.city}</p>
              </div>

              {/* Action Button */}
              <button className="bg-pink-500 text-white rounded-full p-3 shadow">
                <Heart />
              </button>
            </div>
          ))}

        </div>
      </div>
    </div>
  );
}
