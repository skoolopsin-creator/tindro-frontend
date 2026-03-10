"use client";
import { useState } from "react";
import { Circle } from "lucide-react";

export default function VisibilityToggle() {
  const [visible, setVisible] = useState(true);

  return (
    <div className="flex gap-3 align-center justify-center">
      {/* Visible */}
      <button
        onClick={() => setVisible(true)}
        className={`flex h-8 w-24 items-center justify-center gap-2 rounded-full shadow-md transition
        ${visible ? "bg-green-100 text-green-600" : "bg-white/90 text-gray-400"}`}
      >
        <Circle
          className={`${visible ? "fill-green-500 text-green-500" : ""}`}
          size={14}
        />
        Visible
      </button>

      {/* Invisible */}
      <button
        onClick={() => setVisible(false)}
        className={`flex h-8 w-24 items-center justify-center gap-2 rounded-full shadow-md transition
        ${!visible ? "bg-gray-200 text-gray-600" : "bg-white/90 text-gray-400"}`}
      >
        <Circle
          className={`${!visible ? "fill-gray-500 text-gray-500" : ""}`}
          size={14}
        />
        Invisible
      </button>
    </div>
  );
}
