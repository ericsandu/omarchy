<svg xmlns="http://www.w3.org/2000/svg" width="512" height="512" viewBox="0 0 512 512">
  <title>Feishin</title>
  <desc>Feishin's pale chevron and ring on its disc, in the theme's colors, with hard shadows.</desc>
  <defs>
    <linearGradient id="main" x1="0" y1="0" x2="1" y2="1">
      <stop stop-color="{{ icon_main }}"/>
      <stop offset="1" stop-color="{{ icon_main_end }}"/>
    </linearGradient>
    <path id="logo" d="M74.5 365.1C61.9 359.4 56.0 343.4 61.9 331.0C65.2 323.8 238.7 150.9 245.5 147.9C252.1 145.0 259.9 145.0 266.5 147.9C273.4 150.9 445.7 322.6 449.7 330.5C460.6 351.6 437.9 374.8 416.0 364.9C409.2 361.8 304.7 257.3 305.6 254.5C306.9 250.4 307.2 235.2 306.1 229.9C299.3 197.2 262.2 180.2 231.5 195.8C219.9 201.6 208.7 216.6 205.9 229.9C204.8 235.2 205.1 250.4 206.4 254.5C207.3 257.3 102.8 361.8 96.0 364.9C90.1 367.6 80.1 367.7 74.5 365.1ZM201.5 334.0L183.7 316.1L195.7 303.3C202.4 296.3 210.7 287.6 214.3 284.2L220.7 277.8L225.6 281.5C242.8 294.6 267.1 295.1 285.0 282.6L291.5 278.1L297.8 284.3C301.3 287.7 309.6 296.3 316.3 303.3L328.3 316.1L310.5 334.0L292.7 351.9L281.6 341.3C269.1 329.4 264.6 326.8 256.0 326.8C247.7 326.8 243.5 329.2 230.7 341.2L219.3 351.8L201.5 334.0ZM246.1 259.8C233.8 253.7 230.7 235.9 240.2 226.1C259.3 206.5 289.0 231.7 273.0 253.8C267.3 261.7 255.3 264.4 246.1 259.8Z"/>
  </defs>
  <g transform="translate(256 256) scale(1.2) translate(-256 -256)">
    <!-- The disc in the main color; one hard shadow, as 1Password's disc. -->
    <circle cx="256" cy="264" r="190" fill="{{ icon_shadow }}"/>
    <circle cx="256" cy="256" r="190" fill="url(#main)"/>
    <!-- The glyph in the theme background, dark on dark themes and light on light ones, with its own hard shadow; its ring is a hole, so the disc shows through. -->
    <g transform="translate(256 256) scale(0.76) translate(-256 -256)">
      <use href="#logo" fill="{{ icon_shadow }}" transform="translate(0 8)"/>
      <use href="#logo" fill="{{ background }}"/>
    </g>
  </g>
</svg>
