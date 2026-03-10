"use client";
import { useState } from "react";

interface FilterProps {
  onClose: () => void;
}
export default function Filters({ onClose }:FilterProps) {
  const [distance, setDistance] = useState(10);
  const [age, setAge] = useState(25);
  const [friends, setFriends] = useState(false);
  const [dating, setDating] = useState(false);
  const [online, setOnline] = useState(false);

  const resetFilters = () => {
    setDistance(10);
    setAge(25);
    setFriends(false);
    setDating(false);
    setOnline(false);
  };

  return (
    <div
  className="fixed inset-0 bg-black/40 flex align-center justify-center items-end z-50"
  onClick={onClose}
>

      <div className="w-96 bg-white rounded-t-3xl p-6"   onClick={(e) => e.stopPropagation()}>

        {/* Drag Bar */}
        <div className="flex justify-center">
          <div className="w-20 h-1 bg-gray-300 rounded-full" />
        </div>

        <h1 className="text-2xl font-bold text-center mt-3">Filters</h1>

        {/* Location */}
        <div className="mt-5 flex justify-between items-center">
          <p className="font-semibold text-lg">Location</p>
          <div className="flex items-center gap-2 text-gray-500">
            <span>People nearby</span>
            <span className="text-xl">›</span>
          </div>
        </div>

        <hr className="my-4" />

        {/* Preferences */}
        <p className="font-semibold text-lg">Preferences</p>

        <div className="flex gap-6 mt-3">
          <label className="flex items-center gap-2">
            <input
              type="checkbox"
              checked={friends}
              onChange={() => setFriends(!friends)}
            />
            Make Friends
          </label>

          <label className="flex items-center gap-2">
            <input
              type="checkbox"
              checked={dating}
              onChange={() => setDating(!dating)}
            />
            Dating
          </label>
        </div>

        <hr className="my-4" />

        {/* Distance */}
        <div className="flex justify-between">
          <p className="font-semibold text-lg">Distance</p>
          <p className="text-pink-500 font-semibold">{distance} km</p>
        </div>

        <input
          type="range"
          min="1"
          max="200"
          value={distance}
         onChange={(e) => setDistance(Number(e.target.value))}

          className="w-full mt-2 accent-pink-500"
        />

        <hr className="my-4" />

        {/* Age */}
        <div className="flex justify-between">
          <p className="font-semibold text-lg">Age</p>
          <p className="text-pink-500 font-semibold">20–{age}</p>
        </div>

        <input
          type="range"
          min="18"
          max="60"
          value={age}
          onChange={(e) => setAge(Number(e.target.value))}

          
          className="w-full mt-2 accent-pink-500"
        />

        <hr className="my-4" />

        {/* Online Toggle */}
        <div className="flex justify-between items-center">
          <p className="font-semibold text-lg">Online now</p>

          <button
            onClick={() => setOnline(!online)}
            className={`w-12 h-6 rounded-full p-1 transition ${
              online ? "bg-pink-500" : "bg-gray-300"
            }`}
          >
            <div
              className={`w-4 h-4 bg-white rounded-full transition ${
                online ? "translate-x-6" : ""
              }`}
            />
          </button>
        </div>

        {/* Buttons */}
        <div className="flex gap-4 mt-6">
          <button
            onClick={resetFilters}
            className="flex-1 bg-gray-100 text-gray-400 font-semibold py-3 rounded-full"
          >
            Reset
          </button>

          <button
            className="flex-1 bg-purple-900 text-white font-semibold py-3 rounded-full"
          >
            Apply
          </button>
        </div>
      </div>
    </div>
  );
}
