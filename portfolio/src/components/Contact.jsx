import React, { useRef, useState } from "react";
import emailjs from "@emailjs/browser";
import { profile } from "../data/portfolio.js";
import { FaGithub, FaLinkedin, FaEnvelope } from "react-icons/fa";

export default function Contact() {
  const formRef = useRef(null);
  const [status, setStatus] = useState(null);

  const sendEmail = async (e) => {
    e.preventDefault();
    try {
      await emailjs.sendForm(
        "YOUR_SERVICE_ID",
        "YOUR_TEMPLATE_ID",
        formRef.current,
        "YOUR_PUBLIC_KEY"
      );
      setStatus("Message sent!");
      formRef.current.reset();
    } catch (err) {
      console.error(err);
      setStatus("Failed to send. Check console.");
    }
  };

  return (
    <section id="contact" className="py-16 bg-gray-50 dark:bg-gray-900 px-4">
      <div className="max-w-3xl mx-auto">
        <h2 className="text-3xl font-semibold mb-6 text-center">Contact Me</h2>
        <form ref={formRef} onSubmit={sendEmail} className="grid grid-cols-1 gap-4">
          <input
            type="text"
            name="user_name"
            placeholder="Your Name"
            required
            className="p-2 rounded border"
          />
          <input
            type="email"
            name="user_email"
            placeholder="Your Email"
            required
            className="p-2 rounded border"
          />
          <textarea
            name="message"
            placeholder="Your Message"
            rows={4}
            required
            className="p-2 rounded border"
          ></textarea>
          <button
            type="submit"
            className="bg-primary text-white py-2 rounded hover:bg-primary/80 transition"
          >
            Send Message
          </button>
        </form>
        {status && <p className="mt-4 text-center text-green-600">{status}</p>}
        <div className="mt-8 flex justify-center space-x-6 text-2xl">
          <a href={profile.github} target="_blank" rel="noopener" className="text-gray-700 dark:text-gray-300 hover:text-primary"><FaGithub /></a>
          <a href={profile.linkedin} target="_blank" rel="noopener" className="text-gray-700 dark:text-gray-300 hover:text-primary"><FaLinkedin /></a>
          <a href={`mailto:${profile.email}`} className="text-gray-700 dark:text-gray-300 hover:text-primary"><FaEnvelope /></a>
        </div>
      </div>
    </section>
  );
}
