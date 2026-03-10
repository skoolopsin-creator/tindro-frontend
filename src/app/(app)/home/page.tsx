"use client"
import { useRouter } from "next/navigation";
import { Search, SlidersHorizontal, Heart,ChartAreaIcon, Settings,BellDot,MessageCircle,Ellipsis } from "lucide-react"
import Link from "next/link";
export default function HomePage() {
  const router = useRouter();
  const stories = [
    { name: "My Story", img: 45 },
    { name: "Selena", img: 32 },
    { name: "Clara", img: 28 },
    { name: "Fabian", img: 52 },
    { name: "George", img: 61 },
  ]

  const posts = [
    {
      tag: "Travel",
      img: "https://images.pexels.com/photos/2387873/pexels-photo-2387873.jpeg",
      question: "If you could live anywhere in the world, where would you pick?",
      user: "Miranda Kehlani",
      city: "STUTTGART",
    },
    {
      tag: "Football",
      img: "https://images.pexels.com/photos/399187/pexels-photo-399187.jpeg",
      question: "Which sport inspires you the most?",
      user: "Daniel Cruz",
      city: "BERLIN",
    }
  ]

  return (
    <div className="p-5">
      {/* Top — Title */}
       <div className=" flex justify-between items-center mb-4">
      <h1 className="text-3xl font-black text-gray-900 ">Tindro</h1>
        <Link href="/Notifications">
          <BellDot className="w-7 h-7 text-gray-700" />
        </Link>
        
          
        
        </div>
      {/* Stories */}
      <div className="flex gap-5 overflow-x-auto no-scrollbar pb-4 pt-2 scrollbar-hide">

        {stories.map((s, i) => (
          <div key={i} className="text-center flex-shrink-0">
            <div className="w-16 h-16 rounded-full ring-4 ring-pink-300 ring-offset-2 overflow-hidden">
              <img
                src={`https://randomuser.me/api/portraits/${i === 0 ? "women" : i % 2 === 0 ? "men" : "women"}/${s.img}.jpg`}
                className="w-full h-full object-cover"
              />
            </div>
            <p className="text-xs mt-2 font-medium text-gray-700">{s.name}</p>
          </div>
        ))}
      </div>

      {/* Tabs */}
      <div className="bg-gray-100 rounded-full p-1 flex items-center mt-4 mb-6">
    
        <button
        onClick={() => router.push("/home")}
        className="flex-1 py-2 text-sm font-semibold bg-white rounded-full shadow"
      >
        Make Friends
      </button>
         <button
        onClick={() => router.push("/SearchPartners")}
        className="flex-1 py-2 text-sm font-semibold text-gray-500"
      >
        Search Partners
      </button>
      </div>

      {/* Feed Cards */}
      <div className="space-y-6 pb-20">
        {posts.map((p, i) => (
          <div key={i} className="bg-white rounded-3xl shadow-md overflow-hidden">
            <div className="relative w-full h-60">
              <img src={p.img} className="w-full h-full object-cover" />

              {/* Tag */}
              <span className="absolute top-4 left-4 bg-white/90 px-3 py-1 text-xs font-semibold rounded-full flex items-center gap-1">
                {p.tag}
              </span>

              {/* Like/Comment Buttons */}
              <div className="absolute right-4 top-1/2 -translate-y-1/2 flex flex-col gap-3">
                <button className="w-10 h-10 bg-white/80 opacity-70 backdrop-blur-md rounded-full flex items-center justify-center">
                  <Heart/>
                </button>
                <button className="w-10 h-10 bg-white/80 opacity-70 backdrop-blur-md rounded-full flex items-center justify-center">
                  <MessageCircle/>
                </button>

                  <button className="w-10 h-10 bg-white/80 opacity-70 backdrop-blur-md rounded-full flex items-center justify-center">
                  <Ellipsis/>
                </button>
              </div>
            </div>

            {/* Card Content */}
            <div className="p-4">
              <h3 className="font-bold text-lg text-gray-900 leading-snug">{p.question}</h3>

              <div className="flex items-center gap-3 mt-4">
                <img
                  src={`https://randomuser.me/api/portraits/${i % 2 === 0 ? "women" : "men"}/${p.user.length}.jpg`}
                  className="w-10 h-10 rounded-full object-cover"
                />
                <div>
                  <p className="font-semibold text-gray-900">{p.user}</p>
                  <p className="text-xs text-gray-500 tracking-wide">{p.city}</p>
                </div>
              </div>
            </div>
          </div>
        ))}
      </div>
    </div>
  )
}
