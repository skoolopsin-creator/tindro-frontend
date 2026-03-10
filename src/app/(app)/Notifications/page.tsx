"use client";

import { useState } from "react";
import { useRouter } from "next/navigation";
import {
  ArrowLeft,
  Heart,
  MessageCircle,
  CheckCircle,
  BellDot,
  MessageSquareText,
  Camera,
} from "lucide-react";

const notifications = [
  {
    type: "like",
    text: "Halima liked your profile ❤️",
    time: "2m ago",
    img: "https://randomuser.me/api/portraits/women/44.jpg",
    unread: true,
  },
  {
    type: "match",
    text: "You matched with Vanessa 🎉",
    time: "10m ago",
    img: "https://randomuser.me/api/portraits/women/65.jpg",
    unread: true,
  },
  {
    type: "message",
    text: "James sent you a message",
    time: "1h ago",
    img: "https://randomuser.me/api/portraits/men/33.jpg",
    unread: true,
  },
  {
    type: "story",
    text: "Clara mentioned you in her story",
    time: "2h ago",
    img: "https://randomuser.me/api/portraits/women/32.jpg",
    unread: false,
  },
  {
    type: "post",
    text: "Leo reacted to your post 🔥",
    time: "Yesterday",
    img: "https://randomuser.me/api/portraits/men/42.jpg",
    unread: false,
  },
  {
    type: "comment",
    text: "Sophia commented on your post 💬",
    time: "2 days ago",
    img: "https://randomuser.me/api/portraits/women/33.jpg",
    unread: false,
  },
];

export default function NotificationsPage() {
  const [tab, setTab] = useState<"all" | "likes" | "matches">("all");
const router = useRouter();
  const filtered =
    tab === "likes"
      ? notifications.filter((n) => n.type === "like")
      : tab === "matches"
      ? notifications.filter((n) => n.type === "match")
      : notifications;

  return (
    <div className="min-h-screen bg-white">

      {/* Header */}
      <div className="flex items-center gap-4 px-5 pt-6 pb-4">
        <button
         onClick={() => router.back()}  className="w-10 h-10 rounded-full border flex items-center justify-center">
          <ArrowLeft />
        </button>
        <h1 className="text-2xl font-bold mx-auto">Notifications</h1>
      </div>

      {/* Tabs */}
      <div className="px-5">
        <div className="bg-gray-100 p-1 rounded-full flex gap-2">
          <button
            onClick={() => setTab("all")}
            className={`flex-1 py-2 text-sm font-semibold rounded-full ${
              tab === "all" ? "bg-white shadow" : "text-gray-500"
            }`}
          >
            All
          </button>

          <button
            onClick={() => setTab("likes")}
            className={`flex-1 py-2 text-sm font-semibold rounded-full ${
              tab === "likes" ? "bg-white shadow" : "text-gray-500"
            }`}
          >
            Likes
          </button>

          <button
            onClick={() => setTab("matches")}
            className={`flex-1 py-2 text-sm font-semibold rounded-full ${
              tab === "matches" ? "bg-white shadow" : "text-gray-500"
            }`}
          >
            Matches
          </button>
        </div>
      </div>

      {/* List */}
      <div className="mt-4 px-4 space-y-3 pb-10">
        {filtered.map((n, i) => (
          <div
            key={i}
            className="flex items-center gap-3 bg-gray-100 rounded-2xl p-3 relative"
          >
            <img
              src={n.img}
              className="w-14 h-14 rounded-2xl object-cover"
            />

            <div className="flex-1">
              <p className="font-semibold">{n.text}</p>
              <span className="text-xs text-gray-500">{n.time}</span>
            </div>

            {/* Icons */}
            {n.type === "like" && <Heart className="text-pink-500" />}
            {n.type === "match" && <CheckCircle className="text-green-500" />}
            {n.type === "message" && <MessageCircle className="text-blue-500" />}
            {n.type === "story" && <Camera className="text-purple-500" />}
            {n.type === "post" && <BellDot className="text-orange-500" />}
            {n.type === "comment" && (
              <MessageSquareText className="text-indigo-500" />
            )}

            {/* Unread Dot */}
            {n.unread && (
              <span className="absolute top-2 right-2 w-3 h-3 bg-pink-500 rounded-full" />
            )}
          </div>
        ))}
      </div>
    </div>
  );
}
