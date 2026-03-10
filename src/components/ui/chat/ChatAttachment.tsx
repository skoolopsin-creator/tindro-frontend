"use client";
import { useState, useRef, useEffect } from "react";
import { Paperclip, X, Send, Image } from "lucide-react";
import { createPortal } from "react-dom";

export default function ChatAttachment() {
  const [open, setOpen] = useState(false);
  const [previewOpen, setPreviewOpen] = useState(false);
  const [file, setFile] = useState<File | null>(null);
  const [previewUrl, setPreviewUrl] = useState("");
  const [mounted, setMounted] = useState(false);

  const imageInput = useRef<HTMLInputElement | null>(null);
  const openFilePicker = () => imageInput.current?.click();

  useEffect(() => {
    setMounted(true); // needed for Next.js SSR
  }, []);

  const handleFileChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const f = e.target.files?.[0];
    if (!f) return;

    setFile(f);
    setPreviewUrl(URL.createObjectURL(f));
    setPreviewOpen(true);
    setOpen(false);
  };

  const handleSend = () => {
    console.log("Sending:", file);
    URL.revokeObjectURL(previewUrl);
    setPreviewOpen(false);
  };

  const fileSize = file ? (file.size / 1024 / 1024).toFixed(2) + " MB" : "";

  return (
    <>
      {/* 📎 Button */}
      <Paperclip
        className="text-gray-500 w-5 h-5 cursor-pointer"
        onClick={() => setOpen(true)}
      />

      {/* Hidden Picker */}
      <input
        ref={imageInput}
        type="file"
        accept="image/*,application/pdf"
        className="hidden"
        onChange={handleFileChange}
      />

      {/* Bottom Sheet */}
      {open && (
        <div className="fixed inset-0 bg-black/40 flex justify-center items-end z-[9999]">
          <div className="bg-white w-full max-w-md rounded-t-3xl p-6">
            <p className="text-center text-gray-500 mb-3">Share</p>

            <div
              className="flex flex-col items-center cursor-pointer"
              onClick={openFilePicker}
            >
              <div className="w-14 h-14 rounded-full bg-blue-100 flex items-center justify-center mb-1">
                <Image className="text-blue-600" />
              </div>
              <span className="text-sm">Gallery</span>
            </div>

            <button
              onClick={() => setOpen(false)}
              className="mt-6 w-full py-3 rounded-full bg-gray-500 font-medium"
            >
              Cancel
            </button>
          </div>
        </div>
      )}

      {/* 📄 Preview Portal */}
      {mounted &&
        previewOpen &&
        file &&
        createPortal(
          <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-[10000]">
            <div className="bg-white rounded-2xl w-[20%] max-w-md max-h-[90vh] p-4 shadow-xl flex flex-col">

              {/* Header */}
              <div className="flex justify-between items-center mb-2">
                <p className="font-semibold">Preview</p>
                <X
                  className="w-6 h-6 cursor-pointer text-gray-900"
                  onClick={() => setPreviewOpen(false)}
                />
              </div>

              {/* Preview Area */}
              <div className="flex-1 border rounded-xl bg-gray-100 flex items-center justify-center overflow-hidden">
                {file.type.startsWith("image/") && (
                  <img
                    src={previewUrl}
                    className="max-h-[300px] object-contain"
                  />
                )}

                {file.type === "image/*" && (
                  <iframe src={previewUrl} className="w-full h-[300px]" />
                )}

                {
                  !file.type.includes("image") && (
                    <div className="p-6 text-gray-500">
                      No Preview Available
                    </div>
                  )}
              </div>

              {/* Info */}
              <div className="mt-3 text-sm text-gray-600">
                <p className="font-semibold truncate">{file.name}</p>
                <p>{fileSize}</p>
              </div>

              {/* Buttons */}
              <div className="flex gap-3 mt-4">
                <button
                  className="flex-1 py-3 rounded-full bg-gray-200 font-medium"
                  onClick={() => setPreviewOpen(false)}
                >
                  Cancel
                </button>

                <button
                  className="flex-1 py-3 rounded-full bg-green-600 text-white font-bold flex items-center justify-center gap-2"
                  onClick={handleSend}
                >
                  <Send size={18} />
                  Send
                </button>
              </div>
            </div>
          </div>,
          document.body
        )}
    </>
  );
}
