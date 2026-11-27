export const profile = {
  name: "Kumidi Ganesh",
  title: "Aspiring Full‑Stack Developer (MERN)",
  location: "Visakhapatnam, Andhra Pradesh, India",
  status: "Open to internships and full‑time roles",
  github: "https://github.com/KumidiGanesh",
  linkedin: "https://www.linkedin.com/in/kumidiganesh", // TODO: replace with actual URL
  email: "kumidi@example.com", // TODO: replace
  resume: "resume.pdf"
};

export const about = {
  bio: "I am a passionate, self‑motivated learner who enjoys building responsive, user‑friendly web applications and solving real‑world problems through technology. My goal is to become a skilled Full‑Stack Developer and contribute to innovative technology‑driven projects.",
  facts: {
    location: "Visakhapatnam, India",
    languages: ["Telugu", "English", "Hindi"],
    education: "B.Sc Computer Science, SVVP VMC Degree College, Andhra University (CGPA 3.74)"
  }
};

export const skills = {
  frontend: ["HTML", "CSS", "JavaScript", "React.js", "Tailwind CSS", "Framer Motion"],
  backend: ["Node.js", "Express.js", "REST APIs"],
  database: ["MongoDB"],
  tools: ["Git", "GitHub", "Vite", "npm"]
};

export const certifications = [
  {
    title: "Server‑side Programming with Node.js for Beginners",
    issuer: "Infosys Springboard",
    date: "Nov 20, 2026",
    file: "/certificates/nodejs-beginners.pdf"
  },
  {
    title: "Learning MongoDB",
    issuer: "Infosys Springboard",
    date: "Nov 23, 2026",
    file: "/certificates/learning-mongodb.pdf"
  }
];

export const projects = [
  {
    id: 1,
    name: "Food Delivery App",
    description: "A simple web app for online food ordering – browse menus, view categories, see food details, and place orders. Fully responsive across devices.",
    repo: "https://github.com/KumidiGanesh/food-delivery-app",
    tech: ["React", "Vite", "Tailwind", "Node.js", "Express", "MongoDB"],
    live: "#", // TODO: add live demo URL
    image: "/images/project1.png"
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
  }
];

export const education = [
  {
    title: "B.Sc Computer Science",
    institution: "SVVP VMC Degree College, Andhra University",
    period: "May 2020 – May 2026",
    cgpa: "3.74"
  },
  {
    title: "AAROHAN AI Fellowship",
    institution: "Chintapalli",
    period: "2026",
    description: "Intensive AI/ML training program."
  }
];
