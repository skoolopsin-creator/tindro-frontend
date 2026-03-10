// src/app/(app)/profile/page.tsx
"use client"

import { useState } from "react"
import { ChevronLeft, ChevronRight, Settings, Crown, Zap, Heart } from "lucide-react"
import { Button } from "@/components/ui/button"
import Link from "next/link"

export default function Profile() {
  const [currentIndex, setCurrentIndex] = useState(0)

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

  return (
    <>
      <div className="flex-1 bg-gradient-to-b from-purple-50 to-pink-50 overflow-y-auto pb-0">
        {/* Header */}
        <div className="p-5 flex justify-between items-center">
          <h1 className="text-3xl font-black">Profile</h1>
          <Link href="/profile/Clara">
             <Settings className="w-7 h-7 text-gray-700" />
          </Link>
       
        </div>

        {/* Photo Slideshow – Compact & Beautiful */}
        <div className="px-6 mb-6">
          <div className="relative rounded-3xl overflow-hidden shadow-2xl h-96 bg-gray-200">
            {/* Sliding Photos */}
            <div
              className="flex h-full transition-transform duration-500 ease-out"
              style={{ transform: `translateX(-${currentIndex * 100}%)` }}
            >
              {photos.map((photo, i) => (
                <img
                  key={i}
                  src={photo}
                  alt={`Photo ${i + 1}`}
                  className="w-full h-full object-cover flex-shrink-0"
                />
              ))}
            </div>

            {/* Navigation Arrows */}
            {currentIndex > 0 && (
              <button
                onClick={prevPhoto}
                className="absolute left-3 top-1/2 -translate-y-1/2 bg-white/80 backdrop-blur text-gray-800 w-10 h-10 rounded-full flex items-center justify-center shadow-lg"
              >
                <ChevronLeft className="w-6 h-6" />
              </button>
            )}
            {currentIndex < photos.length - 1 && (
              <button
                onClick={nextPhoto}
                className="absolute right-3 top-1/2 -translate-y-1/2 bg-white/80 backdrop-blur text-gray-800 w-10 h-10 rounded-full flex items-center justify-center shadow-lg"
              >
                <ChevronRight className="w-6 h-6" />
              </button>
            )}

            {/* Dots Indicator */}
            <div className="absolute bottom-4 left-1/2 -translate-x-1/2 flex gap-1.5">
              {photos.map((_, i) => (
                <div
                  key={i}
                  className={`h-1.5 rounded-full transition-all duration-300 ${
                    i === currentIndex ? "w-7 bg-white" : "w-1.5 bg-white/50"
                  }`}
                />
              ))}
            </div>
          </div>
        </div>

        {/* User Info */}
        <div className="px-6">
          <div className="flex items-center justify-between mb-6">
            <div>
              <h2 className="text-4xl font-black">Clara, 24</h2>
              <p className="text-lg text-gray-600">Photographer • Hamburg</p>
            </div>
            <div className="w-16 h-16 bg-gradient-to-br from-purple-500 to-pink-500 rounded-2xl flex items-center justify-center shadow-xl">
              <Crown className="w-8 h-8 text-white" />
            </div>
          </div>

          <p className="text-gray-700 leading-relaxed mb-8">
            Love capturing moments, traveling the world, and drinking way too much coffee
          </p>

          {/* Interests */}
          <div className="flex flex-wrap gap-3 mb-10">
            {["Photography", "Travel", "Coffee", "Yoga", "Music", "Nature"].map((item) => (
              <span
                key={item}
                className="bg-white px-5 py-3 rounded-full shadow-sm text-sm font-medium border border-gray-100"
              >
                {item}
              </span>
            ))}
          </div>

          {/* Stats */}
          <div className="grid grid-cols-3 gap-6 py-8 bg-white/60 backdrop-blur rounded-3xl">
            <div className="text-center">
              <div className="text-3xl font-black text-purple-600">127</div>
              <p className="text-sm text-gray-600">Likes</p>
            </div>
            <div className="text-center">
              <div className="text-3xl font-black text-pink-600">89</div>
              <p className="text-sm text-gray-600">Matches</p>
            </div>
            <div className="text-center">
              <div className="text-3xl font-black text-green-600">12</div>
              <p className="text-sm text-gray-600">Active Chats</p>
            </div>
          </div>

          {/* Action Buttons */}
          <div className="mt-10 space-y space-y-4">
            <Button className="w-full h-14 rounded-full bg-gradient-to-r from-purple-600 to-pink-600 font-bold text-lg shadow-xl">
              <Zap className="w-5 h-5 mr-3" />
              Get Super Likes
            </Button>

            <Button variant="outline" className="w-full h-14 rounded-full font-semibold text-lg border-2">
              <Heart className="w-5 h-5 mr-3 text-pink-500" />
              Share My Profile
            </Button>
          </div>
        </div>

        {/* Extra bottom space for nav */}
        <div className="h-20" />
      </div>

     
    </>
  )
}