@import url('https://mwittrien.github.io/BetterDiscordAddons/Themes/DiscordRecolor/DiscordRecolor.css');

/* Discord recolor from the current Omarchy theme (replaces wallbash's discord.dcol). */
:root {
  --accentcolor: {{ accent_rgb }};
  --accentcolor2: {{ mix_rgb accent background 60% }};
  --linkcolor: {{ blue_rgb }};
  --mentioncolor: {{ mix_rgb accent background 30% }};
  --textbrightest: {{ bright_foreground_rgb }};
  --textbrighter: {{ foreground_rgb }};
  --textbright: {{ light_foreground_rgb }};
  --textdark: {{ mix_rgb foreground background 35% }};
  --textdarker: {{ mix_rgb foreground background 55% }};
  --textdarkest: {{ mix_rgb foreground background 75% }};

  /* One background for server list, channel list, top bar and content, as wallbash had it;
     the accent background (Active Now cards, hovers) stays a faint accent tint. */
  --backgroundaccent: {{ mix_rgb accent background 85% }};
  --backgroundprimary: {{ background_rgb }};
  --backgroundsecondary: {{ background_rgb }};
  --backgroundsecondaryalt: {{ background_rgb }};
  --backgroundtertiary: {{ background_rgb }};
  --backgroundfloating: {{ dark_background_rgb }};
  --settingsicons: 0;
}

::-webkit-scrollbar {
  width: 10px !important;
}

::-webkit-scrollbar-thumb {
  border-radius: 500px !important;
  background: rgba(var(--accentcolor), 0.7) !important;
  background-clip: content-box !important;
  border: 2px solid transparent !important;
}
