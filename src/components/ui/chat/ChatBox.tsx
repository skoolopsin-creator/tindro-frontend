"use client";

import { useState } from "react";
import { Button } from "@/components/ui/button";

export default function ChatBox() {
  const [messages, setMessages] = useState([
    { text: "Hey there!", type: "received" },
    { text: "Hi 👋 what's up?", type: "sent" },
  ]);

  const [input, setInput] = useState("");

  const sendMessage = () => {
    if (!input.trim()) return;

    setMessages([...messages, { text: input, type: "sent" }]);
    setInput("");
  };

  return (
    <div className="bg-white shadow-xl rounded-2xl p-5 w-full max-w-md mx-auto">
      <h2 className="text-xl font-bold text-center mb-3">Chat Box</h2>

      <div className="bg-gray-100 h-50 rounded-lg p-4 overflow-y-auto space-y-3">
        {messages.map((msg, i) => (
          <div
            key={i}
            className={`max-w-[75%] px-4 py-2 rounded-xl text-sm
              ${
                msg.type === "sent"
                  ? "bg-purple-600 text-white ml-auto"
                  : "bg-gray-300 text-black mr-auto"
              }`}
          >
            {msg.text}
          </div>
        ))}
      </div>

      <div className="flex gap-2 mt-4">
        <input
          type="text"
          placeholder="Type a message..."
          className="flex-1 px-4 py-2 rounded-lg border outline-none"
          value={input}
          onChange={(e) => setInput(e.target.value)}
        />
        <Button onClick={sendMessage}>Send</Button>
      </div>
    </div>
  );
}
