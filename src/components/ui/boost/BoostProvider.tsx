"use client";

import { createContext, useContext, useState, useEffect } from "react";

type BoostContextType = {
  isBoosting: boolean;
  timeLeft: number;
  startBoost: (minutes?: number) => void;
  endBoost: () => void;
};

const BoostContext = createContext<BoostContextType | null>(null);

export const BoostProvider = ({ children }: any) => {
  const [isBoosting, setBoosting] = useState(false);
  const [timeLeft, setTimeLeft] = useState(0);

  // Restore boost on refresh
  useEffect(() => {
    const storedEnd = localStorage.getItem("boost_end_time");

    if (!storedEnd) return;

    const endTime = Number(storedEnd);
    const now = Date.now();

    if (now < endTime) {
      setBoosting(true);
      setTimeLeft(Math.floor((endTime - now) / 1000));
    } else {
      localStorage.removeItem("boost_end_time");
    }
  }, []);

  // Countdown
  useEffect(() => {
    if (!isBoosting || timeLeft <= 0) return;

    const interval = setInterval(() => {
      setTimeLeft((t) => {
        if (t <= 1) {
          endBoost();
          return 0;
        }
        return t - 1;
      });
    }, 1000);

    return () => clearInterval(interval);
  }, [isBoosting, timeLeft]);

  const startBoost = (minutes: number = 30) => {
    const endTime = Date.now() + minutes * 60 * 1000;

    localStorage.setItem("boost_end_time", String(endTime));

    setBoosting(true);
    setTimeLeft(minutes * 60);
  };

  const endBoost = () => {
    setBoosting(false);
    setTimeLeft(0);
    localStorage.removeItem("boost_end_time");
  };

  return (
    <BoostContext.Provider value={{ isBoosting, timeLeft, startBoost, endBoost }}>
      {children}
    </BoostContext.Provider>
  );
};

export const useBoost = () => useContext(BoostContext)!;
