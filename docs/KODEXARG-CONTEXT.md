---
title: KodexArg Context & Ecosystem References
description: Referencia estructurada de repositorios, arquitecturas, sistemas de diseño y templates del ecosistema kodexArg.
version: v0.1.0
updated: 2026-08-19
---

# KodexArg Context & Ecosystem References

Documento de referencia para el contexto transversal del ecosistema **kodexArg**. Resume los repositorios clave en GitHub, sus arquitecturas, stacks tecnológicos y qué componentes o patrones pueden extraerse de ellos cuando se mencionen en el desarrollo (Astro, Svelte, Django / DRF, sistema de tokens de diseño o templates de agentes).

> [!NOTE]
> **Enfoque de Infraestructura:** Las arquitecturas y servicios de este proyecto tienen como objetivo el ecosistema **Cloudflare** (Workers, Pages, Vectorize, Workers AI, KV). Se omiten dependencias de otros proveedores cloud como AWS.

---

## 1. Núcleo Web y Asistente Edge

### [`kodexArg/kodexarg.com`](https://github.com/kodexArg/kodexarg.com) *(Espejo público: [`kodexArg/Home`](https://github.com/kodexArg/Home))*
* **Propósito:** Portal principal de identidad de Gabriel Cavedal y superficie del asistente **KodexBar**.
* **Stack:**
  * **Framework Frontend / Edge:** Astro 7 con islas interactivas en Svelte 5 runes.
  * **Runtime & Servidor:** Cloudflare Workers (`@astrojs/cloudflare`) ejecutado con **Bun**.
  * **Motor RAG:** Cloudflare Workers AI (`@cf/zai-org/glm-4.7-flash` para generación y `@cf/baai/bge-m3` para embeddings vectoriales) junto a Cloudflare Vectorize (`kodexbar-corpus`).
  * **Rate Limiting / Sesión:** Cloudflare KV (`SESSION`).
* **Estructura y qué encontrar aquí:**
  * `src/pages/`, `src/layouts/`, `src/components/`: Interfaz minimalista de caja única centrada en búsqueda e interacción directa.
  * `src/kodexbar/`: Lógica del motor RAG, pipeline de matching de embeddings, gating de consultas fuera de tópico y resolución determinista de enlaces (`src/kodexbar/destinations.ts` como lista blanca SSOT de URLs sin alucinaciones).
  * `corpus/`: Contenido base bilingüe (español e inglés) estructurado en packs con frontmatter (`id`, `title`, `related`, `tags`) que se compila hacia módulos vectorizables.
  * `templates/`: Plantillas markdown utilizadas para crear contenido estructurado en el corpus:
    * `now-note.TEMPLATE.md`: Estado actual y proyectos activos.
    * `focus-note.TEMPLATE.md`: Notas de enfoque temático.
    * `github-repo-summary.TEMPLATE.md`: Resumen estructurado de repositorios.
    * `interests-note.TEMPLATE.md`: Áreas de interés e investigación.
    * `platzi-course.TEMPLATE.md`: Bitácoras y certificaciones de cursos.

---

## 2. Sistema de Diseño y Tokens

### [`kodexArg/design.kodexarg.com`](https://github.com/kodexArg/design.kodexarg.com)
* **Propósito:** Sistema de diseño unificado y SSOT de tokens visuales consumido por todos los subdominios `*.kodexarg.com`.
* **Stack:** Astro + Svelte 5 + Bun + Cloudflare Pages/Workers.
* **Estructura y qué encontrar aquí:**
  * `src/styles/tokens.css`: Variables CSS globales (paleta dark liminal, acentos, tipografía, radios y elevaciones).
  * `src/components/`: Componentes base en Svelte 5 runes y Astro:
    * `CandleLink`: Enlaces atmosféricos con animación y temperatura de color en *hover*.
    * `Wordmark`: Identidad tipográfica y marca de prompt de `kodexArg`.
  * `src/styles/report.css` + `docs/report-lineage/`: **Sistema de Reportes HTML** (linaje de reportes móviles y desktop para compartir resúmenes ejecutivos vía mensajería o web con soporte de diagramas Mermaid y validación estructurada).

---

## 3. Plantillas de Código y Arquitectura (Templates)

### [`kodexArg/harness-default`](https://github.com/kodexArg/harness-default)
* **Propósito:** Plantilla base de gobernanza y harness agnóstico para proyectos guiados por especificación (SDD: PRD → Constitución → ADRs → BDDs → Aserciones → Tests → Código).
* **Qué encontrar aquí:**
  * Jerarquía constitucional y gestión de ADRs (`adrs/`).
  * Formatos y memoria de comportamiento BDD (`bdds/`).
  * Catálogo de bots y guardianes (`kbot-*`, `kwf-*`).
  * Hooks de verificación y scripts de ciclo de desarrollo (`hooks/`, `cicd/`).

### [`kodexArg/astro-drf-aws`](https://github.com/kodexArg/astro-drf-aws) *(Referencia de Patrón Fullstack Astro + DRF)*
* **Propósito:** Referencia de integración desacoplada entre un frontend moderno SSR (Astro + Svelte) y una API robusta en Python.
* **Stack Lógico:**
  * **Frontend:** Astro 7 (SSR / Hybrid) con islas de componentes reactivos en Svelte 5.
  * **Backend:** Django 6 + Django REST Framework (DRF) para autenticación, modelos relacionales y endpoints de negocio.
* **Patrones útiles:** Estructuración de llamadas tipadas desde endpoints Astro hacia servicios REST en Django/DRF.

### [`kodexArg/template-angular-21-csr-primeng`](https://github.com/kodexArg/template-angular-21-csr-primeng) / [`kodexArg/kdx-ng-template`](https://github.com/kodexArg/kdx-ng-template)
* **Propósito:** Plantillas para aplicaciones cliente ricas (SPA/CSR).
* **Stack:** Angular 21, Signals, PrimeNG 21, Tailwind CSS v4 y Vitest.

---

## 4. Ecosistema de Agentes y Skills

### [`kodexArg/skills-and-agent-teams`](https://github.com/kodexArg/skills-and-agent-teams)
* **Propósito:** Repositorio centralizado de skills y configuraciones de agentes de `kodexArg`.
* **Skills destacados:**
  * `k-report` / `k-reporte`: Generación y formateo de reportes HTML/Markdown con linaje de diseño.
  * `k-live-doc` & `k-markdown-vault`: Mantenimiento y navegación del grafo de documentación y wikilinks en Obsidian.
  * `k-orchestrator` / `k-triage-and-fix`: Automatización del ciclo de tareas (issue → rama aislada → TDD → PR).
  * `cowsay`: Renderer determinista de mensajes en ASCII art vía Python stdlib.
