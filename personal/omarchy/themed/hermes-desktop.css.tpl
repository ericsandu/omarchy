/* Hermes desktop: one background for sidebar, title bar and chat (no neutral-grey blend),
   faint accent tints for bubbles and hovers. Appended to Omarchy's Hermes skin as customCSS. */
:root, :root.dark {
  --ui-bg-chrome: {{ background }} !important;
  --ui-bg-sidebar: {{ background }} !important;
  --ui-bg-editor: {{ background }} !important;
  --ui-bg-elevated: {{ dark_background }} !important;
  --theme-bubble-seed: {{ mix background accent 10% }} !important;
  --theme-mix-bubble: 100% !important;
  --dt-border: {{ mix muted background 45% }} !important;
  --dt-sidebar-border: {{ mix muted background 45% }} !important;
  --dt-user-bubble-border: {{ mix muted background 45% }} !important;
}
