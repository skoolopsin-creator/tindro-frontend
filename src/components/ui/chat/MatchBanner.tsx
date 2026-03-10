"use client";

import { Button } from "@/components/ui/button";

interface MatchBannerProps {
  onSendMessage?: () => void;
}

export default function MatchBanner({ onSendMessage }: MatchBannerProps) {
  return (
    <div className="text-center py-15">
      <h1 className="text-3xl font-black">It's a Match!</h1>
      <p className="mt-3 opacity-90">You connected with Clara</p>

      <div className="flex justify-center gap-6 mt-6">
        <div className="w-20 h-20 rounded-full overflow-hidden ring-8 ring-white/40">
          <img src="https://randomuser.me/api/portraits/men/85.jpg" />
        </div>

        <div className="w-28 h-28 rounded-full overflow-hidden ring-8 ring-white">
          <img src="https://randomuser.me/api/portraits/women/44.jpg" />
        </div>
      </div>

      <Button
        className="mt-6 bg-white text-purple-600 hover:bg-gray-100 px-10"
        onClick={onSendMessage}
      >
        Send a Message
      </Button>

      <Button variant="ghost" className="mt-4 text-white/80">
        Keep Swiping
      </Button>
    </div>
  );
}
