"use client";
import { useState } from "react";
import { ChevronLeft } from "lucide-react";
import { useRouter } from "next/navigation";
export default function NotificationsPage() {
  const [pushEnabled, setPushEnabled] = useState(true);
  const [matchesEnabled, setMatchesEnabled] = useState(true);
  const [messagesEnabled, setMessagesEnabled] = useState(true);
  const [appUpdatesEnabled, setAppUpdatesEnabled] = useState(false);
const router = useRouter();
  return (
    <div className="min-h-screen bg-white px-5 py-6">

      {/* Header */}
      <div className="flex items-center gap-4">
        <button 
         onClick={() => router.back()}
        className="w-10 h-10 rounded-full border flex items-center justify-center">
          <ChevronLeft/>
        </button>
        <h1 className="text-2xl font-bold mx-auto">Notifications</h1>
      </div>

      <p className="mt-6 text-gray-500 font-semibold">Push Notifications</p>

      <div className="mt-4 space-y-3">

        <ToggleItem
          title="Enable Notifications"
          sub="Receive alerts about important activity"
          enabled={pushEnabled}
          onToggle={() => setPushEnabled(!pushEnabled)}
        />

        <ToggleItem
          title="Matches"
          sub="When someone matches with you"
          enabled={matchesEnabled}
          onToggle={() => setMatchesEnabled(!matchesEnabled)}
        />

        <ToggleItem
          title="Messages"
          sub="When someone sends you a message"
          enabled={messagesEnabled}
          onToggle={() => setMessagesEnabled(!messagesEnabled)}
        />

        <ToggleItem
          title="App Updates"
          sub="News, tips and feature updates"
          enabled={appUpdatesEnabled}
          onToggle={() => setAppUpdatesEnabled(!appUpdatesEnabled)}
        />
      </div>

      <p className="text-center text-gray-400 text-sm mt-10">
        Customize what notifications you want to receive
      </p>
    </div>
  );
}

type ToggleProps = {
  title: string;
  sub?: string;
  enabled: boolean;
  onToggle: () => void;
};

function ToggleItem({ title, sub, enabled, onToggle }: ToggleProps) {
  return (
    <div className="bg-white rounded-2xl shadow p-4 flex justify-between items-center">
      <div>
        <p className="font-semibold">{title}</p>
        {sub && <p className="text-gray-400 text-sm">{sub}</p>}
      </div>

      {/* Toggle Button */}
      <button
        onClick={onToggle}
        className={`w-12 h-6 rounded-full p-1 transition ${
          enabled ? "bg-pink-500" : "bg-gray-300"
        }`}
      >
        <div
          className={`w-4 h-4 bg-white rounded-full transition ${
            enabled ? "translate-x-6" : ""
          }`}
        />
      </button>
    </div>
  );
}
