"use client";

import { ArrowLeft } from "lucide-react";
import { useState } from "react";
import MatchBanner from "@/components/ui/chat/MatchBanner";
import ChatInputBar from "@/components/ui/chat/ChatInputBar";
import ChatScreen from "@/components/ui/chat/ChatScreen";
import ChatInput from "@/components/ui/chat/ChatInput";
import { useRouter } from "next/navigation";
export default function Chat() {
  const [showChat, setShowChat] = useState(false);

  const startChat = () => setShowChat(true);
const [input, setInput] = useState("");
const router = useRouter();
const sendMessage = () => {
  if (!input.trim()) return;
  console.log("Send:", input);
  setInput("");
};

  return (
  <div className="flex flex-col h-screen bg-gradient-to-b from-purple-600 to-pink-600 text-white">
    
    {/* Header (Fixed) */}
    <div className="p-2 flex items-center gap-4 shrink-0 fixed mb-5">
      <ArrowLeft  onClick={() => router.back()} className="w-6 h-6" />
      <img
        src="https://randomuser.me/api/portraits/women/44.jpg"
        className="w-12 h-12 rounded-full ring-4 ring-white/30"
      />
      <div>
        <h2 className="font-bold text-lg">Clara</h2>
        <p className="text-sm opacity-80">Active now</p>
      </div>
    </div>

    {/* Body */}
    <div className="flex-1 min-h-0 flex flex-col">
      {showChat ? (
        <>
          {/* Chat Screen scrolls */}
          <ChatScreen />

          {/* Fixed Bottom Input */}
          <div className="fixed bottom-2 md:bottom-15">
<ChatInput
            value={input}
            onChange={(e) => setInput(e.target.value)}
            onSend={sendMessage}
         
          />


          </div>
          
        </>
      ) : (
        <>
          <MatchBanner onSendMessage={startChat} />

          <div className="flex flex-col items-center">
            <img src="/transc.png" className="rounded-full" />
            <div className="-mt-12">
              <ChatInputBar onFocusChat={startChat} />
            </div>
          </div>
        </>
      )}
    </div>
  </div>
);
}
