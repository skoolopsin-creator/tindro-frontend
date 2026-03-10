"use client";
import { useState } from "react";
import { ChevronLeft } from "lucide-react";
import { useRouter } from "next/navigation";

export default function PrivacyPage() {
  const [showProfile, setShowProfile] = useState(true);
  const [showOnlineStatus, setShowOnlineStatus] = useState(true);
  const [readReceipts, setReadReceipts] = useState(false);
  const [allowMessages, setAllowMessages] = useState(true);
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
        <h1 className="text-2xl font-bold mx-auto">Privacy</h1>
      </div>

      {/* Section */}
      <p className="mt-6 text-gray-500 font-semibold">Privacy Controls</p>

      <div className="mt-4 space-y-3">

        <ToggleItem
          title="Profile Visibility"
          sub="Allow others to see your profile"
          enabled={showProfile}
          onToggle={() => setShowProfile(!showProfile)}
        />

        <ToggleItem
          title="Online Status"
          sub="Show when you are active"
          enabled={showOnlineStatus}
          onToggle={() => setShowOnlineStatus(!showOnlineStatus)}
        />
          <ToggleItem
          title="Ghost Mode"
          sub="Your matches won’t see your location."
          enabled={showOnlineStatus}
          onToggle={() => setShowOnlineStatus(!showOnlineStatus)}
        />
        <ToggleItem
          title="Read Receipts"
          sub="Let others see when you read messages"
          enabled={readReceipts}
          onToggle={() => setReadReceipts(!readReceipts)}
        />

        <ToggleItem
          title="Allow Messages"
          sub="Allow people to message you"
          enabled={allowMessages}
          onToggle={() => setAllowMessages(!allowMessages)}
        />
      </div>

      {/* Policies */}
      <p className="mt-8 text-gray-500 font-semibold">Legal</p>

      <div className="mt-3 space-y-3">
        <LinkItem title="Privacy Policy" />
        <LinkItem title="Data & Permissions" />
        <LinkItem title="Blocked Accounts" />
      </div>

      {/* Delete */}
      <p className="text-red-500 font-bold text-center mt-10">
        Delete Account
      </p>

      <p className="text-center text-gray-400 text-sm mt-3">
        Manage what data you share with us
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
        {sub && <p className="text-gray-300 text-sm">{sub}</p>}
      </div>

      {/* Toggle */}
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

function LinkItem({ title }: { title: string }) {
  return (
    <div className="bg-white rounded-2xl shadow p-4 flex justify-between items-center">
      <p className="font-semibold">{title}</p>
      <span className="text-gray-400 text-xl">›</span>
    </div>
  );
}
