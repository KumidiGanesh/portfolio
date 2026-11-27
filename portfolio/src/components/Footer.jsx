import React from "react";
import { profile } from "../data/portfolio.js";

export default function Footer() {
  return (
    <footer className="border-t border-gray-200 bg-white px-4 py-6 text-center text-sm text-gray-600 dark:border-gray-800 dark:bg-gray-900 dark:text-gray-400">
      © {new Date().getFullYear()} {profile.name}. All rights reserved.
    </footer>
  );
}
