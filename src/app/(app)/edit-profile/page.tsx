"use client";
import { useState } from "react";
import { Camera, X, ChevronLeft } from "lucide-react";
import { useRouter } from "next/navigation";
export default function EditProfile() {
  const [interests, setInterests] = useState([
    "Gaming","Music","Dancing","Travel","Painting","Cooking"
  ]);

  const [selectedInterests, setSelectedInterests] = useState(["Music","Travel"]);

 const toggleInterest = (item: string) => {

    setSelectedInterests(prev =>
      prev.includes(item)
        ? prev.filter(i => i !== item)
        : [...prev, item]
    );
  };
 const [photos, setPhotos] = useState<string[]>(Array(6).fill(""));

  const handleUpload = (index: number, file: File) => {
    const url = URL.createObjectURL(file);
    const updated = [...photos];
    updated[index] = url;
    setPhotos(updated);
  };

  const removePhoto = (index: number) => {
    const updated = [...photos];
    updated[index] = "";
    setPhotos(updated);
  };
  const router = useRouter();
  return (
    <div className="min-h-screen bg-white px-5 py-6">
      
      {/* Header */}
      <div className="flex items-center gap-4">
        <button
         onClick={() => router.back()}
        className="w-10 h-10 rounded-full border flex items-center justify-center">
          <ChevronLeft/>
        </button>
        <h2 className="text-xl font-semibold">Edit Profile</h2>
      </div>

      {/* Avatar */}
      <div className="text-center">
      <h1 className="text-2xl font-black mb-6">Add your best photos</h1>
      <p className="text-gray-600 mb-8">
        Profiles with 6 photos get 10× more matches
      </p>

      <div className="grid grid-cols-3 gap-4">
        {[0, 1, 2, 3, 4, 5].map((i) => (
          <label
            key={i}
            className="aspect-square bg-gray-100 rounded-2xl border-2 border-dashed border-gray-300 flex items-center justify-center relative overflow-hidden cursor-pointer"
          >
            {photos[i] ? (
              <img
                src={photos[i]}
                className="w-full h-full object-cover"
              />
            ) : (
              <Camera className="w-10 h-10 text-gray-400" />
            )}

            <input
              type="file"
              accept="image/*"
              className="hidden"
              onChange={(e) =>
                e.target.files && handleUpload(i, e.target.files[0])
              }
            />

            {photos[i] && (
              <button
                onClick={(e) => {
                  e.preventDefault();
                  removePhoto(i);
                }}
                className="absolute top-2 right-2 bg-black/50 p-1 rounded-full"
              >
                <X className="w-4 h-4 text-white" />
              </button>
            )}
          </label>
        ))}
      </div>
    </div>
  
      {/* FORM */}
      <div className="mt-6 space-y-4">
         {/* Interests */}
        <div>
          <label className="text-sm font-semibold text-gray-700">
            Interests
          </label>

          <div className="flex flex-wrap gap-2 mt-2">
            {interests.map(item => (
              <button
                key={item}
                onClick={() => toggleInterest(item)}
                className={`px-4 py-2 rounded-full border 
                  ${selectedInterests.includes(item)
                    ? "bg-pink-500 text-white border-pink-500"
                    : "bg-white text-gray-600"
                  }`}
              >
                {item}
              </button>
            ))}
          </div>
        </div>

         {/* About */}
        <div>
          <label className="text-sm font-semibold text-gray-700">About Me</label>
          <textarea
            className="mt-1 w-full rounded-2xl border px-4 py-2 outline-none min-h-[100px]"
            placeholder="Write something about yourself..."
          />
        </div>

        {/* Full Name */}
        <Input label="Full Name" defaultValue="Nadia Lipshutz" />
    
        {/* Phone */}
        <Input label="Phone Number" defaultValue="+1 9876543210" type="tel" />

        {/* DOB */}
        <Input label="Date of Birth" type="date" />

        {/* Pronouns */}
        <Select label="Pronouns" options={["She/Her","He/Him","They/Them","Custom"]} />

        {/* Looking For */}
        <Select label="Looking For" options={["Friends","Dating","Long-term","Marriage"]} />

        {/* Relationship Type */}
        <Select label="Relationship Type" options={["Monogamy","Open","Casual","Not sure yet"]} />

        {/* Language */}
        <Input label="Languages I Know" defaultValue="English, Spanish" />

        {/* Height */}
        <Input label="Height" defaultValue="170 cm" />

        {/* Lifestyle */}
        <Select label="Smoking" options={["No","Sometimes","Yes"]} />
        <Select label="Alcohol" options={["No","Socially","Often"]} />
        <Select label="Workout" options={["Never","Sometimes","Regularly"]} />

       

       
      </div>

      {/* Save */}
      <button className="mt-8 w-full h-12 bg-purple-900 rounded-full text-white font-semibold text-lg">
        Save Changes
      </button>
    </div>
  );
}

/* -------- Reusable Components -------- */

type InputProps = React.InputHTMLAttributes<HTMLInputElement> & {
  label: string;
};

function Input({ label, ...props }: InputProps) {
  return (
    <div>
      <label className="text-sm font-semibold text-gray-700">{label}</label>
      <input
        {...props}
        className="mt-1 w-full h-12 rounded-2xl border px-4 outline-none"
      />
    </div>
  );
}


type SelectProps = React.SelectHTMLAttributes<HTMLSelectElement> & {
  label: string;
  options: string[];
};

function Select({ label, options, ...props }: SelectProps) {
  return (
    <div>
      <label className="text-sm font-semibold text-gray-700">{label}</label>

      <select
        {...props}
        className="mt-1 w-full h-12 rounded-2xl border px-4 outline-none"
      >
        {options.map((o) => (
          <option key={o}>{o}</option>
        ))}
      </select>
    </div>
  );
}

