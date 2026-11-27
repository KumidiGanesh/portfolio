import React, { useState, useEffect } from "react";
// Using plain anchor links for smooth scrolling (handled by CSS)
import { FaSun, FaMoon } from "react-icons/fa";

const sections = ["home", "about", "skills", "projects", "certifications", "education", "contact"];

export default function Navbar() {
  const [dark, setDark] = useState(false);
  useEffect(() => {
    if (dark) document.documentElement.classList.add("dark");
    else document.documentElement.classList.remove("dark");
  }, [dark]);

  return (
    <nav className="fixed w-full bg-white dark:bg-gray-800 shadow-md z-10">
      <div className="max-w-7xl mx-auto px-4 py-2 flex items-center justify-between">
        <div className="text-xl font-bold">Kumidi Ganesh</div>
        <ul className="flex space-x-4 uppercase text-sm">
          {sections.map((s) => (
            <li key={s}>
              <a href={`#${s}`} className="cursor-pointer hover:text-primary">
                {s}
              </a>
            </li>
          ))}
        </ul>
        <button
          onClick={() => setDark(!dark)}
          className="p-2 rounded focus:outline-none"
          aria-label="Toggle dark mode"
        >
          {dark ? <FaSun className="h-5 w-5" /> : <FaMoon className="h-5 w-5" />}
        </button>
      </div>
    </nav>
  );
}
