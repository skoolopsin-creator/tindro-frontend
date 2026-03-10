"use client"
import { ReactNode } from "react"
import BottomNav from "@/components/ui/bottom-nav"
import { usePathname } from "next/navigation"

function useActiveTab() {
  const pathname = usePathname()
  if (pathname.startsWith("/home")) return "home"
  if (pathname.startsWith("/discover")) return "discover"
  if (pathname.startsWith("/matches")) return "matches"
  if (pathname.startsWith("/messages")) return "messages"
  if (pathname.startsWith("/profile")) return "profile"
  return "discover"

 
}

export default function AppLayout({ children }: { children: ReactNode }) {
   const pathname = usePathname()
  const activeTab = useActiveTab()

  // 👇 Hide bottom nav for chat pages
  const hideBottom =
    pathname.includes("/chat") || pathname.startsWith("/messages/")

  return (
   
    <div className="min-h-screen bg-gradient-to-br from-purple-50 via-pink-50 to-rose-50 flex items-center justify-center p-4 md:p-8 overflow-hidden">
      <div className="relative w-[390px] h-[744px] shadow-2xl overflow-hidden">
        {/* Screen */}
        <div className="absolute inset-0 pt-2 pb-2 px-2">
          <div className="h-full bg-white rounded-[12px] overflow-hidden flex flex-col">
            {/* Main Content Area */}
            <div className="flex-1 overflow-y-auto pb-2 scrollbar-hide">
              {children}
            </div>

            {/* Bottom Navigation */}
            {!hideBottom && <BottomNav active={activeTab} />}

          </div>
        </div>
         
        
      </div>
    </div>
    
  )
}
