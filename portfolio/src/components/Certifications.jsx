import React, { useState } from "react";
import { certifications } from "../data/portfolio.js";
import { FaFilePdf } from "react-icons/fa";

export default function Certifications() {
  const [modal, setModal] = useState(null);

  return (
    <section id="certifications" className="py-16 bg-gray-50 dark:bg-gray-900 px-4">
      <div className="max-w-5xl mx-auto">
        <h2 className="text-3xl font-semibold mb-8 text-center">Certifications</h2>
        <div className="grid md:grid-cols-2 gap-6">
          {certifications.map((c, idx) => (
            <div key={idx} className="border p-4 rounded shadow-sm bg-white dark:bg-gray-800">
              <h3 className="font-medium mb-1">{c.title}</h3>
              <p className="text-sm mb-2">{c.issuer} – {c.date}</p>
              <button onClick={() => setModal(c.file)} className="text-primary flex items-center">
                View Certificate <FaFilePdf className="ml-1" />
              </button>
            </div>
          ))}
        </div>
        {modal && (
          <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center" onClick={() => setModal(null)}>
            <div className="bg-white dark:bg-gray-800 p-4 rounded max-w-3xl w-full">
              <iframe src={modal} className="w-full h-96" title="Certificate" />
            </div>
          </div>
        )}
        <div className="mt-4 text-center text-sm">
          Verify certificates at <a href="https://verify.onwingspan.com" target="_blank" rel="noopener" className="text-primary underline">verify.onwingspan.com</a>
        </div>
      </div>
    </section>
  );
}
