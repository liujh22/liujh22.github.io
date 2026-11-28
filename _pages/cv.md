---
layout: page
permalink: /cv/
title: CV
nav: true
nav_order: 5
---

<!-- Two versions of the CV, built from cv/main.tex (academic) and cv/industry/main.tex (industry) by cv/render_cv.sh.
     The links work without JavaScript (they open the PDF); assets/js/cv-switch.js turns them into a switch
     for the viewer below. /cv/#industry opens the industry version directly. -->
<style>
  .cv-toolbar {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    justify-content: space-between;
    gap: 0.5rem 1rem;
    margin-bottom: 0.75rem;
  }
  .cv-switch {
    display: inline-flex;
    border: 1px solid var(--global-theme-color);
    border-radius: 999px;
    overflow: hidden;
  }
  .cv-switch a.cv-switch__option {
    padding: 0.35rem 1.1rem;
    color: var(--global-theme-color);
    text-decoration: none;
    transition:
      background-color 0.15s ease,
      color 0.15s ease;
  }
  .cv-switch a.cv-switch__option:hover {
    background-color: var(--global-divider-color);
    text-decoration: none;
  }
  .cv-switch a.cv-switch__option.is-active {
    background-color: var(--global-theme-color);
    color: var(--global-bg-color);
  }
  .cv-switch a.cv-switch__option:focus-visible {
    outline: 2px solid var(--global-hover-color);
    outline-offset: -3px;
  }
</style>

<div class="cv-toolbar">
  <div class="cv-switch" role="group" aria-label="CV version">
    <a class="cv-switch__option is-active" href="{{ '/assets/pdf/Jiahuan_s_CV.pdf' | relative_url }}" data-cv-version="academic" aria-current="true">Academic CV</a>
    <a class="cv-switch__option" href="{{ '/assets/pdf/Jiahuan_Liu_Resume.pdf' | relative_url }}" data-cv-version="industry">Industry Résumé</a>
  </div>
  <a id="cv-open" href="{{ '/assets/pdf/Jiahuan_s_CV.pdf' | relative_url }}" target="_blank" rel="noopener">Open PDF in a new tab</a>
</div>

<iframe id="cv-frame" title="Academic CV (PDF)" src="{{ '/assets/pdf/Jiahuan_s_CV.pdf' | relative_url }}" width="100%" height="800px" style="border: none;">
</iframe>

<script src="{{ '/assets/js/cv-switch.js' | relative_url | bust_file_cache }}"></script>
