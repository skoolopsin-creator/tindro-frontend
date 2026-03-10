"use client";

import { useState } from "react";
import { Button } from "@/components/ui/button"
import { Phone,X } from "lucide-react"
import Link from "next/link";
import{toast} from "sonner"
import { Toaster } from "sonner";
import { useRouter } from "next/navigation"
const avatars = [
  { top: "10%", left: "28%" },
  { top: "5%", left: "58%" },
  { top: "16%", left: "84%" },
  { top: "30%", left: "80%" },
  { top: "26%", left: "22%" },
  { top: "35%", left: "48%" },
]
export default function PhoneLogin() {
    const router = useRouter()

  const [step, setStep] = useState<"phone" | "otp">("phone");
  const [phone, setPhone] = useState("");
  const [otp, setOtp] = useState("");

  const handleSendOtp = () => {
    if (!phone) return toast.error("Enter phone number");
    // TODO: Call OTP API
    setStep("otp");
  };

  const handleVerifyOtp = () => {
    if (!otp) return toast.error("Enter OTP");
    // TODO: Verify OTP
    toast.success("Login Successful 🎉");
    setTimeout(() => {
  router.push("/home")
}, 800)
  };

  return (
   <div className="min-h-screen bg-gray-100 flex items-center justify-center p-4">
      {/* iPhone Frame - Forces Mobile Look on All Screens */}
       
        
          
        
      <div className="relative w-[390px] h-[754px] bg-white shadow-2xl overflow-hidden ">
 <div className="flex items-end justify-end">
<Link href="/tindro">
          <X className="w-7 h-7  text-gray-800" />
        </Link>
 </div>
 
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
          <div className="text-center z-10 mb-4 px-8 ">
            <h1 className="text-2xl font-bold text-gray-800 leading-tight">
              Welcome to Tindro <br />
              <span className="bg-gradient-to-r from-purple-600 to-pink-600 bg-clip-text text-transparent">
                 Login with your mobile number
              </span>
            </h1>
          </div>


        
      
   <div className="w-full max-w-xs px-8 space-y-4 z-10 mb-20 md:mb-30 ">
        {/* STEP — PHONE */}
        {step === "phone" && (
          <>
            <label className="text-gray-700 font-medium">Mobile Number</label>
            <div className="flex items-center gap-2 border rounded-xl px-4 py-3 mt-1">
              <span className="font-semibold">+91</span>
              <input
                type="tel"
                value={phone}
                onChange={(e) => setPhone(e.target.value)}
                className="flex-1 outline-none"
                placeholder="Enter phone number"
              />
            </div>

            <button
              onClick={handleSendOtp}
              className="w-full mt-6 bg-purple-700 hover:bg-purple-800 text-white font-bold py-3 rounded-full shadow-lg"
            >
              Send OTP
            </button>
          </>
        )}

        {/* STEP — OTP */}
        {step === "otp" && (
          <>
            <p className="text-center text-gray-600 ">
              OTP sent to <span className="font-bold">{phone}</span>
            </p>

            <label className="text-gray-700 font-medium">Enter OTP</label>
            <div className="border rounded-xl px-4 py-3">
              <input
                type="number"
                value={otp}
                onChange={(e) => setOtp(e.target.value)}
                className="w-full outline-none text-center tracking-widest text-xl"
                placeholder="____"
              />
            </div>

            <button
              onClick={handleVerifyOtp}
              className="w-full bg-green-600 text-white font-bold py-3 rounded-full shadow-lg"
            >
              Verify & Continue
            </button>

            <button
              onClick={() => setStep("phone")}
              className="w-full  text-gray-500 font-medium"
            >
              Change Number
            </button>
          </>
        )}
        </div>
        </main>
      </div>
      <Toaster richColors position="top-center" />
    </div>
    
  );
}
