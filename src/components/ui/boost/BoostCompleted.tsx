"use client";

import { useBoost } from "./BoostProvider";
import { useEffect, useState } from "react";

export default function BoostCompleted() {
  const { isBoosting } = useBoost();
  const [show, setShow] = useState(false);

  useEffect(() => {
    const storedEnd = localStorage.getItem("boost_end_time");

    // show only when boost really ended,
    // not when refresh with no boost running
    if (!isBoosting && !storedEnd) {
      setShow(true);
    }
  }, [isBoosting]);

  if (!show) return null;

  return (
    <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-[999]">
      <div className="bg-white rounded-3xl p-6 w-[90%] max-w-md text-center">
        <h2 className="text-3xl font-bold mb-2">Boost Completed 🎉</h2>
        <p className="text-gray-600 mb-4">
          You reached 4x more users during your boost!
        </p>

        <button
          onClick={() => setShow(false)}
          className="w-full bg-pink-600 text-white py-3 rounded-full font-bold"
        >
          Awesome
        </button>
      </div>
    </div>
  );
}
