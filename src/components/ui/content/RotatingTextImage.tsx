"use client";

import { motion } from "framer-motion";
import { useEffect, useRef } from "react";

export default function RotatingTextImage({
  src,
  text = "",
}: {
  src: string;
  text?: string;
}) {
  const svgRef = useRef<SVGSVGElement>(null);
  const textPathRef = useRef<SVGTextPathElement>(null);

  // Clean text with trailing space for perfect join
  const fullText = text.trim() + " ";

  useEffect(() => {
    if (!svgRef.current || !textPathRef.current) return;

    const textPath = textPathRef.current;
    const path = document.getElementById("blobPath");

    if (!path) return;

    // Wait for fonts/layout to be ready
    const updateOffset = () => {
     
      const textLength = textPath.getComputedTextLength();

   

      // Exactly 2 repetitions for seamless loop
      textPath.textContent = fullText.repeat(2);

      // Animate from 0% to 50% (half way = one full cycle)
      textPath.innerHTML = `${fullText.repeat(2)}
        <animate
          attributeName="startOffset"
          values="0%;50%"
          dur="20s"
          repeatCount="indefinite"
        />`;
    };

    updateOffset();
  }, [fullText]);

  return (
    <motion.div
      initial={{ opacity: 0, scale: 0.9 }}
      animate={{ opacity: 1, scale: 1 }}
      exit={{ opacity: 0, scale: 0.9 }}
      transition={{ duration: 0.5, ease: "easeOut" }}
      className="relative flex items-center justify-center"
    >
      <svg ref={svgRef} viewBox="0 0 200 200" width="300" height="300" className="drop-shadow-2xl">
        {/* Filters */}
        <defs>
          <filter id="glow">
            <feGaussianBlur stdDeviation="6" result="blur" />
            <feMerge>
              <feMergeNode in="blur" />
              <feMergeNode in="SourceGraphic" />
            </feMerge>
          </filter>

          <filter id="textShadow" x="-100%" y="-100%" width="300%" height="300%">
            <feDropShadow dx="0" dy="2" stdDeviation="3" floodColor="#000000" floodOpacity="0.85" />
          </filter>
        </defs>

        {/* Blob clip path */}
        <clipPath id="blobClip">
          <path
            d="M59.2,-76.1C75.8,-67.4,88.5,-51.3,93.8,-32.2C99.1,-13.1,97,-8.9,92.6,3.2C88.2,15.3,81.5,29.3,71.5,40.5C61.5,51.7,48.2,60.1,34.3,67.3C20.4,74.5,5.9,80.5,-9.9,79.3C-25.7,78.1,-41.5,69.7,-54.8,58.3C-68.1,46.9,-79,32.5,-82.9,16.2C-86.8,-0.1,-83.7,-18.2,-76.2,-34.8C-68.7,-51.4,-56.8,-66.5,-41.9,-75.9C-27,-85.3,-13.5,-89,1.3,-90.9C16.1,-92.8,32.2,-92.9,59.2,-76.1Z"
            transform="translate(100 100)"
          />
        </clipPath>

        {/* Main image */}
        <image
          href={src}
          x="0"
          y="0"
          width="200"
          height="200"
          preserveAspectRatio="xMidYMid slice"
          clipPath="url(#blobClip)"
          filter="url(#glow)"
        />

        {/* Text path */}
        <path
          id="blobPath"
          d="M59.2,-76.1C75.8,-67.4,88.5,-51.3,93.8,-32.2C99.1,-13.1,97,-8.9,92.6,3.2C88.2,15.3,81.5,29.3,71.5,40.5C61.5,51.7,48.2,60.1,34.3,67.3C20.4,74.5,5.9,80.5,-9.9,79.3C-25.7,78.1,-41.5,69.7,-54.8,58.3C-68.1,46.9,-79,32.5,-82.9,16.2C-86.8,-0.1,-83.7,-18.2,-76.2,-34.8C-68.7,-51.4,-56.8,-66.5,-41.9,-75.9C-27,-85.3,-13.5,-89,1.3,-90.9C16.1,-92.8,32.2,-92.9,59.2,-76.1Z"
          transform="translate(100 100)"
          fill="none"
        />

        {/* CONTINUOUS ROTATING TEXT - Truly seamless */}
        <text
          fontSize="12"
          fontWeight="900"
          letterSpacing="4"
          fill="null"
          stroke="#000000"
          strokeWidth="4"
          paintOrder="stroke fill"
          filter="url(#textShadow)"
        >
          <textPath ref={textPathRef} href="#blobPath" startOffset="0%">
            {/* Text and animation will be set dynamically via JS */}
          </textPath>
        </text>
      </svg>
    </motion.div>
  );
}