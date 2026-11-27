import React from "react";
import { education } from "../data/portfolio.js";

export default function Education() {
  return (
    <section id="education" className="py-16 bg-white dark:bg-gray-800 px-4">
      <div className="max-w-5xl mx-auto">
        <h2 className="text-3xl font-semibold mb-8 text-center">Education & Training</h2>
        <ul className="space-y-6">
          {education.map((ed, idx) => (
            <li key={idx} className="border-l-4 border-primary pl-4">
              <h3 className="text-xl font-medium">{ed.title}</h3>
              <p className="text-sm text-gray-600 dark:text-gray-300">{ed.institution} | {ed.period}</p>
              {ed.cgpa && <p className="text-sm">CGPA: {ed.cgpa}</p>}
              {ed.description && <p className="text-sm mt-1">{ed.description}</p>}
            </li>
          ))}
        </ul>
      </div>
    </section>
  );
}
