import React from "react";
import { motion } from "framer-motion";
import { FaGithub, FaLinkedin, FaEnvelope } from "react-icons/fa";
import { profile } from "../data/portfolio.js";

export default function Hero() {
  const roles = ["MERN Developer", "Open‑source Enthusiast", "AI Fellow"];
  const role = roles[Math.floor(Date.now() / 3000) % roles.length];

  return (
    <section id="home" className="min-h-screen flex flex-col items-center justify-center bg-gray-50 dark:bg-gray-900 text-center p-8">
      <img
        src="/images/profile-placeholder.jpg"
        alt="Profile"
        className="w-32 h-32 rounded-full mb-4 object-cover"
      />
      <h1 className="text-4xl font-bold mb-2">{profile.name}</h1>
      <motion.h2
        className="text-2xl text-primary mb-4"
        animate={{ opacity: [0, 1], y: [20, 0] }}
        transition={{ repeat: Infinity, repeatType: "loop", duration: 3 }}
      >
        {role}
      </motion.h2>
      <p className="mb-6 max-w-xl mx-auto">{profile.title}</p>
      <div className="flex gap-4 mb-6">
        <a href="#projects" className="px-4 py-2 bg-primary text-white rounded hover:bg-primary/80 transition">View Projects</a>
        <a href={profile.resume} download className="px-4 py-2 border border-primary text-primary rounded hover:bg-primary hover:text-white transition">Download Resume</a>
      </div>
      <div className="flex space-x-4 text-2xl">
        <a href={profile.github} target="_blank" rel="noopener" className="text-gray-700 dark:text-gray-300 hover:text-primary"><FaGithub /></a>
        <a href={profile.linkedin} target="_blank" rel="noopener" className="text-gray-700 dark:text-gray-300 hover:text-primary"><FaLinkedin /></a>
        <a href={`mailto:${profile.email}`} className="text-gray-700 dark:text-gray-300 hover:text-primary"><FaEnvelope /></a>
      </div>
      <div className="mt-4 bg-green-100 text-green-800 px-2 py-1 rounded text-sm inline-block">
        Open to work – Infosys Springboard Certified: Node.js & MongoDB
      </div>
    </section>
  );
}
