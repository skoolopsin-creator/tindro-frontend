"use client";
import { useState } from "react";
import { Heart, Star, X,ChevronLeft } from "lucide-react";
import Link from "next/link"
import { useRouter } from "next/navigation";

export default function SettingsPage() {
  const [distance, setDistance] = useState(100);
  const [onlyInRange, setOnlyInRange] = useState(false);
const router = useRouter();
  return (
    <div className="min-h-screen bg-white px-5 py-6">

      {/* Header */}
      <div className="flex items-center gap-4">
        <button 
         onClick={() => router.back()}
        className="w-10 h-10 rounded-full border flex items-center justify-center">
          <ChevronLeft/>
        </button>
        <h1 className="text-2xl font-bold mx-auto">Setting</h1>
      </div>

      {/* Section Title */}
      <p className="mt-6 text-gray-500 font-semibold">Discovery Settings</p>

      {/* Location */}
      <div className="bg-white rounded-2xl shadow p-4 flex justify-between items-center mt-3">
        <p className="font-semibold">Location</p>
        <div className="flex items-center gap-2 text-gray-500">
          <span>Hamburg, Germany</span>
          <span className="text-xl">›</span>
        </div>
      </div>

      {/* Distance Card */}
      <div className="bg-white rounded-2xl shadow p-4 mt-4">
        <div className="flex justify-between">
          <p className="font-semibold">Distance Preference</p>
          <p className="text-pink-500 font-semibold">{distance} Km</p>
        </div>

        {/* Slider */}
        <input
          type="range"
          min="1"
          max="200"
          value={distance}
          onChange={(e) => setDistance(Number(e.target.value))}

          className="w-full mt-4 accent-pink-500"
        />

        <hr className="my-4" />

        {/* Toggle */}
        <div className="flex justify-between items-center">
          <p className="text-gray-500">Only show people in this range</p>

          <button
            onClick={() => setOnlyInRange(!onlyInRange)}
            className={`w-12 h-6 rounded-full p-1 transition ${
              onlyInRange ? "bg-pink-500" : "bg-gray-300"
            }`}
          >
            <div
              className={`w-4 h-4 bg-white rounded-full transition ${
                onlyInRange ? "translate-x-6" : ""
              }`}
            />
          </button>
        </div>
      </div>

      {/* Privacy */}
      <p className="mt-6 text-gray-500 font-semibold">Privacy</p>

      {/* Menu Items */}
     <div className="mt-3 space-y-3">

  <MenuItem title="Change Password" href="/ProfileSettings/ChangePassword" />

  <MenuItem title="Notifications" href="/ProfileSettings/Notifications" />

  <MenuItem
    title="Privacy Policy"
    sub="Choose what data you share with us"
    href="/ProfileSettings/Privacy"
  />

  <MenuItem title="Terms of Service" href="/ProfileSettings/TermsOfService" />

</div>

      {/* Logout */}
      <p className="text-red-500 font-bold text-center mt-8">Log out</p>

      <p className="text-center text-gray-400 text-sm mt-3">
        © 2025 Tindro version 1.0
      </p>
    </div>
  );
}


type MenuProps = {
  title: string;
  sub?: string;
  href: string;
};

function MenuItem({ title, sub, href }: MenuProps) {
  return (
    <Link href={href}>
      <div className="bg-white rounded-2xl shadow p-4 flex justify-between items-center active:scale-95 transition">
        <div>
          <p className="font-semibold">{title}</p>
          {sub && <p className="text-gray-400 text-sm">{sub}</p>}
        </div>
        <span className="text-gray-400 text-xl">›</span>
      </div>
    </Link>
  );
}


