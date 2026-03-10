"use client"
import { useState, useRef, useEffect } from "react"
import { Mic, Lock, Square } from "lucide-react"

export default function WhatsAppMic({ onSend }: { onSend:(audio:Blob)=>void }) {
  const [recording, setRecording] = useState(false)
  const [locked, setLocked] = useState(false)
  const [timer, setTimer] = useState(0)
  const [waveValue, setWaveValue] = useState(1)

  const mediaRecorderRef = useRef<MediaRecorder|null>(null)
  const chunksRef = useRef<BlobPart[]>([])
  const timerRef = useRef<ReturnType<typeof setInterval> | null>(null)

  // For slide directions
  const startPos = useRef<{x:number,y:number}>({x:0,y:0})

  // ---------- WAVE ANIMATION ----------
  useEffect(() => {
    if (!recording) return
    const int = setInterval(()=>{
      setWaveValue(Math.random()*1.5 + 0.5)
    }, 120)
    return ()=>clearInterval(int)
  }, [recording])


  const startTimer = () => {
    setTimer(0)
    timerRef.current = setInterval(() => setTimer(t=>t+1), 1000)
  }

  const stopTimer = () => {
    if (timerRef.current) clearInterval(timerRef.current)
  }

  const startRecording = async () => {
    setLocked(false)

    const stream = await navigator.mediaDevices.getUserMedia({ audio:true })
    const recorder = new MediaRecorder(stream)

    mediaRecorderRef.current = recorder
    chunksRef.current = []

    recorder.ondataavailable = e => chunksRef.current.push(e.data)

    recorder.onstop = () => {
      stream.getTracks().forEach(t=>t.stop())
      stopTimer()

      if (!locked) return   // locked handles its own stop

      const blob = new Blob(chunksRef.current,{type:"audio/webm"})
      onSend(blob)
    }

    recorder.start()
    setRecording(true)
    startTimer()
  }

  const stopRecording = () => {
    setRecording(false)
    mediaRecorderRef.current?.stop()
  }

  // ---------- TOUCH HANDLERS ----------
  const handleStart = (e:any) => {
    const touch = e.touches?.[0]
    startPos.current = { x: touch?.clientX || 0, y: touch?.clientY || 0 }
    startRecording()
  }

  const handleMove = (e:any) => {
    if(!recording) return
    const touch = e.touches?.[0]
    if(!touch) return

    const dx = touch.clientX - startPos.current.x
    const dy = touch.clientY - startPos.current.y

    // Slide left to cancel
    if (dx < -80 && !locked) {
      stopRecording()
    }

    // Slide UP to lock
    if (dy < -100 && !locked) {
      setLocked(true)
    }
  }

  const formatTime = (t:number)=>{
    const m = Math.floor(t/60)
    const s = t%60
    return `${m}:${s.toString().padStart(2,"0")}`
  }


  return (
    <div className="relative flex items-center gap-2">

      {/* ---------- STATUS UI ---------- */}
      {recording && (
        <div className="flex items-center gap-1 bg-gray-100 px-0 py-2 rounded-full">
          
          {/* Waveform */}
          <div className="flex gap-[3px] items-end h-4">
            {Array.from({length:10}).map((_,i)=>(
              <span key={i} className="w-[3px] bg-red-500 rounded-full"
                style={{height:`${Math.random()*10*waveValue + 5}px`}} />
            ))}
          </div>

          {/* Timer */}
          <span className="text-sm text-red-500 font-semibold">
            {formatTime(timer)}
          </span>

          {/* Lock indicator */}
          {locked && (
            <span className="flex gap-1 text-green-600 text-sm font-semibold">
              <Lock size={16}/> Locked
            </span>
          )}
        </div>
      )}

      {/* ---------- MIC BUTTON ---------- */}
     <button
  className={`rounded-full w-12 h-12 flex items-center justify-center transition 
    ${recording ? "bg-red-500" : "bg-pink-500"}`}
  
  onTouchStart={handleStart}
  onTouchMove={handleMove}
  onTouchEnd={() => { if(!locked) stopRecording() }}

  onMouseDown={handleStart}
  onMouseMove={handleMove}
  onMouseUp={() => { if(!locked) stopRecording() }}
>

        {recording ? <Square className="w-6 h-6 text-white"/> : <Mic className="w-6 h-6 text-white" />}
      </button>
    </div>
  )
}
