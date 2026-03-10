// src/app/(app)/messages/page.tsx
"use client"
import { ArrowLeft, SlidersHorizontal, HeartHandshake, Heart } from "lucide-react";
import { useRouter } from "next/navigation";
export default function MessagesList() {
    const router = useRouter();
  const recentMatches = [
    { img: 45, name: "Alfredo" },
    { img: 52, name: "Clara" },
    { img: 60, name: "Brandon" },
    { img: 68, name: "Amina" },
    { img: 74, name: "Savanna" },
  ]

  const chats = [
    { name: "Alfredo Calzoni", msg: "What about that new jacket if I...", time: "09:18", online: true, img: 45 },
    { name: "Clara Hazel", msg: "I know right 😄", time: "12:44", img: 52 },
    { name: "Brandon Aminoff", msg: "I've already registered, can’t wai...", time: "08:06", img: 60 },
    { name: "Amina Mina", msg: "It will have two lines of heading ...", time: "09:32", img: 68 },
    { name: "Savanna Hall", msg: "It will have two lines of heading ...", time: "06:21", img: 74 },
  ]

  return (
    <div className="flex-1 bg-[#6A1B9A] text-white relative">
     
  <button
    onClick={() => router.back()}
    className="absolute top-12 left-4 flex h-10 w-10 items-center justify-center rounded-full  shadow-md"
  >
    <ArrowLeft size={24} />
  </button>
      <div className="pt-12 pb-6 px-6 text-center">
        <h1 className="text-3xl font-black tracking-tight">Message</h1>
      </div>
        {/* RECENT MATCHES */}
        <h2 className="font-bold text-lg mb-4 px-2 text-gray-100">Recent Matches</h2>

       <div className="flex gap-5 overflow-x-auto no-scrollbar pb-4 pt-2 scrollbar-hide">
          {recentMatches.map((item, i) => (
            <div key={i} className="text-center flex-shrink-0">
              <div className="w-16 h-16 rounded-full overflow-hidden ring-4 ring-purple-400 ring-offset-[3px] ring-offset-white shadow-md">
                <img
                  src={`https://randomuser.me/api/portraits/${i % 2 === 0 ? "men" : "women"}/${item.img}.jpg`}
                  className="w-full h-full object-cover"
                />
              </div>
              <p className="text-xs mt-2 text-gray-100 font-medium">{item.name}</p>
            </div>
          ))}
        </div>
      {/* WHITE SHEET (in normal flow, overlapping header) */}
      <div className="bg-white rounded-t-[38px] p-6 -mt-2 overflow-y-auto scrollbar-hide h-[calc(100%-5.5rem)]">
        {/* Adjusted height so it fits within parent and is scrollable */}

        

        {/* MESSAGE LIST */}
        <h2 className="font-bold text-lg mt-6 mb-2 text-gray-900">Messages</h2>

        <div className="divide-y divide-gray-100">
          {chats.map((chat, i) => (
            <div key={i} className="flex items-center gap-4 py-4">
              {/* PROFILE PHOTO */}
              <div className="relative">
                <img
                  src={`https://randomuser.me/api/portraits/${i % 2 === 0 ? "men" : "women"}/${chat.img}.jpg`}
                  className="w-14 h-14 rounded-full object-cover"
                />
                {chat.online && (
                  <div className="absolute bottom-0 right-0 w-4 h-4 bg-green-500 rounded-full border-4 border-white"></div>
                )}
              </div>

              {/* TEXT */}
              <div className="flex-1 min-w-0">
                <h3 className="font-semibold text-gray-900">{chat.name}</h3>
                <p className="text-sm text-gray-500 truncate">{chat.msg}</p>
              </div>

              {/* TIME */}
              <span className="text-xs text-gray-400">{chat.time}</span>
            </div>
          ))}
        </div>
      </div>
    </div>
  )
}
