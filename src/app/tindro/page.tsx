// src/app/page.tsx
import { Button } from "@/components/ui/button"
import { Phone } from "lucide-react"
import Link from "next/link";
const avatars = [
  { top: "10%", left: "28%" },
  { top: "5%", left: "58%" },
  { top: "16%", left: "84%" },
  { top: "30%", left: "80%" },
  { top: "26%", left: "22%" },
  { top: "35%", left: "48%" },
]

export default function Tindro() {
  return (
    <div className="min-h-screen bg-gray-100 flex items-center justify-center p-4">
      {/* iPhone Frame - Forces Mobile Look on All Screens */}
      <div className="relative w-[390px] h-[754px] bg-white shadow-2xl overflow-hidden ">

        <main className="h-full bg-white flex flex-col items-center justify-end relative overflow-hidden mt-8">
    

          {/* Circular Rings Background */}
          <div className="absolute top-1/5 left-1/2 -translate-x-1/2 -translate-y-1/2 w-76 h-76">
            <div className="absolute inset-0 rounded-full border-[15px] border-pink-100 opacity-60" />
            <div className="absolute inset-8 rounded-full border-[15px] border-pink-200 opacity-40" />
            <div className="absolute inset-16 rounded-full border-[15px] border-pink-300 opacity-20" />
          </div>

          {/* Floating Avatars */}
          <div className="absolute inset-0 pointer-events-none">
            {avatars.map((pos, i) => (
              <div
                key={i}
                className="absolute w-15 h-15 rounded-full overflow-hidden border-4 border-white shadow-xl"
                style={{
                  top: pos.top,
                  left: pos.left,
                  transform: "translate(-50%, -50%)",
                }}
              >
                <img
                  src={`https://randomuser.me/api/portraits/${i % 2 === 0 ? "women" : "men"}/${i + 40}.jpg`}
                  alt=""
                  className="w-full h-full object-cover"
                />
              </div>
            ))}

            {/* Center Avatar */}
            <div className="absolute top-1/5 left-1/2 -translate-x-1/2 -translate-y-1/2 w-24 h-24 rounded-full overflow-hidden border-8 border-white shadow-2xl">
              <img
                src="https://randomuser.me/api/portraits/women/68.jpg"
                alt="main"
                className="w-full h-full object-cover"
              />
            </div>
          </div>

          {/* Text */}
          <div className="text-center z-10 mb-4 px-8 ">
            <h1 className="text-4xl font-bold text-gray-800 leading-tight">
              Let's meeting new<br />
              <span className="bg-gradient-to-r from-purple-600 to-pink-600 bg-clip-text text-transparent">
                people around you
              </span>
            </h1>
          </div>

          {/* Buttons */}
          <div className="w-full max-w-xs px-8 space-y-4 z-10 mb-20 md:mb-40 ">
          <Link href="/auth/PhoneLogin">
          
            <Button className="w-full h-14 rounded-full bg-purple-700 hover:bg-purple-800 text-white font-semibold text-lg shadow-lg">
              <Phone className="w-5 h-5 mr-3" />
              Login with Phone
            </Button>
          </Link>
          

            <Button variant="secondary" className="w-full h-14 rounded-full bg-purple-100 hover:bg-purple-200 text-purple-700 font-semibold text-lg mt-4">
              <svg className="w-6 h-6 mr-3" viewBox="0 0 24 24">
                <path fill="#4285F4" d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z"/>
                <path fill="#34A853" d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z"/>
                <path fill="#FBBC05" d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l3.66-2.84z"/>
                <path fill="#EA4335" d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z"/>
              </svg>
              Login with Google
            </Button>

            <p className="text-center text-gray-500 text-sm pt-2 md:pt-6">
              Don't have an account?{" "}
              <Link href= "/auth/signup">
              <span className="text-purple-700 font-semibold">Sign Up</span>
              
              </Link>
              
            </p>
          </div>
        </main>
      </div>
    </div>
  )
}