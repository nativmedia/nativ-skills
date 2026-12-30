# Nativ Skills

Koleksi skill untuk memperluas alur kerja asisten AI.

**Mulai di sini**

Baca `SOURCES.md` untuk asal dan atribusi. Pilih skill yang sesuai dan uji dengan satu tugas setelah memulai ulang Claude Code.

---

# Nativ Skills

Koleksi skill Claude untuk **Nativ Creative Agency**: AI development, desain, dan marketing dalam satu tempat. Clone sekali, dan skill langsung tersedia di komputer mana pun dan di sesi cloud Claude Code.

## Cara pakai

### Komputer baru (pasang global, berlaku di semua project)
```bash
git clone https://github.com/nativmedia/nativ-skills.git
cd nativ-skills
./scripts/install.sh
```
Restart Claude Code setelah instalasi selesai.

### Sesi cloud (claude.ai/code)
Pilih repo `nativmedia/nativ-skills` saat membuat sesi. Skill di `.claude/skills/` langsung termuat. Hook `SessionStart` mengambil 9 skill tambahan dari sumber aslinya, yang memakan waktu sekitar 20–40 detik di awal sesi.

Agar skill ini juga ada saat Anda bekerja di repo lain di cloud, tambahkan baris berikut ke **Setup script** environment:
```bash
git clone --depth 1 https://github.com/nativmedia/nativ-skills.git /tmp/nativ-skills && /tmp/nativ-skills/scripts/install.sh
```

### Update ke versi terbaru
```bash
./scripts/install.sh --update   # tarik versi terbaru dari repo sumber
git diff --stat                 # periksa perubahan
git commit -am "Update skills" && git push
```

## Isi koleksi (88 skill)

### 🤖 AI & Engineering
| Skill | Sumber |
|---|---|
| `find-skills` | vercel-labs/skills |
| `skill-creator`, `mcp-builder`, `frontend-design`, `web-artifacts-builder`, `webapp-testing`, `doc-coauthoring` | anthropics/skills |
| `using-superpowers`, `brainstorming`, `writing-plans`, `executing-plans`, `systematic-debugging`, `test-driven-development`, `verification-before-completion`, `requesting-code-review`, `receiving-code-review`, `subagent-driven-development`, `dispatching-parallel-agents`, `writing-skills` | obra/superpowers |
| `vercel-react-best-practices`, `vercel-composition-patterns`, `web-design-guidelines`, `deploy-to-vercel` ⬇ | vercel-labs/agent-skills |
| `supabase`, `supabase-postgres-best-practices` | supabase/agent-skills |

### 🎨 Desain & Brand
| Skill | Sumber |
|---|---|
| `ui-ux-pro-max`, `design`, `brand`, `banner-design`, `design-system`, `ui-styling`, `slides` | nextlevelbuilder/ui-ux-pro-max-skill |
| `canvas-design`, `theme-factory`, `algorithmic-art` | anthropics/skills |

### 📣 Marketing & Konten
| Skill | Sumber |
|---|---|
| `copywriting`, `copy-editing`, `content-strategy`, `social`, `ad-creative`, `ads`, `seo-audit`, `ai-seo`, `marketing-psychology`, `marketing-plan`, `marketing-ideas`, `cro`, `launch`, `emails`, `cold-email`, `pricing`, `offers`, `video`, `image` | coreyhaines31/marketingskills |

### 🎬 Video
| Skill | Sumber |
|---|---|
| `hyperframes` (pintu masuk), `hyperframes-core`, `hyperframes-animation`, `hyperframes-creative`, `hyperframes-keyframes`, `hyperframes-audio`, `hyperframes-cli`, `hyperframes-registry`, `hyperframes-studio`, `media-use` | heygen-com/hyperframes |
| `product-launch-video`, `motion-graphics`, `general-video`, `faceless-explainer`, `music-to-video`, `talking-head-recut`, `embedded-captions`, `slideshow`, `pr-to-video`, `figma`, `remotion-to-hyperframes` | heygen-com/hyperframes |
| `remotion-best-practices`, `remotion-create`, `remotion-captions`, `remotion-markup`, `remotion-render`, `remotion-docs`, `remotion-interactivity`, `remotion-maps`, `remotion-multimedia`, `remotion-saas`, `remotion-studio`, `remotion-upgrade` ⬇ | remotion-dev/skills |
| `remotion-motion-graphics` | haidrrrry/claude-remotion-skill |

⬇ = tidak disimpan di repo ini. Skill ini diambil dari sumber aslinya oleh `scripts/install.sh`, karena repo sumbernya tidak mencantumkan lisensi.

## Menambah skill buatan Nativ
Buat folder baru di `.claude/skills/<nama-skill>/` berisi `SKILL.md`, lalu commit. Skill `skill-creator` bisa membantu menyusunnya. Cukup minta Claude: *"buatkan skill Nativ Brand Voice"*.

## Lisensi
Setiap skill mengikuti lisensi dari repo sumbernya. Rinciannya ada di [SOURCES.md](SOURCES.md).
