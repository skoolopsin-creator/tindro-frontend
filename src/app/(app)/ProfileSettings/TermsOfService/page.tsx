"use client";
import { ChevronLeft } from "lucide-react";
import { useRouter } from "next/navigation";
export default function TermsOfServicePage() {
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
        <h1 className="text-2xl font-bold mx-auto">Terms of Service</h1>
      </div>

      {/* Intro */}
      <p className="text-gray-500 mt-4">
        Please read these terms carefully before using our app.
      </p>

      {/* Content Card */}
      <div className="bg-white rounded-2xl shadow p-5 mt-4 space-y-4 text-gray-700 leading-relaxed">

        <Section
          title="1. Acceptance of Terms"
          text="By creating an account or using this app, you agree to these terms and our Privacy Policy."
        />

        <Section
          title="2. Eligibility"
          text="You must be at least 18 years old to use this application. By registering, you confirm that the information you provide is accurate."
        />

        <Section
          title="3. User Conduct"
          text="You agree not to misuse the platform, including harassment, impersonation, or posting inappropriate content."
        />

        <Section
          title="4. Privacy"
          text="Your data is handled according to our Privacy Policy. We do not sell or misuse your personal information."
        />

        <Section
          title="5. Account Termination"
          text="We reserve the right to suspend or terminate your account if you violate these terms."
        />

        <Section
          title="6. Changes to Terms"
          text="We may update these terms occasionally. Continued use of the app means you accept the new terms."
        />

        <Section
          title="7. Liability"
          text="We are not responsible for user interactions or damages caused by misuse of the platform."
        />
      </div>

      {/* Footer */}
      <p className="text-center text-gray-400 text-sm mt-6">
        By continuing to use the app, you agree to these Terms of Service.
      </p>
    </div>
  );
}

function Section({ title, text }: { title: string; text: string }) {
  return (
    <div>
      <h2 className="font-semibold text-black">{title}</h2>
      <p className="text-gray-500 text-sm">{text}</p>
    </div>
  );
}
