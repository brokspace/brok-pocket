---
title: Encode output for its context and keep templates auto-escaping
kind: fact
tags: [constraint, xss]
---

Let the template engine or framework escape by default (React, Jinja2 autoescape, Razor). Treat raw-HTML APIs
(`dangerouslySetInnerHTML`, `innerHTML`, `|safe`, `v-html`) as a review flag; sanitize with a maintained HTML
sanitizer when rich text is required. Encode for the right context: HTML body, attribute, URL, JavaScript, CSS.
Add a Content Security Policy as defence in depth. Why: XSS (CWE-79) is the top web weakness.
