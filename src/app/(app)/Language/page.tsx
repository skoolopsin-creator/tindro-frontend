"use client";
import { useState } from "react";
import { ChevronLeft, Search } from "lucide-react";
import { useRouter } from "next/navigation";
const languages = [
  { name: "English", flag: "🇺🇸" },
  { name: "Deutsch", flag: "🇩🇪" },
  { name: "Spanish", flag: "🇪🇸" },
  { name: "French", flag: "🇫🇷" },
  { name: "Portuguese", flag: "🇵🇹" },
  { name: "Bahasa Indonesia", flag: "🇮🇩" },
  { name: "Russian", flag: "🇷🇺" },
  { name: "Italian", flag: "🇮🇹" },
];

export default function ChooseLanguage() {
  const [search, setSearch] = useState("");
  const [selected, setSelected] = useState("English");
const router = useRouter();
  const filtered = languages.filter(lang =>
    lang.name.toLowerCase().includes(search.toLowerCase())
  );

  return (
    <div className="min-h-screen bg-white px-5 py-6">

      {/* Header */}
      <div className="flex items-center gap-4">
        <button 
         onClick={() => router.back()}
        className="w-10 h-10 rounded-full border flex items-center justify-center">
         <ChevronLeft/>
        </button>

        <h1 className="text-2xl font-bold mx-auto">Choose Language</h1>
      </div>

      {/* Search Box */}
      <div className="bg-pink-100 mt-6 rounded-2xl px-4 py-3 flex items-center gap-3">
        <span className="text-pink-600 text-xl"><Search/></span>
        <input
          type="text"
          placeholder="Search"
          className="bg-transparent outline-none w-full text-gray-700"
          value={search}
          onChange={(e) => setSearch(e.target.value)}
        />
      </div>

      {/* Language List */}
      <div className="mt-5 space-y-3">
        {filtered.map((lang) => (
          <button
            key={lang.name}
            onClick={() => setSelected(lang.name)}
            className={`w-full bg-white border rounded-2xl px-4 py-4 flex items-center justify-between shadow-sm
               ${selected === lang.name ? "border-pink-400" : "border-gray-200"}`}
          >
            <div className="flex items-center gap-3">
              <span className="text-2xl">{lang.flag}</span>
              <p className="font-semibold">{lang.name}</p>
            </div>

            {selected === lang.name && (
              <div className="w-4 h-4 bg-pink-500 rounded-full" />
            )}
          </button>
        ))}
      </div>

    </div>
  );
}
