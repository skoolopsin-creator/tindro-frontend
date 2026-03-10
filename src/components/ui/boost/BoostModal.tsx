"use client";

import { useBoost } from "./BoostProvider";

export default function BoostModal({ open, onClose }: any) {
  const { startBoost } = useBoost();

  if (!open) return null;

  return (
    <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-[999]">
      <div className="bg-white rounded-3xl p-6 w-[90%] max-w-md text-center shadow-xl">
        <h2 className="text-2xl font-bold mb-2">Boost Your Profile 🚀</h2>
        <p className="text-gray-600 mb-4">
          Get 5x more visibility for the next 30 minutes
        </p>

        <ul className="text-sm text-gray-700 space-y-2 mb-4">
          <li>🔥 Appear on top of discovery</li>
          <li>⚡ More profile views</li>
          <li>❤️ Get likes faster</li>
        </ul>

        <button
          onClick={() => {
            startBoost(30);
            onClose();
          }}
          className="w-full bg-pink-600 text-white py-3 rounded-full font-bold shadow-lg"
        >
          Activate Boost
        </button>

        <button
          onClick={onClose}
          className="mt-3 w-full text-gray-500 font-medium"
        >
          Cancel
        </button>
      </div>
    </div>
  );
}
