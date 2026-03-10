// src/app/(auth)/signup/layout.tsx
import { ReactNode } from "react"

export default function SignupLayout({ children }: { children: ReactNode }) {
  return (
    <div className="min-h-screen bg-gradient-to-br from-purple-50 via-pink-50 to-rose-50 flex items-center justify-center p-6">
      {/* iPhone Frame */}
      <div className="relative w-[390px] h-[754px]  shadow-2xl overflow-hidden">
       
        <div className="absolute inset-0 pt-2 pb-2 px-2">
          <div className="h-full bg-white rounded-[12px] overflow-hidden">
           

            {/* Content */}
            <div className="h-full overflow-y-auto pb-10">
              {children}
            </div>
          </div>
        </div>
      </div>
    </div>
  )
}