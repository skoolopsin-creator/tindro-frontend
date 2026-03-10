import * as Icons from "lucide-react";
import type { LucideIcon } from "lucide-react";

type IconName = keyof typeof Icons;

const interests: { label: string; icon: IconName }[] = [
  { label: "Football", icon: "Volleyball" },
  { label: "Nature", icon: "Leaf" },
  { label: "Music", icon: "Music" },
  { label: "Writing", icon: "Pen" },
];

export default function InterestList() {
  return (
    <div className="flex flex-wrap gap-3 mt-4">
      {interests.map((i) => {
        const Icon = Icons[i.icon] as LucideIcon;

        return (
          <div
            key={i.label}
            className="px-5 py-2 rounded-full border text-sm flex text-pink-600 items-center gap-2 shadow-sm"
          >
            <Icon className="w-4 h-4" />
            <span>{i.label}</span>
          </div>
        );
      })}
    </div>
  );
}
