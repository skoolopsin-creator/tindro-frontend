// src/app/(auth)/signup/page.tsx
"use client"

import { useState } from "react"
import { ChevronLeft, ChevronRight, Camera, X } from "lucide-react"
import { Button } from "@/components/ui/button"
import Link from "next/link"

export default function Signup() {
  const [step, setStep] = useState(1)
  const [gender, setGender] = useState("")
  const [interestedIn, setInterestedIn] = useState("")
  const [name, setName] = useState("")
  const [birthday, setBirthday] = useState("")
  const [photos, setPhotos] = useState<string[]>([])

  const totalSteps = 5

  const next = () => setStep((s) => Math.min(s + 1, totalSteps))
  const back = () => setStep((s) => Math.max(s - 1, 1))

  return (
    <div className="h-full flex flex-col">
      {/* Progress Bar */}
      <div className="px-6 pt-6">
        <div className="flex justify-between text-xs text-gray-500 mb-2">
          <span>Step {step} of {totalSteps}</span>
          <Link href="/tindro" className="flex items-center gap-1">
            <X className="w-4 h-4" /> Exit
          </Link>
        </div>
        <div className="w-full bg-gray-200 rounded-full h-2">
          <div
            className="bg-gradient-to-r from-purple-600 to-pink-600 h-2 rounded-full transition-all duration-500"
            style={{ width: `${(step / totalSteps) * 100}%` }}
          />
        </div>
      </div>

      {/* Step Content */}
      <div className="flex-1 px-8 py-10">
        {step === 1 && (
          <div className="text-center">
            <h1 className="text-4xl font-black mb-4">My gender is</h1>
            <p className="text-gray-600 mb-10">You can change this later</p>
            <div className="space-y-4">
              <Button
                size="lg"
                variant={gender === "woman" ? "default" : "outline"}
                className="w-full h-16 text-lg rounded-2xl"
                onClick={() => setGender("woman")}
              >
                Woman
              </Button>
              <Button
                size="lg"
                variant={gender === "man" ? "default" : "outline"}
                className="w-full h-16 text-lg rounded-2xl"
                onClick={() => setGender("man")}
              >
                Man
              </Button>
              <Button
                size="lg"
                variant={gender === "more" ? "default" : "outline"}
                className="w-full h-16 text-lg rounded-2xl"
                onClick={() => setGender("more")}
              >
                More options
              </Button>
            </div>
          </div>
        )}

        {step === 2 && (
          <div className="text-center">
            <h1 className="text-4xl font-black mb-4">I am interested in</h1>
            <p className="text-gray-600 mb-10">Select all that apply</p>
            <div className="space-y-4">
              {["Women", "Men", "Everyone"].map((option) => (
                <Button
                  key={option}
                  size="lg"
                  variant={interestedIn.includes(option) ? "default" : "outline"}
                  className="w-full h-16 text-lg rounded-2xl"
                  onClick={() => setInterestedIn(option)}
                >
                  {option}
                </Button>
              ))}
            </div>
          </div>
        )}

        {step === 3 && (
          <div>
            <h1 className="text-4xl font-black text-center mb-8">Tell us about you</h1>
            <div className="space-y-6">
              <input
                type="text"
                placeholder="Your name"
                value={name}
                onChange={(e) => setName(e.target.value)}
                className="w-full h-14 px-5 rounded-2xl border border-gray-300 text-lg"
              />
              <input
                type="date"
                value={birthday}
                onChange={(e) => setBirthday(e.target.value)}
                className="w-full h-14 px-5 rounded-2xl border border-gray-300 text-lg"
              />
            </div>
          </div>
        )}

        {step === 4 && (
          <div className="text-center">
            <h1 className="text-4xl font-black mb-6">Add your best photos</h1>
            <p className="text-gray-600 mb-8">Profiles with 6 photos get 10× more matches</p>

            <div className="grid grid-cols-3 gap-4">
              {[0, 1, 2, 3, 4,5].map((i) => (
                <div
                  key={i}
                  className="aspect-square bg-gray-100 rounded-2xl border-2 border-dashed border-gray-300 flex items-center justify-center relative overflow-hidden"
                >
                  {photos[i] ? (
                    <img src={photos[i]} className="w-full h-full object-cover" />
                  ) : (
                    <Camera className="w-10 h-10 text-gray-400" />
                  )}
                  {photos[i] && (
                    <button className="absolute top-2 right-2 bg-black/50 p-1 rounded-full">
                      <X className="w-4 h-4 text-white" />
                    </button>
                  )}
                </div>
              ))}
            </div>
          </div>
        )}

        {step === 5 && (
          <div className="text-center py-20">
            <h1 className="text-5xl font-black mb-6">You're all set!</h1>
            <p className="text-xl text-gray-600 mb-12">Start swiping and find your spark</p>
            <Button
              size="lg"
              className="w-full max-w-xs h-16 text-xl font-bold rounded-full bg-gradient-to-r from-purple-600 to-pink-600"
            >
              Start Swiping
            </Button>
          </div>
        )}
      </div>

      {/* Navigation Buttons */}
      <div className="px-8 pb-8 flex justify-between">
        {step > 1 && (
          <Button variant="ghost" size="lg" onClick={back}>
            <ChevronLeft className="w-6 h-6 mr-2" />
            Back
          </Button>
        )}
        {step < totalSteps && (
          <Button
          size="lg"
          className="ml-auto bg-purple-600 hover:bg-purple-700"
          onClick={next}
          disabled={
            (step === 1 && !gender) ||
            (step === 2 && !interestedIn) ||
            (step === 3 && (!name || !birthday))
          }
        >
          Continue
          <ChevronRight className="w-6 h-6 ml-2" />
        </Button>
        )}
         </div>
    </div>
  )
}