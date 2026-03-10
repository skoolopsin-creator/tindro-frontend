"use client"
import { useState, useRef } from "react"
import { Mic, Square } from "lucide-react"

export default function VoiceRecorder({ onSendAudio }: { onSendAudio: (file: Blob)=>void }) {
  const [recording, setRecording] = useState(false)
  const mediaRecorderRef = useRef<MediaRecorder | null>(null)
  const chunksRef = useRef<BlobPart[]>([])

  const startRecording = async () => {
    try {
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true })
      const mediaRecorder = new MediaRecorder(stream)

      mediaRecorderRef.current = mediaRecorder
      chunksRef.current = []

      mediaRecorder.ondataavailable = (e) => chunksRef.current.push(e.data)

      mediaRecorder.onstop = () => {
        const audioBlob = new Blob(chunksRef.current, { type: "audio/webm" })
        onSendAudio(audioBlob)         // <- send to chat / upload
      }

      mediaRecorder.start()
      setRecording(true)
    } catch (err) {
      alert("Microphone permission blocked")
    }
  }

  const stopRecording = () => {
    mediaRecorderRef.current?.stop()
    mediaRecorderRef.current?.stream.getTracks().forEach(t => t.stop())
    setRecording(false)
  }

  return (
    <button
      onClick={recording ? stopRecording : startRecording}
      className={`rounded-full w-10 h-10 flex items-center justify-center ${
        recording ? "bg-red-500" : "bg-pink-500"
      }`}
    >
      {recording ? <Square className="w-5 h-5 text-white" /> : <Mic className="w-5 h-5 text-white" />}
    </button>
  )
}
