"use client";

import { useState } from "react";
import { Button } from "@/components/ui/button";
import { Mic, Paperclip } from "lucide-react";

export default function ChatScreen() {
  const [messages, setMessages] = useState([
    { text: "Hi Nadia, Clara here! 👋", type: "received", time: "8:24 PM" },
    { text: "Hey Clara, Nice to meet you! 😊", type: "sent", time: "" },
    {
      text: "You too! Seems we have same things in common here",
      type: "received",
      time: "",
    },
    { text: "So what song are you currently listening to?", type: "sent", time: "9:00 PM" },
    {
      text: "Been listening to John Mayer’s new song, Last Train Home",
      type: "received",
      time: "",
    },
    { text: "So what song are you currently listening ?", type: "sent", time: "9:00 PM" },
    {
      text: "Been listening to John Mayer’s new song, Last Train Home",
      type: "received",
      time: "",
    },
  ]);

  const [input, setInput] = useState("");

  const sendMessage = () => {
    if (!input.trim()) return;

    setMessages([
      ...messages,
      { text: input, type: "sent", time: "" },
    ]);

    setInput("");
  };

  return (
  <div className="bg-[#3b0049] flex flex-col flex-1 min-h-0 py-8">

      
      {/* Chat Area */}
      <div className="flex-1 overflow-y-auto px-4 py-6 space-y-3">
        {messages.map((msg, i) => (
          <div key={i}>
            {msg.time && (
              <p className="text-center text-white/70 text-xs">{msg.time}</p>
            )}

            <div
              className={`max-w-[80%] px-4 py-3 rounded-2xl text-sm leading-relaxed
              ${
                msg.type === "sent"
                  ? "bg-pink-300 text-[#3b0049] ml-auto"
                  : "bg-purple-700 text-white mr-auto"
              }`}
            >
              {msg.text}
            </div>
          </div>
        ))}
      </div>

    
    </div>
  );
}
