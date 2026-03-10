"use client";

import { useBoost } from "./BoostProvider";

export default function BoostBanner() {
  const { isBoosting, timeLeft } = useBoost();

  if (!isBoosting) return null;

  const mins = Math.floor(timeLeft / 60);
  const secs = timeLeft % 60;

  return (
    <div className="rounded-full shadow-xl text-sm font-semibold z-[999]">
      <span>{mins}:{secs.toString().padStart(2, "0")}</span>
    </div>
  );
}
