"use client";

export default function BlobAvatar() {
  return (
    <div className="flex items-center justify-center">
      <svg
        viewBox="0 0 200 200"
        xmlns="http://www.w3.org/2000/svg"
        aria-labelledby="t"
        width="260"
        height="260"
      >
        {/* Image Mask */}
        <image
          href="/onboard3.png"
          width="200"
          height="200"
          preserveAspectRatio="xMidYMid slice"
          clipPath="url(#blobClip)"
        />

        <clipPath id="blobClip">
          <path
            d="M43.1,-68.5C56.2,-58.6,67.5,-47.3,72.3,-33.9C77.2,-20.5,75.5,-4.9,74.2,11.3C72.9,27.6,71.9,44.5,63.8,57.2C55.7,69.8,40.6,78.2,25.5,79.2C10.4,80.1,-4.7,73.6,-20.9,69.6C-37.1,65.5,-54.5,63.9,-66,54.8C-77.5,45.8,-83.2,29.3,-85.7,12.3C-88.3,-4.8,-87.7,-22.3,-79.6,-34.8C-71.5,-47.3,-55.8,-54.9,-41.3,-64.2C-26.7,-73.6,-13.4,-84.7,0.8,-86C15,-87.2,29.9,-78.5,43.1,-68.5Z"
            transform="translate(100 100)"
          />
        </clipPath>

        {/* Blob Border (optional visible outline) */}
        <path
          className="blob"
          d="M43.1,-68.5C56.2,-58.6,67.5,-47.3,72.3,-33.9C77.2,-20.5,75.5,-4.9,74.2,11.3C72.9,27.6,71.9,44.5,63.8,57.2C55.7,69.8,40.6,78.2,25.5,79.2C10.4,80.1,-4.7,73.6,-20.9,69.6C-37.1,65.5,-54.5,63.9,-66,54.8C-77.5,45.8,-83.2,29.3,-85.7,12.3C-88.3,-4.8,-87.7,-22.3,-79.6,-34.8C-71.5,-47.3,-55.8,-54.9,-41.3,-64.2C-26.7,-73.6,-13.4,-84.7,0.8,-86C15,-87.2,29.9,-78.5,43.1,-68.5Z"
          transform="translate(100 100)"
          fill="transparent"
        />

        {/* Same Path for Text Motion */}
        <path
          id="textPathCircle"
          d="M43.1,-68.5C56.2,-58.6,67.5,-47.3,72.3,-33.9C77.2,-20.5,75.5,-4.9,74.2,11.3C72.9,27.6,71.9,44.5,63.8,57.2C55.7,69.8,40.6,78.2,25.5,79.2C10.4,80.1,-4.7,73.6,-20.9,69.6C-37.1,65.5,-54.5,63.9,-66,54.8C-77.5,45.8,-83.2,29.3,-85.7,12.3C-88.3,-4.8,-87.7,-22.3,-79.6,-34.8C-71.5,-47.3,-55.8,-54.9,-41.3,-64.2C-26.7,-73.6,-13.4,-84.7,0.8,-86C15,-87.2,29.9,-78.5,43.1,-68.5Z"
          transform="translate(100 100)"
          fill="none"
        />

        {/* Rotating Text */}
        <text className="text-content">
          <textPath href="#textPathCircle" startOffset="0%">
            ❤ MADE WITH LOVE ❤ MADE WITH LOVE ❤ MADE WITH LOVE ❤
            <animate
              attributeName="startOffset"
              from="0%"
              to="100%"
              dur="15s"
              repeatCount="indefinite"
            />
          </textPath>

          <textPath href="#textPathCircle" startOffset="100%">
            ❤ MADE WITH LOVE ❤ MADE WITH LOVE ❤ MADE WITH LOVE ❤
            <animate
              attributeName="startOffset"
              from="-100%"
              to="0%"
              dur="15s"
              repeatCount="indefinite"
            />
          </textPath>
        </text>
      </svg>

      <style jsx>{`
        svg:hover #blobClip {
          transform: scale(1.1);
          transition: 0.3s ease;
        }

        .text-content {
          font: 700 9px system-ui, -apple-system, Segoe UI, Roboto, Arial;
          letter-spacing: 1px;
          text-transform: uppercase;
          fill: white;
        }
      `}</style>
    </div>
  );
}
