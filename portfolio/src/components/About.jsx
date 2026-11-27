import React from "react";
import { about, profile } from "../data/portfolio.js";

export default function About() {
  return (
    <section id="about" className="py-16 bg-white dark:bg-gray-800 px-4">
      <div className="max-w-5xl mx-auto grid md:grid-cols-2 gap-8 items-center">
        <div>
          <h2 className="text-3xl font-semibold mb-4">About Me</h2>
          <p className="mb-4">{about.bio}</p>
          <ul className="list-disc pl-5 space-y-1">
            <li><strong>Location:</strong> {about.facts.location}</li>
            <li><strong>Languages:</strong> {about.facts.languages.join(", ")}</li>
            <li><strong>Education:</strong> {about.facts.education}</li>
            <li><strong>CGPA:</strong> 3.74</li>
          </ul>
        </div>
        <div className="flex justify-center">
          <img src="/images/profile-placeholder.jpg" alt="Profile" className="w-48 h-48 rounded-lg object-cover" />
        </div>
      </div>
    </section>
  );
}
