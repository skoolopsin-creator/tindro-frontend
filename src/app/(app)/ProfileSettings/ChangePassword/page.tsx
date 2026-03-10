"use client";
import { useState } from "react";
import { ChevronLeft } from "lucide-react";
import { useRouter } from "next/navigation";

export default function ChangePasswordPage() {
  const [current, setCurrent] = useState("");
  const [newPass, setNewPass] = useState("");
  const [confirm, setConfirm] = useState("");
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
        <h1 className="text-2xl font-bold mx-auto">Change Password</h1>
      </div>

      <p className="mt-6 text-gray-500 font-semibold">
        Secure your account
      </p>

      {/* Card */}
      <div className="bg-white rounded-2xl shadow p-5 mt-4 space-y-4">

        {/* Current Password */}
        <div>
          <label className="text-sm font-semibold text-gray-600">
            Current Password
          </label>
          <input
            type="password"
            value={current}
            onChange={(e) => setCurrent(e.target.value)}
            placeholder="Enter current password"
            className="mt-2 w-full h-12 px-4 rounded-xl border outline-none focus:ring-2 focus:ring-pink-400"
          />
        </div>

        {/* New Password */}
        <div>
          <label className="text-sm font-semibold text-gray-600">
            New Password
          </label>
          <input
            type="password"
            value={newPass}
            onChange={(e) => setNewPass(e.target.value)}
            placeholder="Enter new password"
            className="mt-2 w-full h-12 px-4 rounded-xl border outline-none focus:ring-2 focus:ring-pink-400"
          />
        </div>

        {/* Confirm Password */}
        <div>
          <label className="text-sm font-semibold text-gray-600">
            Confirm Password
          </label>
          <input
            type="password"
            value={confirm}
            onChange={(e) => setConfirm(e.target.value)}
            placeholder="Confirm new password"
            className="mt-2 w-full h-12 px-4 rounded-xl border outline-none focus:ring-2 focus:ring-pink-400"
          />
        </div>
      </div>

      {/* Save Button */}
      <button
        className="w-full mt-6 py-3 bg-pink-500 text-white font-semibold rounded-full shadow">
        Save Changes
      </button>

      <p className="text-center text-gray-400 text-sm mt-4">
        Make sure your password is strong and secure
      </p>
    </div>
  );
}
