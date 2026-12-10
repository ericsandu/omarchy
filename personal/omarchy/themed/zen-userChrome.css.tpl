/* Zen browser chrome from the current Omarchy theme: one background for sidebar, toolbar
   and window frame (replaces Zen's workspace gradient), faint accent for selected tabs.
   Zen reads userChrome.css at startup: restart Zen after a theme switch. */
:root {
  --zen-primary-color: {{ accent }} !important;
  --zen-branding-dark: {{ background }} !important;
  --zen-branding-paper: {{ background }} !important;
  --zen-main-browser-background: {{ background }} !important;
  --zen-main-browser-background-toolbar: {{ background }} !important;
  --zen-themed-toolbar-bg-transparent: {{ background }} !important;
  --zen-dialog-background: {{ dark_background }} !important;
  --zen-colors-primary: {{ mix accent background 82% }} !important;
  --zen-colors-secondary: {{ mix accent background 72% }} !important;
  --zen-colors-tertiary: {{ background }} !important;
  --zen-colors-hover-bg: {{ mix accent background 88% }} !important;
  --zen-colors-primary-foreground: {{ bright_foreground }} !important;
  --zen-colors-border: {{ mix muted background 45% }} !important;
  --zen-colors-input-bg: {{ lighter_background }} !important;
  --zen-urlbar-background: {{ lighter_background }} !important;
  --toolbar-field-background-color: {{ lighter_background }} !important;
  --toolbar-field-color: {{ foreground }} !important;
  --toolbar-color: {{ foreground }} !important;
  --toolbox-textcolor: {{ foreground }} !important;
  --arrowpanel-background: {{ dark_background }} !important;
  --arrowpanel-color: {{ foreground }} !important;
  --arrowpanel-border-color: {{ mix muted background 45% }} !important;
  --tab-selected-bgcolor: {{ mix accent background 82% }} !important;
  --tab-selected-textcolor: {{ bright_foreground }} !important;
  --focus-outline-color: {{ accent }} !important;
}

/* Zen's gradient generator sets the background variables inline on these elements,
   so overriding them on :root alone never reaches the painted layers. */
#zen-browser-background,
.zen-toolbar-background {
  --zen-main-browser-background: {{ background }} !important;
  --zen-main-browser-background-old: {{ background }} !important;
  --zen-main-browser-background-toolbar: {{ background }} !important;
  --zen-main-browser-background-toolbar-old: {{ background }} !important;
}
#zen-browser-background::before,
#zen-browser-background::after,
.zen-toolbar-background::before,
.zen-toolbar-background::after {
  background: {{ background }} !important;
}
#zen-browser-background .zen-browser-grain,
.zen-toolbar-background .zen-browser-grain {
  display: none !important;
}
