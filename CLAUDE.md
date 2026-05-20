# Shakti Hai Tu — Developer Handoff

Everything a developer + Claude needs to understand, change, and deploy this project independently.

---

## What This Project Is

A static landing page for **Shakti Hai Tu** — a women's holistic health community on Instagram run by Saumya. The page drives visitors to join the WhatsApp group and follow on Instagram.

**Live site:** https://shaktihaitu.com
**Netlify backup URL:** https://magenta-eclair-ca4df0.netlify.app
**Instagram:** https://instagram.com/shakti_hai_tu
**WhatsApp group:** https://chat.whatsapp.com/Ep9tVjGvP209rY5p6Hptxp

---

## Tech Stack

| Tool | Version | Why |
|---|---|---|
| Astro | 4.x (NOT 5 or 6) | Static site generator, zero JS by default |
| Plain CSS | — | Global stylesheet + scoped component styles |
| Netlify | Free tier | Hosting + HTTPS + custom domain |
| Node.js | v20.x | Must use Node 20 — Astro 5/6 requires Node 22 which is not installed |

**Critical:** Do not upgrade Astro beyond v4. The machine runs Node v20.20.2 and Astro 5+ will break the build.

---

## Project Structure

```
shakti_hai_tu/
├── public/
│   ├── favicon.svg
│   └── images/
│       ├── founder.svg        ← replace with founder.jpg when available
│       ├── doctor-1.svg       ← replace with real photo doctor-1.jpg
│       ├── doctor-2.svg
│       ├── doctor-3.svg
│       └── reel-1..6.svg      ← replace with real reel thumbnails
├── src/
│   ├── layouts/
│   │   └── Layout.astro       ← HTML shell: head, meta tags, title
│   ├── components/
│   │   ├── Nav.astro          ← sticky nav bar
│   │   ├── Hero.astro         ← hero section with CTAs
│   │   ├── Stats.astro        ← 578+ members, 360° healing, 60+ posts
│   │   ├── About.astro        ← founder story + photo
│   │   ├── Features.astro     ← 6 feature cards
│   │   ├── Doctors.astro      ← EDIT THIS for real doctor data
│   │   ├── Reels.astro        ← EDIT THIS for real Instagram reels
│   │   ├── Testimonials.astro ← EDIT THIS for real testimonials
│   │   ├── HowItWorks.astro   ← 3-step process
│   │   ├── FAQ.astro          ← accordion FAQ
│   │   ├── CTABanner.astro    ← final call to action
│   │   └── Footer.astro       ← footer with links
│   ├── pages/
│   │   ├── index.astro        ← assembles all components in order
│   │   └── 404.astro          ← custom 404 page
│   └── styles/
│       └── global.css         ← brand colors, fonts, shared utilities
├── netlify.toml               ← Netlify build config (sets Node 20)
├── deploy.sh                  ← one-command deploy script
├── astro.config.mjs
└── package.json
```

---

## Brand & Design

```
Rose:        #C2185B   (primary color)
Mauve:       #7B1FA2   (secondary color)
Background:  #FFF8F9
Font:        system-ui, -apple-system, "Segoe UI" (no external font)
Gradient:    linear-gradient(135deg, #C2185B 0%, #7B1FA2 100%)
```

All CSS variables are defined at the top of `src/styles/global.css`.

---

## Netlify Deployment

### Account details
- **Netlify account:** amitkiiitm@gmail.com
- **Site name:** magenta-eclair-ca4df0
- **Site ID:** 94c77fcb-d362-48b2-97b6-c1dd7053117e
- **Dashboard:** https://app.netlify.com/projects/magenta-eclair-ca4df0

### One-command deploy
```bash
./deploy.sh
```
This runs `npm run build` then `netlify deploy --prod --dir dist`.

### Manual deploy steps
```bash
npm run build                          # builds to dist/
netlify deploy --prod --dir dist       # pushes to live site
```

### First time setup on a new machine
```bash
npm install                  # install dependencies
npm install -g netlify-cli   # install Netlify CLI globally
netlify login                # authenticate (opens browser)
netlify link --id 94c77fcb-d362-48b2-97b6-c1dd7053117e   # link to existing Netlify site
```

### Preview locally before deploying
```bash
npm run dev    # runs at http://localhost:4321
```

---

## Domain

- **Domain:** shaktihaitu.com
- **Registrar:** Namecheap (account: amitkiiitm@gmail.com), registered for 3 years
- **DNS:** Pointing to Netlify nameservers:
  - dns1.p01.nsone.net
  - dns2.p01.nsone.net
  - dns3.p01.nsone.net
  - dns4.p01.nsone.net
- **SSL:** Auto-provisioned by Netlify (Let's Encrypt), free

---

## How to Update Content

### Replace doctor cards
Edit `src/components/Doctors.astro` — update the `doctors` array at the top:
```js
const doctors = [
  {
    name: "Dr. Priya Sharma",
    specialty: "Ayurveda & Women's Health",
    bio: "15+ years of experience...",
    photo: "/images/doctor-1.svg",   // change to .jpg when real photo added
    emoji: "🌿",                     // fallback if photo missing
  },
]
```
Add real photos to `public/images/doctor-1.jpg`, `doctor-2.jpg`, `doctor-3.jpg`.

### Replace testimonials
Edit `src/components/Testimonials.astro` — update the `testimonials` array:
```js
const testimonials = [
  {
    quote: "Real quote from community member...",
    name: "Member Name",
    location: "City",
    emoji: "🌸",
  },
]
```

### Replace Instagram reels
Edit `src/components/Reels.astro` — update the `reels` array:
```js
const reels = [
  { thumb: "/images/reel-1.svg", title: "Reel title", url: "https://instagram.com/p/REAL_ID" },
]
```
Add real screenshots to `public/images/reel-1.jpg` through `reel-6.jpg`.

### Replace founder photo
Add photo as `public/images/founder.jpg` and update `src/components/About.astro`:
```
src="/images/founder.svg"  →  src="/images/founder.jpg"
```

### Update stats
Edit `src/components/Stats.astro` — update the `stats` array values.

### Update WhatsApp or Instagram links
Search and replace across the project:
- WhatsApp: https://chat.whatsapp.com/Ep9tVjGvP209rY5p6Hptxp
- Instagram: https://instagram.com/shakti_hai_tu

---

## Common Tasks

| Task | What to do |
|---|---|
| Change hero headline | Edit `<h1>` in `src/components/Hero.astro` |
| Add FAQ question | Add object to `faqs` array in `src/components/FAQ.astro` |
| Change primary color | Edit `--rose: #C2185B` in `src/styles/global.css` |
| Add a new section | Create component in `src/components/`, import in `src/pages/index.astro` |
| Deploy changes | Run `./deploy.sh` |

---

## Page Load Order

```
Nav → Hero → Stats → About → Features → Doctors → Reels → Testimonials → HowItWorks → FAQ → CTABanner → Footer
```

---

## Node Version Warning

If you see this error:
```
Node.js is not supported by Astro! Please upgrade to >=22.12.0
```
Astro was accidentally upgraded to v5+. Fix with:
```bash
npm install astro@4 --save
```
