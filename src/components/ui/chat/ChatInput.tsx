"use client";


import ChatAttachment from "./ChatAttachment"
import WhatsAppMic from "./WhatsAppMic";
import { useState } from "react"
interface ChatInputProps {
  value: string;
  onChange: (e: React.ChangeEvent<HTMLInputElement>) => void;
  onSend: () => void;
}

export default function ChatInput({
  value,
  onChange,
  onSend,
  
}: ChatInputProps) {
    const [message, setMessage] = useState("")

  const handleSend = () => {
    if (!message.trim()) return
    console.log("send:", message)
    setMessage("")
  }
  return (
    <div className="relative w-78 sm:w-94 h-14 bg-white/90 backdrop-blur-md rounded-full shadow-2xl flex items-center px-3 gap-3">
      
      <ChatAttachment />

     
      <input
        className="flex-1 bg-transparent outline-none text-gray-700 placeholder-gray-400"
        placeholder="Message"
        value={value}
        onChange={onChange}
      />

     
    
<WhatsAppMic onSend={(audio)=>{
  console.log("Voice message:", audio)
  // upload → send in chat
}} />


    </div>
  );
}
