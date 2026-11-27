import React from "react";
import { projects } from "../data/portfolio.js";
import { FaExternalLinkAlt, FaGithub } from "react-icons/fa";
import { motion } from "framer-motion";

export default function Projects() {
  return (
    <section id="projects" className="py-16 bg-white dark:bg-gray-800 px-4">
      <div className="max-w-6xl mx-auto">
        <h2 className="text-3xl font-semibold mb-8 text-center">Projects</h2>
        <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
          {projects.map((proj) => (
            <motion.div
              key={proj.id}
              className="bg-gray-50 dark:bg-gray-700 rounded-lg overflow-hidden shadow-lg"
              whileHover={{ scale: 1.02 }}
            >
              <img src={proj.image} alt={proj.name} className="w-full h-40 object-cover" />
              <div className="p-4">
                <h3 className="text-xl font-bold mb-2">{proj.name}</h3>
                <p className="text-sm mb-2">{proj.description}</p>
                <div className="flex flex-wrap gap-1 mb-3">
                  {proj.tech.map((t) => (
                    <span key={t} className="bg-primary/10 text-primary px-2 py-0.5 rounded text-xs">{t}</span>
                  ))}
                </div>
                <div className="flex space-x-3">
                  {proj.live && proj.live !== "#" && (
                    <a href={proj.live} target="_blank" rel="noopener" className="text-primary hover:underline flex items-center">
                      Live Demo <FaExternalLinkAlt className="ml-1" />
                    </a>
                  )}
                  <a href={proj.repo} target="_blank" rel="noopener" className="text-primary hover:underline flex items-center">
                    GitHub <FaGithub className="ml-1" />
                  </a>
                </div>
              </div>
            </motion.div>
          ))}
        </div>
      </div>
    </section>
  );
}
