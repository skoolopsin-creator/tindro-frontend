// src/app/(app)/pricing/page.tsx
"use client";

import {
  Check,
  Crown,
  Sparkles,
  X,
  ChevronLeft,
  ChevronRight,
} from "lucide-react";
import { Button } from "@/components/ui/button";
import Link from "next/link";
import { useState, useCallback, useRef } from "react";

interface Plan {
  name: string;
  price: string;
  perMonth: string;
  sixMonthPrice: string;
  sixMonthPer: string;
  save: string;
  popular: boolean;
  badge?: string;
  features: string[];
}

const plans: Plan[] = [
  {
    name: "TINDRO+",
    price: "₹499",
    perMonth: "₹499/month",
    sixMonthPrice: "₹1,999",
    sixMonthPer: "₹333/month",
    save: "Save 33%",
    popular: false,
    features: [
      "Unlimited Likes",
      "See Who Likes You",
      "5 Super Likes per week",
      "1 Boost per month",
      "1 Permanent Post per month",
      "View other's Story",
    ],
  },
  {
    name: "TINDRO Gold",
    price: "₹799",
    perMonth: "₹799/month",
    sixMonthPrice: "₹1,499",
    sixMonthPer: "₹249/month",
    save: "Save 70%",
    popular: true,
    badge: "MOST POPULAR IN INDIA",
    features: [
      "Everything in TINDRO+",
      "1 Permanent Post per week",
      "Unlimited Daily Stories",
      "See who viewed your Story",
      "4 Boosts per month",
      "Gold Crown Badge",
    ],
  },
];

export default function Pricing() {
  const [index, setIndex] = useState(0);
  const touchStart = useRef<number | null>(null);
  const touchEnd = useRef<number | null>(null);

  const next = useCallback(() => {
    setIndex((i) => (i + 1) % plans.length);
  }, []);

  const prev = useCallback(() => {
    setIndex((i) => (i - 1 + plans.length) % plans.length);
  }, []);

  // Touch Handlers
  const onTouchStart = (e: React.TouchEvent) => {
    touchStart.current = e.targetTouches[0].clientX;
  };

  const onTouchMove = (e: React.TouchEvent) => {
    touchEnd.current = e.targetTouches[0].clientX;
  };

  const onTouchEnd = () => {
    if (!touchStart.current || !touchEnd.current) return;

    const distance = touchStart.current - touchEnd.current;

    if (distance > 50 && index < plans.length - 1) next(); // left swipe
    if (distance < -50 && index > 0) prev(); // right swipe

    touchStart.current = null;
    touchEnd.current = null;
  };

  return (
    <main className="flex-1 bg-gradient-to-b from-red-50 to-pink-50 overflow-hidden">
      {/* Header */}
      <header className="relative z-10 p-2 flex items-center justify-between">
        <Link href="/profile">
          <X className="w-7 h-7 text-gray-800" />
        </Link>

        <h1 className="text-3xl font-black text-red-600">TINDRO Gold</h1>

        <div className="w-7" />
      </header>

      {/* Intro */}
      <section className="text-center px-6 mb-8">
        <div className="text-2xl mb-4">🔥</div>
        <h2 className="text-4xl font-black mb-1">India ka Apna Dating App</h2>
        <p className="text-lg text-gray-700">
          Post karo • Story lagao • Match karo
        </p>
      </section>

      {/* Cards */}
      <section
        className="relative px-2"
        onTouchStart={onTouchStart}
        onTouchMove={onTouchMove}
        onTouchEnd={onTouchEnd}
      >
        <div className="overflow-hidden rounded-3xl">
          <div
            className="flex transition-transform duration-500 ease-out"
            style={{ transform: `translateX(-${index * 100}%)` }}
          >
            {plans.map((plan) => (
              <div key={plan.name} className="w-full flex-shrink-0 px-2">
                <div
                  className={`relative rounded-3xl overflow-hidden shadow-2xl min-h-[650px] ${
                    plan.popular ? "ring-4 ring-yellow-400" : ""
                  }`}
                >
                  {/* Popular Badge */}
                  {plan.popular && plan.badge && (
                    <div
                      className="
                        absolute -top-6 left-1/2 -translate-x-1/2
                        bg-gradient-to-r from-yellow-400 to-orange-500 
                        text-black font-extrabold text-xs tracking-wide
                        px-6 py-2 rounded-full 
                        shadow-xl z-30
                      "
                    >
                      {plan.badge}
                    </div>
                  )}

                  {/* Header */}
                  <div
                    className={`p-8 text-white ${
                      plan.popular
                        ? "bg-gradient-to-br from-yellow-400 via-orange-500 to-red-500"
                        : "bg-gradient-to-br from-red-500 to-pink-600"
                    }`}
                  >
                    <div className="flex items-center gap-3 mb-4">
                      {plan.popular ? (
                        <Crown className="w-9 h-9" />
                      ) : (
                        <Sparkles className="w-8 h-8" />
                      )}
                      <h3 className="text-3xl font-black">{plan.name}</h3>
                    </div>

                    <div className="text-5xl font-black">{plan.price}</div>
                    <div className="text-xl opacity-90">{plan.perMonth}</div>

                    {/* 6 Month Offer */}
                    <div className="mt-6 bg-white/20 backdrop-blur rounded-2xl p-4 text-center">
                      <div className="text-3xl font-black">
                        {plan.sixMonthPrice}
                      </div>
                      <div className="text-lg">
                        {plan.sixMonthPer} • {plan.save}
                      </div>
                    </div>
                  </div>

                  {/* Features */}
                  <div className="bg-white p-6 space-y-4">
                    {plan.features.map((f) => (
                      <div key={f} className="flex items-center gap-4">
                        <Check className="w-6 h-6 text-green-500" />
                        <span className="font-medium text-gray-800">{f}</span>
                      </div>
                    ))}

                    <Button
                      size="lg"
                      className="w-full h-14 rounded-full font-bold text-lg shadow-xl mt-4"
                      variant={plan.popular ? "default" : "outline"}
                    >
                      {plan.popular ? "Get 70% OFF Now" : "Choose Plan"}
                    </Button>
                  </div>
                </div>
              </div>
            ))}
          </div>
        </div>

        {/* Left Arrow */}
        {index > 0 && (
          <button
            onClick={prev}
            className="absolute left-0 top-1/2 -translate-y-1/2 bg-white/90 backdrop-blur w-12 h-12 rounded-full shadow-xl flex items-center justify-center hover:scale-110 transition"
          >
            <ChevronLeft className="w-8 h-8 text-gray-800" />
          </button>
        )}

        {/* Right Arrow */}
        {index < plans.length - 1 && (
          <button
            onClick={next}
            className="absolute right-0 top-1/2 -translate-y-1/2 bg-white/90 backdrop-blur w-12 h-12 rounded-full shadow-xl flex items-center justify-center hover:scale-110 transition"
          >
            <ChevronRight className="w-8 h-8 text-gray-800" />
          </button>
        )}

        {/* Dots */}
        <div className="flex justify-center gap-2 mt-8">
          {plans.map((_, i) => (
            <button
              key={i}
              onClick={() => setIndex(i)}
              className={`h-2 rounded-full transition-all duration-300 ${
                i === index ? "w-10 bg-red-600" : "w-2 bg-gray-300"
              }`}
            />
          ))}
        </div>
      </section>

      {/* Bottom Text */}
      <footer className="text-center px-8 mt-8">
        <p className="text-sm text-gray-600">
          First 5000 users get{" "}
          <span className="font-black text-red-600">Gold for Life at ₹999</span>
        </p>
      </footer>
    </main>
  );
}
