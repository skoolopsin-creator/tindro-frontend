"use client";

import { useEffect, useState } from "react";
import { Crown, X, Sparkles, Lock } from "lucide-react";
import { useRouter } from "next/navigation";
const likedUsers = [
  { img: "https://randomuser.me/api/portraits/women/40.jpg" },
  { img: "https://randomuser.me/api/portraits/women/41.jpg" },
  { img: "https://randomuser.me/api/portraits/men/39.jpg" },
  { img: "https://randomuser.me/api/portraits/women/35.jpg" },
  { img: "https://randomuser.me/api/portraits/men/42.jpg" },
  { img: "https://randomuser.me/api/portraits/women/33.jpg" },
];

export default function Likes() {
  const targetLikes = 32;
  const [count, setCount] = useState(0);
  const [showPremium, setShowPremium] = useState(false);
const router = useRouter();

  // 🔥 Animated Number
  useEffect(() => {
    let start = 0;
    const duration = 800;
    const stepTime = Math.max(Math.floor(duration / targetLikes), 20);

    const timer = setInterval(() => {
      start++;
      setCount(start);
      if (start === targetLikes) clearInterval(timer);
    }, stepTime);

    return () => clearInterval(timer);
  }, []);

  return (
    <>
      {/* MAIN PAGE */}
      <div className="min-h-screen flex flex-col bg-gradient-to-br from-purple-600 via-pink-500 to-rose-500 text-white">

        {/* Header */}
        <div className="p-4 flex justify-between items-center">
          <h1 className="text-2xl font-bold">Likes</h1>
          <X  onClick={() => router.back()} className="w-6 h-6" />
        </div>

        {/* Content */}
        <div className="text-center mt-2 px-6 flex-1">
          <Crown className="w-24 h-24 mx-auto mb-6" />

          <h2 className="text-4xl font-black mb-2">Be a Top Pick</h2>

          <p className="text-lg opacity-90 mb-8">
            Get seen by more people and match faster with Boost
          </p>

          {/* Glass Stats Card */}
          <div className="bg-white/20 backdrop-blur-xl rounded-3xl p-6 mx-6">
            <div className="text-6xl font-black mb-1">{count}</div>
            <p className="text-xl">People liked you today</p>
          </div>

          {/* People Who Liked You */}
          <p className="mt-6 text-lg font-semibold">They liked you 👀</p>

          <div className="grid grid-cols-3 gap-4 mt-4 px-4">
            {likedUsers.map((user, i) => (
              <div key={i} className="relative">
                <img
                  src={user.img}
                  className="w-full h-28 object-cover rounded-2xl blur-sm brightness-75"
                />

                {/* Locked Overlay */}
                <div className="absolute inset-0 flex flex-col items-center justify-center">
                  <Lock className="w-6 h-6 mb-1" />
                  <span className="text-sm font-semibold">Locked</span>
                </div>
              </div>
            ))}
          </div>

          {/* Boost Button */}
          <button
            onClick={() => setShowPremium(true)}
            className="mt-10 mb-5 w-[80%] mx-auto block bg-yellow-400 text-black font-bold text-xl py-4 rounded-full shadow-2xl"
          >
            Get Boost
          </button>
        </div>
      </div>

      {/* PREMIUM PAYWALL MODAL */}
      {showPremium && (
        <div className="fixed inset-0 bg-black/60 flex align-center justify-center items-end z-50">
          <div className="bg-white rounded-t-3xl w-96 p-8 text-center">
            <div className="flex justify-center mb-4">
              <Sparkles className="w-10 h-10 text-yellow-500" />
            </div>

            <h2 className="text-3xl font-black mb-2">Upgrade to Premium</h2>
            <p className="text-gray-500">
              Unlock who liked you, boost visibility, and get priority matches.
            </p>

            <div className="bg-purple-100 rounded-2xl p-5 mt-6">
              <p className="text-lg font-semibold">✨ Premium Benefits</p>
              <ul className="text-gray-700 mt-2 space-y-1 text-sm">
                <li>• See who liked you instantly</li>
                <li>• Get 2x more matches</li>
                <li>• Boost your profile weekly</li>
                <li>• Remove limits & ads</li>
              </ul>
            </div>

            {/* Buttons */}
            <div className="mt-8 flex gap-4">
              <button
                onClick={() => setShowPremium(false)}
                className="flex-1 border rounded-full py-3 font-semibold"
              >
                Maybe Later
              </button>

              <button className="flex-1 bg-purple-700 text-white rounded-full py-3 font-semibold">
                Go Premium
              </button>
            </div>
          </div>
        </div>
      )}
    </>
  );
}
