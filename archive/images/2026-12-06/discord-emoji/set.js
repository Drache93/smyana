// Each emoji: 128x128 SVG body
const O = '#1d140f'; // outline
const lob = (mood) => `
 <g stroke="#0f2236" stroke-width="4" stroke-linejoin="round" stroke-linecap="round">
  <!-- antennae -->
  <path d="M54 38 C40 20 30 12 14 8" fill="none" stroke="#2b5f96" stroke-width="3"/>
  <path d="M74 38 C88 20 98 12 114 8" fill="none" stroke="#2b5f96" stroke-width="3"/>
  ${mood==='yay' ? `
  <!-- arms up -->
  <path d="M46 70 L30 50" fill="none" stroke="#2b5f96" stroke-width="9"/>
  <path d="M82 70 L98 50" fill="none" stroke="#2b5f96" stroke-width="9"/>
  <path d="M30 52 C14 46 10 26 20 14 C24 26 30 30 34 30 C30 22 32 14 38 10 C44 22 42 42 30 52Z" fill="#3d7fc4"/>
  <path d="M98 52 C114 46 118 26 108 14 C104 26 98 30 94 30 C98 22 96 14 90 10 C84 22 86 42 98 52Z" fill="#3d7fc4"/>` : `
  <!-- arms out sideways, panicking -->
  <path d="M46 74 L26 72" fill="none" stroke="#2b5f96" stroke-width="9"/>
  <path d="M82 74 L102 72" fill="none" stroke="#2b5f96" stroke-width="9"/>
  <path d="M26 74 C10 76 2 64 4 50 C12 58 18 60 22 58 C14 54 12 46 14 40 C24 46 32 62 26 74Z" fill="#3d7fc4"/>
  <path d="M102 74 C118 76 126 64 124 50 C116 58 110 60 106 58 C114 54 116 46 114 40 C104 46 96 62 102 74Z" fill="#3d7fc4"/>`}
  <!-- tail fan -->
  <path d="M50 112 L42 124 L56 120 L64 126 L72 120 L86 124 L78 112Z" fill="#3d7fc4"/>
  <!-- body segments -->
  <rect x="50" y="94" width="28" height="20" rx="8" fill="#3d7fc4"/>
  <ellipse cx="64" cy="72" rx="22" ry="30" fill="#3d7fc4"/>
  <!-- eye stalks -->
  <path d="M56 46 L50 34 M72 46 L78 34" fill="none" stroke="#2b5f96" stroke-width="5"/>
 </g>
 <path d="M54 62 C58 56 70 56 74 62" fill="none" stroke="#8fbfdf" stroke-width="3" stroke-linecap="round" opacity=".7"/>
 <path d="M52 100 H76" stroke="#0f2236" stroke-width="3"/>
 ${mood==='yay' ? `
 <circle cx="49" cy="32" r="7" fill="#fff" stroke="#0f2236" stroke-width="3"/><circle cx="79" cy="32" r="7" fill="#fff" stroke="#0f2236" stroke-width="3"/>
 <path d="M45 33 Q49 28 53 33 M75 33 Q79 28 83 33" fill="none" stroke="#0f2236" stroke-width="3" stroke-linecap="round"/>
 <path d="M54 78 Q64 90 74 78 Z" fill="#0f2236"/>
 <path d="M58 82 Q64 86 70 82" fill="none" stroke="#e8706a" stroke-width="3"/>` : `
 <circle cx="49" cy="30" r="9" fill="#fff" stroke="#0f2236" stroke-width="3"/><circle cx="79" cy="30" r="9" fill="#fff" stroke="#0f2236" stroke-width="3"/>
 <circle cx="49" cy="30" r="2.5" fill="#0f2236"/><circle cx="79" cy="30" r="2.5" fill="#0f2236"/>
 <ellipse cx="64" cy="82" rx="7" ry="9" fill="#0f2236"/>
 <path d="M96 18 C92 26 90 30 94 34 C98 36 102 32 100 26 Z" fill="#9fd8ff" stroke="#0f2236" stroke-width="3"/>
 <path d="M8 20 l6 -6 M8 30 l9 -2 M118 88 l-6 4" stroke="#fff" stroke-width="3" stroke-linecap="round"/>`}
`;

const amber = '#ffb23e', red = '#ff4a3d';
const glow = `<defs><filter id="g" x="-30%" y="-30%" width="160%" height="160%"><feGaussianBlur stdDeviation="2.2" result="b"/><feMerge><feMergeNode in="b"/><feMergeNode in="SourceGraphic"/></feMerge></filter></defs>`;

module.exports = {
  haidut_tip: `
  <g stroke="${O}" stroke-width="4" stroke-linejoin="round" stroke-linecap="round">
   <!-- shirt + red sash collar -->
   <path d="M22 128 C24 108 40 100 64 100 C88 100 104 108 106 128Z" fill="#f2eadb"/>
   <path d="M50 100 L64 118 L78 100" fill="#c8302c"/>
   <!-- head -->
   <ellipse cx="62" cy="74" rx="28" ry="30" fill="#e2a67c"/>
   <!-- hair under lifted hat -->
   <path d="M35 66 C36 46 50 40 62 40 C76 40 88 46 89 66 C82 56 72 52 62 52 C50 52 42 56 35 66Z" fill="#3b2516"/>
   <!-- lifted kalpak, tilted -->
   <g transform="rotate(-16 70 26)">
    <path d="M46 34 L48 10 C58 4 82 4 92 10 L94 34 C80 38 60 38 46 34Z" fill="#2a1d16"/>
    <path d="M52 16 l4 -4 M62 12 l3 -4 M74 12 l3 -4 M84 14 l3 -4 M54 26 l4 -3 M70 24 l4 -3 M84 26 l4 -3" stroke="#6b5444" stroke-width="2.5"/>
    <path d="M90 10 C98 14 102 22 98 30 L92 26Z" fill="#c8302c"/>
   </g>
   <!-- arm and hand on brim -->
   <path d="M90 104 C100 92 102 72 100 52 L112 54 C116 76 112 100 102 112Z" fill="#f2eadb"/>
   <path d="M100 52 C96 44 98 34 104 32 L112 34 C116 38 114 48 110 54Z" fill="#e2a67c"/>
   <path d="M104 33 l-4 -6 M109 33 l-2 -7" fill="none"/>
   <!-- moustache -->
   <path d="M62 86 C54 80 44 80 38 86 C34 90 30 88 30 82 C30 90 38 96 48 92 C54 90 58 90 62 88 C66 90 70 90 76 92 C86 96 94 90 94 82 C94 88 90 90 86 86 C80 80 70 80 62 86Z" fill="#3b2516"/>
  </g>
  <!-- happy closed eyes + brows -->
  <path d="M46 72 Q52 66 58 72 M68 72 Q74 66 80 72" fill="none" stroke="${O}" stroke-width="4" stroke-linecap="round"/>
  <path d="M44 62 L58 60 M68 60 L82 62" stroke="#3b2516" stroke-width="4" stroke-linecap="round"/>
  <ellipse cx="44" cy="82" rx="5" ry="3" fill="#e87a6a" opacity=".6"/><ellipse cx="82" cy="82" rx="5" ry="3" fill="#e87a6a" opacity=".6"/>
  `,

  wolf_howl: `
  <defs><radialGradient id="sky" cx="0.65" cy="0.3" r="0.8"><stop offset="0" stop-color="#7f9cc0"/><stop offset="1" stop-color="#2c4466"/></radialGradient></defs><circle cx="64" cy="64" r="60" fill="url(#sky)"/>
  <circle cx="82" cy="40" r="24" fill="#f3ecd2"/>
  <circle cx="74" cy="34" r="4" fill="#ddd3b0"/><circle cx="90" cy="48" r="5" fill="#ddd3b0"/>
  <!-- hill -->
  <path d="M4 104 C30 92 70 94 124 104 L120 120 C90 126 40 126 8 120Z" fill="#0d1620"/>
  <!-- howling wolf, sitting, snout up -->
  <path d="M34 106 C30 92 32 78 40 68 C42 60 44 52 48 46 L46 34 L54 42 L60 28 C62 26 66 26 66 30 L64 36 C68 36 72 34 74 30 L76 32 C74 38 70 42 64 46 C62 54 62 62 66 70 C72 80 74 94 70 106Z" fill="#0d1620"/>
  <path d="M34 106 C24 104 18 96 16 86 C22 94 30 96 36 94Z" fill="#0d1620"/>
  <path d="M84 20 q6 -4 10 0 M92 12 q6 -4 12 0" fill="none" stroke="#f3ecd2" stroke-width="3" stroke-linecap="round" opacity=".8"/>
  `,

  bear_hi: `
  <g stroke="${O}" stroke-width="4" stroke-linejoin="round" stroke-linecap="round">
   <circle cx="34" cy="48" r="14" fill="#6d4126"/><circle cx="34" cy="48" r="6" fill="#b7835a" stroke="none"/>
   <circle cx="90" cy="48" r="14" fill="#6d4126"/><circle cx="90" cy="48" r="6" fill="#b7835a" stroke="none"/>
   <path d="M18 128 C14 100 24 52 62 50 C100 52 110 100 106 128Z" fill="#6d4126"/>
   <ellipse cx="62" cy="96" rx="22" ry="16" fill="#c79a6c"/>
   <ellipse cx="62" cy="88" rx="9" ry="6" fill="#1d140f"/>
   <path d="M62 94 V102 M54 104 Q62 110 70 104" fill="none"/>
   <!-- waving paw -->
   <path d="M98 128 L104 88 C104 74 124 72 124 88 L118 128Z" fill="#6d4126"/>
   <ellipse cx="114" cy="92" rx="6" ry="5" fill="#c79a6c" stroke="none"/>
  </g>
  <circle cx="48" cy="74" r="5" fill="${O}"/><circle cx="76" cy="74" r="5" fill="${O}"/>
  <circle cx="50" cy="72" r="1.6" fill="#fff"/><circle cx="78" cy="72" r="1.6" fill="#fff"/>
  <path d="M106 66 Q114 60 122 64 M100 58 Q106 50 114 50" fill="none" stroke="#fff" stroke-width="3" stroke-linecap="round"/>
  `,

  campfire: `
  <g stroke="${O}" stroke-width="4" stroke-linejoin="round" stroke-linecap="round">
   <path d="M14 104 L108 120 L112 110 L18 94Z" fill="#7a4a2c"/>
   <path d="M114 104 L20 120 L16 110 L110 94Z" fill="#8c5634"/>
   <path d="M64 100 C34 98 30 74 42 56 C44 66 50 70 52 66 C46 48 56 30 70 20 C68 36 78 42 82 52 C86 46 86 40 84 34 C100 50 100 96 64 100Z" fill="#ff7a1a"/>
   <path d="M64 98 C48 96 46 82 54 70 C56 76 60 78 62 74 C60 64 64 56 72 50 C72 60 78 66 80 72 C84 86 78 98 64 98Z" fill="#ffd23f" stroke-width="3"/>
  </g>
  <circle cx="30" cy="40" r="3" fill="#ffb23e"/><circle cx="98" cy="26" r="2.5" fill="#ffd23f"/><circle cx="104" cy="56" r="2" fill="#ff7a1a"/><circle cx="24" cy="66" r="2" fill="#ffd23f"/>
  `,

  chestnut: `
  <g stroke="${O}" stroke-width="4" stroke-linejoin="round" stroke-linecap="round">
   <path d="M64 46 C96 46 112 74 106 98 C102 114 86 122 64 122 C42 122 26 114 22 98 C16 74 32 46 64 46Z" fill="#7b3f1d"/>
   <path d="M28 100 C34 116 94 116 100 100 C96 108 34 108 28 100Z" fill="#d8b98a"/>
   <!-- X cut peeled open -->
   <path d="M64 50 L48 64 L60 70 L64 84 L68 70 L80 64Z" fill="#f2d48a"/>
   <path d="M48 64 L40 54 M80 64 L88 54" fill="none"/>
  </g>
  <path d="M44 62 C42 74 40 84 42 92" stroke="#a9643a" stroke-width="4" fill="none" stroke-linecap="round" opacity=".8"/>
  <!-- steam -->
  <path d="M48 38 C40 30 56 24 48 14 M64 34 C56 24 72 18 64 6 M80 38 C72 30 88 24 80 14" fill="none" stroke="#e9e4da" stroke-width="5" stroke-linecap="round"/>
  `,

  lobster_yay: lob('yay'),
  lobster_panic: lob('panic'),

  creel_full: `
  <!-- lobster bits poking out -->
  <g stroke="#0f2236" stroke-width="4" stroke-linejoin="round" stroke-linecap="round">
   <path d="M60 50 C54 30 40 16 22 10" fill="none" stroke="#2b5f96" stroke-width="3"/>
   <path d="M70 50 C78 26 94 14 112 12" fill="none" stroke="#2b5f96" stroke-width="3"/>
   <path d="M38 56 C26 44 28 26 38 20 C40 30 44 34 48 34 C46 26 50 20 56 18 C60 32 52 48 44 58Z" fill="#3d7fc4"/>
   <path d="M90 56 C102 44 100 26 90 20 C88 30 84 34 80 34 C82 26 78 20 72 18 C68 32 76 48 84 58Z" fill="#3d7fc4"/>
   <ellipse cx="64" cy="56" rx="14" ry="10" fill="#3d7fc4"/>
  </g>
  <!-- basket -->
  <g stroke="${O}" stroke-width="4" stroke-linejoin="round">
   <path d="M18 56 H110 L100 120 H28Z" fill="#b98a4e"/>
   <path d="M22 72 H106 M24 88 H104 M26 104 H102" stroke="#7d5628" stroke-width="3.5" fill="none"/>
   <path d="M40 58 L42 118 M58 58 L58 118 M74 58 L72 118 M90 58 L86 118" stroke="#7d5628" stroke-width="3" fill="none"/>
   <rect x="14" y="50" width="100" height="10" rx="5" fill="#d7a866"/>
  </g>
  `,

  ds_locked: `${glow}
  <g filter="url(#g)" fill="none" stroke-linecap="round" stroke-linejoin="round">
   <path d="M10 34 V10 H34 M94 10 H118 V34 M118 94 V118 H94 M34 118 H10 V94" stroke="${amber}" stroke-width="7"/>
   <path d="M24 64 C36 44 56 40 58 64 C56 88 36 84 24 64Z M70 64 C72 40 92 44 104 64 C92 84 72 88 70 64Z" stroke="${red}" stroke-width="5"/>
   <circle cx="46" cy="64" r="6" fill="${red}" stroke="none"/><circle cx="88" cy="64" r="6" fill="${red}" stroke="none"/>
  </g>
  `,

  ds_alarm: `${glow}
  <g filter="url(#g)" fill="none" stroke-linecap="round" stroke-linejoin="round">
   <path d="M34 98 V70 C34 46 94 46 94 70 V98" stroke="${red}" stroke-width="7" fill="#5a0f0b"/>
   <path d="M50 70 C50 60 58 56 64 56" stroke="#ffb0a8" stroke-width="5"/>
   <path d="M22 98 H106 V114 H22Z" stroke="${amber}" stroke-width="7"/>
   <path d="M64 30 V12 M30 44 L18 32 M98 44 L110 32 M18 70 H6 M110 70 H122" stroke="${amber}" stroke-width="7"/>
  </g>
  `,

  ds_jump: `${glow}
  <g filter="url(#g)" fill="none" stroke-linecap="round" stroke-linejoin="round">
   <path d="M6 44 H40 M2 64 H34 M8 84 H42 M20 34 H44 M18 94 H46" stroke="${amber}" stroke-width="4" opacity=".7"/>
   <path d="M52 40 L120 64 L52 88 L62 64Z" stroke="${amber}" stroke-width="7"/>
   <path d="M62 64 H120 M52 40 L80 64 L52 88" stroke="${amber}" stroke-width="3.5"/>
  </g>
  `,
};
