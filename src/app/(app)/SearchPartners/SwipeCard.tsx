"use client";

import { motion, useMotionValue, useTransform } from "framer-motion";
import { forwardRef, useImperativeHandle } from "react";

export type SwipeRef = {
  swipeLeft: () => void;
  swipeRight: () => void;
  swipeUp: () => void;
};

const SwipeCard = forwardRef<SwipeRef, any>(({ user, onRemove }, ref) => {
  const x = useMotionValue(0);
  const rotate = useTransform(x, [-200, 200], [-15, 15]);

  useImperativeHandle(ref, () => ({
    swipeLeft: () => {
      x.set(-300);
      setTimeout(onRemove, 200);
    },
    swipeRight: () => {
      x.set(300);
      setTimeout(onRemove, 200);
    },
    swipeUp: () => {
      onRemove();
    },
  }));

  return (
    <motion.div
      drag="x"
      style={{ x, rotate }}
      dragConstraints={{ left: 0, right: 0 }}
      whileTap={{ scale: 0.98 }}
      onDragEnd={(e, info) => {
        if (info.offset.x > 120) onRemove();
        else if (info.offset.x < -120) onRemove();
        else x.set(0);
      }}
      className="absolute w-full"
    >
      <div className="relative bg-white rounded-3xl overflow-hidden mt-4">
        
        {/* IMAGE */}
        <img
          src={user.image}
          className="w-full h-[370px] object-cover rounded-3xl"
        />

        {/* Gradient bottom overlay */}
        <div className="absolute inset-0 bg-gradient-to-t from-black/80 via-black/20 to-transparent" />

        {/* Distance & Match */}
        <span className="absolute top-4 left-4 bg-white/80 px-3 py-1 rounded-full text-sm">
          {user.distance}
        </span>

        <span className="absolute top-4 right-4 bg-purple-700 text-white px-4 py-1 rounded-full text-sm">
          {user.match}
        </span>

        {/* NAME ON IMAGE BOTTOM */}
        <div className="absolute bottom-4 left-4 text-white">
          <h2 className="text-2xl font-bold">
            {user.name}, {user.age}
          </h2>
          <p className="text-sm opacity-90">{user.location}</p>
        </div>

      </div>
    </motion.div>
  );
});

SwipeCard.displayName = "SwipeCard";
export default SwipeCard;
