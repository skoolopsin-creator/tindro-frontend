"use client";
import { ChevronLeft, ChevronRight, Settings, Crown, Zap, Languages,User, Circle } from "lucide-react"
import Link from "next/link";
import VisibilityToggle from "@/components/ui/VisibilityToggle"
import { useRouter } from "next/navigation";
export default function ProfileSettings() {

  
const router = useRouter();
  return (
    <div className="min-h-screen bg-white px-5 py-6">

      {/* Back Button */}
      <button 
       onClick={() => router.back()}
      className="w-10 h-10 rounded-full border flex items-center justify-center">
       <ChevronLeft/>
      </button>

      {/* Profile */}
      <div className="flex flex-col items-center mt-6">
        <img
          src="https://randomuser.me/api/portraits/women/44.jpg"
          className="w-28 h-28 rounded-full object-cover"
        />

        <h1 className="mt-4 text-2xl font-bold">
          Nadia Lipshutz, 20
        </h1>

        <p className="text-gray-500 font-semibold tracking-wide">
          FLORIDA, US
        </p>

        
      </div>
   <VisibilityToggle/>
       {/* Progress Card */}
      <div className="mt-6 bg-pink-300 rounded-2xl p-4 flex justify-between items-center">
        
        <div className="flex items-center gap-3">
          <div className="w-12 h-12 bg-white rounded-full text-sm font-bold flex items-center justify-center">
            70%
          </div>

          <p className="text-white font-semibold leading-tight">
            Complete your<br/>profile to stand out
          </p>
        </div>
<Link href="/edit-profile">
<button className="bg-purple-900 text-white px-5 py-2 rounded-full font-semibold">
          Edit Profile
        </button>

</Link>
        
      </div>

      {/* Menu Cards */}
      <div className="mt-5 space-y-3">

       

        {/* Language */}
         <Link href="/Language">
        <div className="bg-white rounded-2xl shadow p-4 flex justify-between items-center">
          <div className="flex gap-3 items-center">
            <span className="text-pink-500 text-xl"><Languages/></span>
            <p className="font-semibold">Language</p>
          </div>
          <p className="text-gray-500">English</p>
        </div>
</Link>
        {/* Settings */}
        <Link href="/ProfileSettings">
         <div className="bg-white rounded-2xl shadow p-4 flex justify-between items-center">
          <div className="flex gap-3 items-center">
            <span className="text-pink-500 text-xl"><Settings/></span>
            <p className="font-semibold">Setting</p>
          </div>
          <span className="text-gray-400 text-xl"><ChevronRight/></span>
        </div>
        
        </Link>
       
      </div>

      {/* Premium Box */}
      <div className="bg-white rounded-3xl shadow mt-6 p-6 text-center">
        <div className="flex justify-center">
          <div className="w-12 h-12 bg-pink-300 rounded-full flex items-center justify-center text-white text-xl">
            ★
          </div>
        </div>

        <h2 className="font-bold text-lg mt-3">Get more matches</h2>
        <p className="text-gray-500 text-sm">
          Be seen by more people in Encounters
        </p>
        <Link href="/pricing">
        <p className="text-pink-500 font-semibold mt-2">
                  Upgrade to Premium
                </p>
        </Link>
       
      </div>

    </div>
  );
}
