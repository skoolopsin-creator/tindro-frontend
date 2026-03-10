import Link from "next/link"
import { Home, Heart, MessageCircle, User, Compass } from "lucide-react"

export default function BottomNav({ active = "home" }) {
  const icons = [
    { name: "home", path: "/home", icon: Home, label: "Home" },
    { name: "discover", path: "/discover", icon: Compass, label: "Discover" },
    { name: "matches", path: "/matches", icon: Heart, label: "Matches" },
    { name: "messages", path: "/messages", icon: MessageCircle, label: "Messages" },
    { name: "profile", path: "/profile", icon: User, label: "Profile" },
  ]

  return (
    <nav className="h-20 bg-white border-t shadow-md flex justify-around items-center rounded">
      {icons.map(({ name, path, icon: Icon, label }) => {
        const isActive = active === name

        return (
          <Link
            key={name}
            href={path}
            className={`flex flex-col items-center gap-1 pt-2 transition-all ${
              isActive ? "text-purple-600 scale-110" : "text-gray-400"
            }`}
          >
            <Icon className="w-7 h-7" strokeWidth={isActive ? 2.5 : 2} />
            <span className="text-xs font-medium">{label}</span>
          </Link>
        )
      })}
    </nav>
  )
}
