# PowerShell script to scaffold the portfolio project
$root = "c:/Users/YTC CHINTAPALLI/Desktop/GANESHKUMIDI/portfolio"

# Ensure clean start
if (Test-Path $root) { Remove-Item -Recurse -Force $root }
New-Item -ItemType Directory -Path $root | Out-Null

# Create folder hierarchy
$folders = @(
    "public",
    "public/images",
    "public/certificates",
    "src",
    "src/components",
    "src/data"
)
foreach ($f in $folders) { New-Item -ItemType Directory -Path "$root/$f" | Out-Null }

# ---------- package.json ----------
$package = @'
{
  "name": "portfolio",
  "version": "0.1.0",
  "private": true,
  "scripts": {
    "dev": "vite",
    "build": "vite build",
    "preview": "vite preview"
  },
  "dependencies": {
    "react": "^18.2.0",
    "react-dom": "^18.2.0"
  },
  "devDependencies": {
    "@vitejs/plugin-react": "^4.2.1",
    "vite": "^5.0.0",
    "tailwindcss": "^3.4.0",
    "postcss": "^8.4.31",
    "autoprefixer": "^10.4.16",
    "framer-motion": "^11.0.0",
    "react-icons": "^5.0.0",
    "@emailjs/browser": "^3.2.0"
  }
}
'@
Set-Content -Path "$root/package.json" -Value $package -Encoding UTF8

# ---------- vite.config.js ----------
$vite = @'
import { defineConfig } from "vite";
import react from "@vitejs/plugin-react";

export default defineConfig({
  plugins: [react()],
  server: { open: true },
});
'@
Set-Content -Path "$root/vite.config.js" -Value $vite -Encoding UTF8

# ---------- tailwind.config.cjs ----------
$tailwind = @'
/** @type {import('tailwindcss').Config} */
module.exports = {
  content: ["./index.html", "./src/**/*.{js,jsx,ts,tsx}"],
  theme: {
    extend: {
      colors: {
        primary: "#2563EB", // indigo-600 as accent
      },
    },
  },
  plugins: [],
};
'@
Set-Content -Path "$root/tailwind.config.cjs" -Value $tailwind -Encoding UTF8

# ---------- postcss.config.cjs ----------
$postcss = @'
module.exports = {
  plugins: {
    tailwindcss: {},
    autoprefixer: {},
  },
};
'@
Set-Content -Path "$root/postcss.config.cjs" -Value $postcss -Encoding UTF8

# ---------- .gitignore ----------
$gitignore = @'
node_modules/
dist/
.env
'@
Set-Content -Path "$root/.gitignore" -Value $gitignore -Encoding UTF8

# ---------- index.html ----------
$index = @'
<!DOCTYPE html>
<html lang="en" class="scroll-smooth">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Kumidi Ganesh – Full‑Stack Developer Portfolio</title>
    <meta name="description" content="Aspiring Full‑Stack Developer specializing in the MERN stack. Open to internships and full‑time roles." />
    <!-- Open Graph -->
    <meta property="og:title" content="Kumidi Ganesh Portfolio" />
    <meta property="og:description" content="MERN developer portfolio, projects, skills, and certifications." />
    <meta property="og:image" content="/images/profile-placeholder.jpg" />
    <meta property="og:url" content="https://your-portfolio.vercel.app" />
    <link rel="icon" href="/favicon.ico" />
  </head>
  <body class="bg-gray-50 dark:bg-gray-900 text-gray-900 dark:text-gray-100 font-inter">
    <div id="root"></div>
    <script type="module" src="/src/main.jsx"></script>
  </body>
</html>
'@
Set-Content -Path "$root/index.html" -Value $index -Encoding UTF8

# ---------- src/main.jsx ----------
$main = @'
import React from "react";
import ReactDOM from "react-dom/client";
import App from "./App.jsx";
import "./index.css";

ReactDOM.createRoot(document.getElementById("root")).render(
  <React.StrictMode>
    <App />
  </React.StrictMode>
);
'@
Set-Content -Path "$root/src/main.jsx" -Value $main -Encoding UTF8

# ---------- src/index.css ----------
$css = @'
@tailwind base;
@tailwind components;
@tailwind utilities;

/* Custom font imports */
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600&family=Poppins:wght@400;600&display=swap');

html { scroll-behavior: smooth; }
body { font-family: "Inter", sans-serif; }
'@
Set-Content -Path "$root/src/index.css" -Value $css -Encoding UTF8

# ---------- src/App.jsx ----------
$app = @'
import React from "react";
import Navbar from "./components/Navbar.jsx";
import Hero from "./components/Hero.jsx";
import About from "./components/About.jsx";
import Skills from "./components/Skills.jsx";
import Projects from "./components/Projects.jsx";
import Certifications from "./components/Certifications.jsx";
import Education from "./components/Education.jsx";
import Contact from "./components/Contact.jsx";
import Footer from "./components/Footer.jsx";

function App() {
  return (
    <div className="relative bg-white dark:bg-gray-900 text-gray-900 dark:text-gray-100">
      <Navbar />
      <main className="pt-16">
        <Hero />
        <About />
        <Skills />
        <Projects />
        <Certifications />
        <Education />
        <Contact />
      </main>
      <Footer />
    </div>
  );
}

export default App;
'@
Set-Content -Path "$root/src/App.jsx" -Value $app -Encoding UTF8

# ---------- src/data/portfolio.js ----------
$data = @'
export const profile = {
  name: "Kumidi Ganesh",
  title: "Aspiring Full‑Stack Developer (MERN)",
  location: "Visakhapatnam, Andhra Pradesh, India",
  status: "Open to internships and full‑time roles",
  github: "https://github.com/KumidiGanesh",
  linkedin: "https://www.linkedin.com/in/kumidiganesh", // TODO: replace with your actual URL
  email: "kumidi@example.com", // TODO: replace
  resume: "resume.pdf", // place your PDF in /public
};

export const about = {
  bio: "I am a passionate, self‑motivated learner who enjoys building responsive, user‑friendly web applications and solving real‑world problems through technology. My goal is to become a skilled Full‑Stack Developer and contribute to innovative technology‑driven projects.",
  facts: {
    location: "Visakhapatnam, India",
    languages: ["Telugu", "English", "Hindi"],
    education: "B.Sc Computer Science, SVVP VMC Degree College, Andhra University (CGPA 3.74)",
  },
};

export const skills = {
  frontend: ["HTML", "CSS", "JavaScript", "React.js", "Tailwind CSS", "Framer Motion"],
  backend: ["Node.js", "Express.js", "REST APIs"],
  database: ["MongoDB"],
  tools: ["Git", "GitHub", "Vite", "npm"],
};

export const certifications = [
  {
    title: "Server‑side Programming with Node.js for Beginners",
    issuer: "Infosys Springboard",
    date: "Nov 20, 2026",
    file: "/certificates/nodejs-beginners.pdf",
  },
  {
    title: "Learning MongoDB",
    issuer: "Infosys Springboard",
    date: "Nov 23, 2026",
    file: "/certificates/learning-mongodb.pdf",
  },
];

export const projects = [
  {
    id: 1,
    name: "Food Delivery App",
    description: "A simple web app for online food ordering – browse menus, view categories, see food details, and place orders. Fully responsive across devices.",
    repo: "https://github.com/KumidiGanesh/food-delivery-app",
    tech: ["React", "Vite", "Tailwind", "Node.js", "Express", "MongoDB"],
    live: "#", // TODO: add live demo URL
    image: "/images/project1.png",
  },
  {
    id: 2,
    name: "peer2peerlend",
    description: "A peer‑to‑peer lending platform allowing users to request and fund micro‑loans. Implements authentication, loan listings, and transaction handling.",
    repo: "https://github.com/KumidiGanesh/peer2peerlend",
    tech: ["React", "Node.js", "Express", "MongoDB", "JWT"],
    live: "#",
    image: "/images/project2.png",
    // TODO: confirm – inferred from repo name
  },
  {
    id: 3,
    name: "Arogya‑drishti",
    description: "A health‑monitoring dashboard that visualizes patient vitals and provides alerts. Uses charting libraries and a REST backend.",
    repo: "https://github.com/KumidiGanesh/Arogya-drishti",
    tech: ["React", "Chart.js", "Node.js", "Express", "MongoDB"],
    live: "#",
    image: "/images/project3.png",
    // TODO: confirm – inferred from name
  },
  {
    id: 4,
    name: "bus‑connect",
    description: "A commuter‑friendly web app for searching, booking and tracking bus routes. Includes schedule display and seat reservation.",
    repo: "https://github.com/KumidiGanesh/bus-connect",
    tech: ["React", "Node.js", "Express", "MongoDB", "Mapbox"],
    live: "#",
    image: "/images/project4.png",
    // TODO: confirm – inferred from name
  },
];

export const education = [
  {
    title: "B.Sc Computer Science",
    institution: "SVVP VMC Degree College, Andhra University",
    period: "May 2020 – May 2026",
    cgpa: "3.74",
  },
  {
    title: "AAROHAN AI Fellowship",
    institution: "Chintapalli",
    period: "2026",
    description: "Intensive AI/ML training program.",
  },
];
'@
Set-Content -Path "$root/src/data/portfolio.js" -Value $data -Encoding UTF8

# ---------- src/components/Navbar.jsx ----------
$navbar = @'
import React, { useState, useEffect } from "react";
import { Link as ScrollLink } from "react-scroll";
import { SunIcon, MoonIcon } from "@heroicons/react/24/outline"; // using heroicons via CDN – you can replace with any icon lib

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
              <ScrollLink
                to={s}
                smooth={true}
                duration={500}
                className="cursor-pointer hover:text-primary"
              >
                {s}
              </ScrollLink>
            </li>
          ))}
        </ul>
        <button
          onClick={() => setDark(!dark)}
          className="p-2 rounded focus:outline-none"
          aria-label="Toggle dark mode"
        >
          {dark ? <SunIcon className="h-5 w-5" /> : <MoonIcon className="h-5 w-5" />}
        </button>
      </div>
    </nav>
  );
}
'@
Set-Content -Path "$root/src/components/Navbar.jsx" -Value $navbar -Encoding UTF8

# ---------- src/components/Hero.jsx ----------
$hero = @'
import React from "react";
import { motion } from "framer-motion";
import { FaGithub, FaLinkedin, FaEnvelope } from "react-icons/fa";
import { profile } from "../data/portfolio.js";

export default function Hero() {
  const roles = ["MERN Developer", "Open‑source Enthusiast", "AI Fellow"];

  return (
    <section id="home" className="min-h-screen flex flex-col items-center justify-center bg-gray-50 dark:bg-gray-900 text-center p-8">
      <img
        src="/images/profile-placeholder.jpg"
        alt="Profile photo"
        className="w-32 h-32 rounded-full mb-4 object-cover"
      />
      <h1 className="text-4xl font-bold mb-2">{profile.name}</h1>
      <motion.h2
        className="text-2xl text-primary mb-4"
        animate={{ opacity: [0, 1], y: [20, 0] }}
        transition={{ repeat: Infinity, repeatType: "loop", duration: 3 }}
      >
        {roles[Math.floor(Date.now() / 3000) % roles.length]}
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
'@
Set-Content -Path "$root/src/components/Hero.jsx" -Value $hero -Encoding UTF8

# ---------- src/components/About.jsx ----------
$about = @'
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
'@
Set-Content -Path "$root/src/components/About.jsx" -Value $about -Encoding UTF8

# ---------- src/components/Skills.jsx ----------
$skills = @'
import React from "react";
import { skills } from "../data/portfolio.js";
import { FaCheckCircle } from "react-icons/fa";

const groupOrder = ["frontend", "backend", "database", "tools"];
const groupNames = { frontend: "Frontend", backend: "Backend", database: "Database", tools: "Tools" };

export default function Skills() {
  return (
    <section id="skills" className="py-16 bg-gray-50 dark:bg-gray-900 px-4">
      <div className="max-w-5xl mx-auto">
        <h2 className="text-3xl font-semibold mb-8 text-center">Skills</h2>
        <div className="grid md:grid-cols-2 gap-6">
          {groupOrder.map((key) => (
            <div key={key}>
              <h3 className="text-xl font-medium mb-3">{groupNames[key]}</h3>
              <div className="flex flex-wrap gap-2">
                {skills[key].map((skill) => (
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
'@
Set-Content -Path "$root/src/components/Skills.jsx" -Value $skills -Encoding UTF8

# ---------- src/components/Projects.jsx ----------
$projects = @'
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
                  {proj.live && (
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
'@
Set-Content -Path "$root/src/components/Projects.jsx" -Value $projects -Encoding UTF8

# ---------- src/components/Certifications.jsx ----------
$certs = @'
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
              <button
                onClick={() => setModal(c.file)}
                className="text-primary flex items-center"
              >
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
'@
Set-Content -Path "$root/src/components/Certifications.jsx" -Value $certs -Encoding UTF8

# ---------- src/components/Education.jsx ----------
$education = @'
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
'@
Set-Content -Path "$root/src/components/Education.jsx" -Value $education -Encoding UTF8

# ---------- src/components/Contact.jsx ----------
$contact = @'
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
          <input type="text" name="user_name" placeholder="Your Name" required className="p-2 rounded border" />
          <input type="email" name="user_email" placeholder="Your Email" required className="p-2 rounded border" />
          <textarea name="message" placeholder="Your Message" rows={4} required className="p-2 rounded border"></textarea>
          <button type="submit" className="bg-primary text-white py-2 rounded hover:bg-primary/80 transition">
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
'@
Set-Content -Path "$root/src/components/Contact.jsx" -Value $contact -Encoding UTF8

# ---------- src/components/Footer.jsx ----------
$footer = @'
import React from "react";
import { profile } from "../data/portfolio.js";

export default function Footer() {
  return (
    <footer className="py-6 bg-gray-200 dark:bg-gray-800 text-center">
      <p>&copy; {new Date().getFullYear()} {profile.name}. All rights reserved.</p>
    </footer>
  );
}
'@
Set-Content -Path "$root/src/components/Footer.jsx" -Value $footer -Encoding UTF8

# ---------- README.md ----------
$readme = @'
# Kumidi Ganesh – Developer Portfolio

A modern, single‑page portfolio built with **React**, **Vite**, **Tailwind CSS**, **Framer Motion** and **React Icons**. It is ready for deployment on Vercel, Netlify or GitHub Pages.

## Project structure
```
portfolio/
├─ public/
│  ├─ images/            # replace placeholder images with your own screenshots
│  ├─ certificates/      # place `nodejs-beginners.pdf` and `learning-mongodb.pdf` here
│  └─ favicon.ico
├─ src/
│  ├─ components/        # React UI components
│  ├─ data/portfolio.js   # editable content (bio, projects, skills, etc.)
│  ├─ App.jsx
│  ├─ main.jsx
│  └─ index.css
├─ package.json
├─ vite.config.js
├─ tailwind.config.cjs
└─ README.md
```

## Getting started
```bash
# 1. Clone / copy the repo (this folder)
cd portfolio

# 2. Install dependencies (needs internet)
npm install

# 3. Run the dev server
npm run dev
```
Open `http://localhost:5173` in your browser.

## Build for production
```bash
npm run build   # outputs to /dist
```
You can now deploy the `dist` folder.

## Deployment guides
- **Vercel** – Import the repo, it detects Vite automatically.
- **Netlify** – Set *Build command*: `npm run build` and *Publish directory*: `dist`.
- **GitHub Pages** – After building, push `dist` to the `gh-pages` branch and enable Pages in the repo settings.

## Personalisation checklist
| Item | What to do |
|------|------------|
| **Resume PDF** | Place your `resume.pdf` inside `public/` and update `profile.resume` in `src/data/portfolio.js` |
| **LinkedIn URL** | Replace the placeholder in `profile.linkedin` |
| **Email address** | Update `profile.email` |
| **Live demo links** | Fill the `live` field for each project in `projects` array |
| **Project screenshots** | Add images to `public/images/` and adjust the `image` paths |
| **Certificate files** | Copy `nodejs-beginners.pdf` and `learning-mongodb.pdf` into `public/certificates/` |
| **GitHub repo links** | Verify each `repo` URL is correct |
| **Badge strip** | The badge in the Hero section already mentions Infosys Springboard certifications. Update text if needed |
| **SEO description** | Edit the `<meta name="description">` tag in `public/index.html` if you want a custom intro |

## Accessibility & performance
- Tailwind’s default utility classes provide good contrast.
- All images include `alt` attributes.
- Keyboard navigation works because we use native `<button>`/`<a>` elements.
- Lighthouse score target: **90+** on Performance, Accessibility, SEO.

## Scripts you might need
- **EmailJS** – Replace `YOUR_SERVICE_ID`, `YOUR_TEMPLATE_ID`, and `YOUR_PUBLIC_KEY` in `Contact.jsx` with values from the EmailJS dashboard. Alternatively, swap the code for Formspree.
- **Favicon** – Replace `public/favicon.ico` with your own.

---
*Generated by Antigravity – let me know if you need any tweaks or additional sections!* 
'@
Set-Content -Path "$root/README.md" -Value $readme -Encoding UTF8

# Finished script
Write-Host "Portfolio scaffold created at $root"
'@
Set-Content -Path "c:/Users/YTC CHINTAPALLI/Desktop/GANESHKUMIDI/create_portfolio.ps1" -Value $content -Encoding UTF8
