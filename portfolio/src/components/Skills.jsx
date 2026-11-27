import React from "react";
import { skills } from "../data/portfolio.js";

const groups = [
  { key: "frontend", label: "Frontend" },
  { key: "backend", label: "Backend" },
  { key: "database", label: "Database" },
  { key: "tools", label: "Tools" },
];

export default function Skills() {
  return (
    <section id="skills" className="py-16 bg-gray-50 dark:bg-gray-900 px-4">
      <div className="max-w-5xl mx-auto">
        <h2 className="text-3xl font-semibold mb-8 text-center">Skills</h2>
        <div className="grid md:grid-cols-2 gap-6">
          {groups.map((g) => (
            <div key={g.key}>
              <h3 className="text-xl font-medium mb-3">{g.label}</h3>
              <div className="flex flex-wrap gap-2">
                {skills[g.key].map((skill) => (
                  <span key={skill} className="flex items-center bg-primary/10 text-primary px-3 py-1 rounded-full text-sm">
                    {skill}
                    {(skill === "Node.js" || skill === "MongoDB") && (
                      <span className="ml-1 text-xs bg-primary text-white rounded px-1">Certified</span>
                    )}
                  </span>
                ))}
              </div>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
}
