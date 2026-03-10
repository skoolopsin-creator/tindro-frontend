import { Mic, Paperclip, Keyboard } from "lucide-react";

interface ChatInputBarProps {
  backgroundImage?: string;
  onFocusChat?: () => void;
}

export default function ChatInputBar({
  backgroundImage = "/transc.png",
  onFocusChat,
}: ChatInputBarProps) {
  return (
    <div className="relative flex items-center justify-center py-1 ">
      {/* Blurred Background */}
      <div className="absolute inset-0 -z-10 overflow-hidden">
        <img
          src={backgroundImage}
          alt=""
          className="h-full w-full object-cover blur-xl scale-110 opacity-70"
        />
        <div className="absolute inset-0 bg-black/20" />
      </div>

      {/* Main Wrapper */}
      <div className="relative">
        {/* Mic Button */}
        <div className="absolute top-[-28px] left-1/2 -translate-x-1/2 z-30">
          <button
            onClick={onFocusChat}
            className="w-14 h-14 rounded-full bg-pink-500 flex items-center justify-center shadow-2xl hover:bg-pink-600 transition active:scale-95"
            aria-label="Voice message"
          >
            <Mic size={24} className="text-white" />
          </button>
        </div>

        {/* Bar */}
        <div className="relative w-80 sm:w-86 h-14 bg-white/90 backdrop-blur-md rounded-full shadow-2xl overflow-hidden">
          <div
            className="absolute -top-6 left-1/2 -translate-x-1/2 w-24 h-24 bg-transparent rounded-full"
            style={{ boxShadow: "inset 0 12px 16px rgba(0,0,0,0.2)" }}
          />

          <div className="flex justify-between items-center px-6 h-full">
            <button
              onClick={onFocusChat}
              aria-label="Attach file"
              className="text-gray-700 hover:text-gray-900 transition"
            >
              <Paperclip size={22} />
            </button>

            <button
              onClick={onFocusChat}
              aria-label="Open keyboard"
              className="text-gray-700 hover:text-gray-900 transition"
            >
              <Keyboard size={22} />
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
