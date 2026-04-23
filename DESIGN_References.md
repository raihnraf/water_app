usage page:

<!DOCTYPE html>

<html class="light" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>TKR SuperApp - Usage Dashboard</title>
<!-- Google Fonts -->
<link href="https://fonts.googleapis.com" rel="preconnect"/>
<link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&amp;family=Manrope:wght@500;600;700;800&amp;display=swap" rel="stylesheet"/>
<!-- Material Symbols -->
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<!-- Tailwind CSS -->
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<!-- Tailwind Theme Config -->
<script id="tailwind-config">
      tailwind.config = {
        darkMode: "class",
        theme: {
          extend: {
            "colors": {
                    "primary": "#001e40",
                    "surface-container-lowest": "#ffffff",
                    "surface": "#f9f9ff",
                    "surface-bright": "#f9f9ff",
                    "surface-container-high": "#dee8ff",
                    "outline": "#737780",
                    "on-secondary-container": "#006e70",
                    "on-primary-fixed-variant": "#1f477b",
                    "on-secondary-fixed": "#002020",
                    "tertiary": "#1b1f21",
                    "surface-dim": "#cfdaf1",
                    "inverse-surface": "#263142",
                    "on-surface-variant": "#43474f",
                    "on-tertiary-fixed-variant": "#434749",
                    "primary-fixed": "#d5e3ff",
                    "on-secondary": "#ffffff",
                    "surface-container": "#e7eeff",
                    "primary-container": "#003366",
                    "on-error-container": "#93000a",
                    "on-primary": "#ffffff",
                    "secondary-container": "#56f5f8",
                    "tertiary-fixed-dim": "#c4c7c9",
                    "secondary-fixed": "#5af8fb",
                    "inverse-on-surface": "#ebf1ff",
                    "on-tertiary-fixed": "#181c1e",
                    "on-primary-container": "#799dd6",
                    "surface-container-highest": "#d8e3fa",
                    "secondary-fixed-dim": "#2ddbde",
                    "on-surface": "#111c2c",
                    "tertiary-fixed": "#e0e3e5",
                    "error": "#ba1a1a",
                    "surface-variant": "#d8e3fa",
                    "background": "#f9f9ff",
                    "on-error": "#ffffff",
                    "on-secondary-fixed-variant": "#004f51",
                    "outline-variant": "#c3c6d1",
                    "on-tertiary-container": "#999c9e",
                    "primary-fixed-dim": "#a7c8ff",
                    "on-tertiary": "#ffffff",
                    "on-background": "#111c2c",
                    "tertiary-container": "#303436",
                    "on-primary-fixed": "#001b3c",
                    "inverse-primary": "#a7c8ff",
                    "surface-container-low": "#f0f3ff",
                    "error-container": "#ffdad6",
                    "surface-tint": "#3a5f94",
                    "secondary": "#00696b"
            },
            "borderRadius": {
                    "DEFAULT": "0.25rem",
                    "lg": "0.5rem",
                    "xl": "0.75rem",
                    "full": "9999px"
            },
            "spacing": {
                    "base": "4px",
                    "margin-desktop": "48px",
                    "xs": "4px",
                    "gutter": "16px",
                    "md": "16px",
                    "margin-mobile": "16px",
                    "sm": "8px",
                    "lg": "24px",
                    "xl": "32px"
            },
            "fontFamily": {
                    "h3": ["Manrope"],
                    "label-caps": ["Inter"],
                    "body-sm": ["Inter"],
                    "h2": ["Manrope"],
                    "body-lg": ["Inter"],
                    "h1": ["Manrope"],
                    "body-md": ["Inter"]
            },
            "fontSize": {
                    "h3": ["20px", { "lineHeight": "28px", "fontWeight": "600" }],
                    "label-caps": ["12px", { "lineHeight": "16px", "letterSpacing": "0.05em", "fontWeight": "600" }],
                    "body-sm": ["14px", { "lineHeight": "20px", "fontWeight": "400" }],
                    "h2": ["24px", { "lineHeight": "32px", "fontWeight": "600" }],
                    "body-lg": ["18px", { "lineHeight": "28px", "fontWeight": "400" }],
                    "h1": ["32px", { "lineHeight": "40px", "fontWeight": "700" }],
                    "body-md": ["16px", { "lineHeight": "24px", "fontWeight": "400" }]
            }
          }
        }
      }
    </script>
<style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
        .icon-fill {
            font-variation-settings: 'FILL' 1, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
        
        /* Custom scrollbar for horizontal sections if needed */
        .hide-scrollbar::-webkit-scrollbar {
            display: none;
        }
        .hide-scrollbar {
            -ms-overflow-style: none;
            scrollbar-width: none;
        }
    </style>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
  </head>
<body class="bg-background text-on-background antialiased min-h-screen flex flex-col font-body-md text-body-md">
<!-- TopAppBar -->
<header class="bg-white/80 dark:bg-slate-900/80 backdrop-blur-md font-['Manrope'] text-sm font-medium tracking-tight docked full-width top-0 sticky z-50 border-b border-slate-100 dark:border-slate-800 shadow-[0px_4px_20px_rgba(0,51,102,0.08)] transition-all duration-300 ease-in-out">
<div class="flex justify-between items-center w-full px-4 h-16 max-w-7xl mx-auto">
<!-- Leading / Brand -->
<div class="flex items-center gap-sm">
<img alt="User profile avatar" class="w-8 h-8 rounded-full object-cover border border-outline-variant" data-alt="Close up portrait of a young professional smiling softly in a brightly lit modern office with subtle blue background blur" src="https://lh3.googleusercontent.com/aida-public/AB6AXuAh4OssDYhrUfQMzt_COLS6ghaeIPZYg9xAgfAnVzKnpq7xS806dmnMOpM5YXMD3i_VnADBuVJet6LuwmbAiJ2geK0JxjxFDr2o5wWORuksP8xTxe1SFeY4p3h_Ottw5qa7yh-X5VSu2ZDnQFfBmQMw3KP30dmPpMFvx5j3Tggvpy8rW-ObgDdJV5AjhIdfIeUTmpDmOwHIV-lvxiw6-hWhG0GBpQA-AbJk0fkHYdc7lLmbsrnCOIooFJ0wKDjkc3R1L0ZRYm3_weI"/>
<span class="text-xl font-extrabold text-blue-900 dark:text-white">TKR SuperApp</span>
</div>
<!-- Desktop Navigation Cluster (Hidden on Mobile) -->
<nav class="hidden md:flex items-center gap-md">
<a class="text-teal-600 dark:text-teal-400 hover:bg-slate-50 dark:hover:bg-slate-800 px-sm py-xs rounded-md transition-all duration-300 ease-in-out" href="#">Usage</a>
<a class="text-slate-500 dark:text-slate-400 hover:bg-slate-50 dark:hover:bg-slate-800 px-sm py-xs rounded-md transition-all duration-300 ease-in-out" href="#">Payments</a>
<a class="text-slate-500 dark:text-slate-400 hover:bg-slate-50 dark:hover:bg-slate-800 px-sm py-xs rounded-md transition-all duration-300 ease-in-out" href="#">Scan</a>
<a class="text-slate-500 dark:text-slate-400 hover:bg-slate-50 dark:hover:bg-slate-800 px-sm py-xs rounded-md transition-all duration-300 ease-in-out" href="#">Support</a>
<a class="text-slate-500 dark:text-slate-400 hover:bg-slate-50 dark:hover:bg-slate-800 px-sm py-xs rounded-md transition-all duration-300 ease-in-out" href="#">Profile</a>
</nav>
<!-- Trailing -->
<button class="text-blue-900 dark:text-blue-50 hover:bg-slate-50 dark:hover:bg-slate-800 p-xs rounded-full transition-all duration-300 ease-in-out flex items-center justify-center">
<span class="material-symbols-outlined icon-fill">notifications</span>
</button>
</div>
</header>
<!-- Main Content Canvas -->
<main class="flex-grow w-full max-w-7xl mx-auto px-margin-mobile md:px-margin-desktop py-xl pb-24 md:pb-xl space-y-lg">
<!-- Header & Controls -->
<section class="flex flex-col md:flex-row md:items-end justify-between gap-md">
<div>
<h1 class="font-h1 text-h1 text-primary">Water Usage</h1>
<p class="font-body-lg text-body-lg text-on-surface-variant mt-xs">Track and manage your household consumption.</p>
</div>
<!-- Toggle -->
<div class="inline-flex bg-surface-container-high rounded-lg p-xs items-center">
<button class="font-label-caps text-label-caps px-md py-sm rounded-md bg-primary text-on-primary shadow-sm transition-all">Monthly</button>
<button class="font-label-caps text-label-caps px-md py-sm rounded-md text-on-surface-variant hover:text-primary transition-all">Weekly</button>
</div>
</section>
<!-- Bento Grid Layout -->
<section class="grid grid-cols-1 md:grid-cols-12 gap-gutter md:gap-lg">
<!-- Main Chart Card (Hero Module) -->
<div class="md:col-span-8 bg-surface-container-lowest rounded-xl p-lg border border-outline-variant shadow-[0px_4px_20px_rgba(0,51,102,0.08)] flex flex-col">
<div class="flex justify-between items-start mb-xl">
<div>
<h2 class="font-h3 text-h3 text-on-surface">Consumption Trends</h2>
<p class="font-body-sm text-body-sm text-on-surface-variant">Gallons per month (2023)</p>
</div>
<button class="text-primary hover:bg-surface-container rounded-full p-xs transition-colors flex items-center">
<span class="material-symbols-outlined">more_horiz</span>
</button>
</div>
<!-- CSS Stylized Chart Placeholder -->
<div class="flex-grow flex items-end justify-between gap-xs h-48 md:h-64 mt-auto border-b border-outline-variant pb-xs relative">
<!-- Y-Axis Lines (Decorative) -->
<div class="absolute inset-0 flex flex-col justify-between pointer-events-none pb-xs">
<div class="w-full border-t border-dashed border-outline-variant/30 h-0"></div>
<div class="w-full border-t border-dashed border-outline-variant/30 h-0"></div>
<div class="w-full border-t border-dashed border-outline-variant/30 h-0"></div>
<div class="w-full h-0"></div>
</div>
<!-- Bars -->
<div class="w-full flex flex-col justify-end items-center group relative z-10">
<div class="w-full max-w-[40px] bg-surface-container-highest rounded-t-sm h-[40%] group-hover:bg-primary-container transition-colors"></div>
<span class="font-label-caps text-label-caps text-on-surface-variant mt-sm">Jan</span>
</div>
<div class="w-full flex flex-col justify-end items-center group relative z-10">
<div class="w-full max-w-[40px] bg-surface-container-highest rounded-t-sm h-[35%] group-hover:bg-primary-container transition-colors"></div>
<span class="font-label-caps text-label-caps text-on-surface-variant mt-sm">Feb</span>
</div>
<div class="w-full flex flex-col justify-end items-center group relative z-10">
<div class="w-full max-w-[40px] bg-surface-container-highest rounded-t-sm h-[45%] group-hover:bg-primary-container transition-colors"></div>
<span class="font-label-caps text-label-caps text-on-surface-variant mt-sm">Mar</span>
</div>
<div class="w-full flex flex-col justify-end items-center group relative z-10">
<div class="w-full max-w-[40px] bg-surface-container-highest rounded-t-sm h-[60%] group-hover:bg-primary-container transition-colors"></div>
<span class="font-label-caps text-label-caps text-on-surface-variant mt-sm">Apr</span>
</div>
<div class="w-full flex flex-col justify-end items-center group relative z-10">
<div class="w-full max-w-[40px] bg-surface-container-highest rounded-t-sm h-[55%] group-hover:bg-primary-container transition-colors"></div>
<span class="font-label-caps text-label-caps text-on-surface-variant mt-sm">May</span>
</div>
<div class="w-full flex flex-col justify-end items-center group relative z-10">
<!-- Current Month Highlight -->
<div class="w-full max-w-[40px] bg-secondary rounded-t-sm h-[75%] shadow-[0_0_15px_rgba(0,105,107,0.4)]"></div>
<span class="font-label-caps text-label-caps text-primary mt-sm font-bold">Jun</span>
</div>
</div>
</div>
<!-- Stats Column -->
<div class="md:col-span-4 flex flex-col gap-gutter md:gap-lg">
<!-- Current Usage Card -->
<div class="bg-surface-container-lowest rounded-xl p-lg border border-outline-variant shadow-[0px_4px_20px_rgba(0,51,102,0.08)] flex-1 flex flex-col justify-center">
<div class="flex items-center gap-sm mb-md">
<div class="w-10 h-10 rounded-full bg-primary-fixed flex items-center justify-center text-primary">
<span class="material-symbols-outlined">water_drop</span>
</div>
<h3 class="font-label-caps text-label-caps text-on-surface-variant uppercase">Current Total Usage</h3>
</div>
<div class="flex items-baseline gap-xs">
<span class="font-h1 text-h1 text-primary">4,250</span>
<span class="font-body-md text-body-md text-on-surface-variant">Gal</span>
</div>
<div class="mt-sm inline-flex items-center gap-xs text-error font-body-sm text-body-sm">
<span class="material-symbols-outlined text-[16px]">trending_up</span>
<span>+12% vs last month</span>
</div>
</div>
<!-- Estimated Bill Card -->
<div class="bg-primary rounded-xl p-lg shadow-[0px_4px_20px_rgba(0,51,102,0.15)] flex-1 flex flex-col justify-center relative overflow-hidden">
<!-- Decorative background element -->
<div class="absolute -right-6 -top-6 w-32 h-32 bg-primary-container rounded-full opacity-50 blur-2xl"></div>
<div class="flex items-center gap-sm mb-md relative z-10">
<div class="w-10 h-10 rounded-full bg-secondary-container flex items-center justify-center text-on-secondary-container">
<span class="material-symbols-outlined">receipt_long</span>
</div>
<h3 class="font-label-caps text-label-caps text-primary-fixed-dim uppercase">Estimated Bill</h3>
</div>
<div class="flex items-baseline gap-xs relative z-10">
<span class="font-h1 text-h1 text-on-primary">$84.50</span>
<span class="font-body-md text-body-md text-primary-fixed-dim">/mo</span>
</div>
<button class="mt-md w-full bg-secondary text-on-secondary font-label-caps text-label-caps py-sm rounded-md hover:bg-secondary/90 transition-colors relative z-10">
                        View Details
                    </button>
</div>
</div>
<!-- Insights Card -->
<div class="md:col-span-12 bg-surface-container-low rounded-xl p-lg border border-outline-variant/50 flex flex-col md:flex-row items-center gap-md">
<div class="w-12 h-12 rounded-full bg-surface-container-high flex items-center justify-center text-primary flex-shrink-0">
<span class="material-symbols-outlined icon-fill text-h2">lightbulb</span>
</div>
<div class="flex-grow">
<h4 class="font-h3 text-h3 text-on-surface">Efficiency Tip</h4>
<p class="font-body-sm text-body-sm text-on-surface-variant mt-xs">Your outdoor watering usage is 30% higher than similar households in your area. Consider adjusting your sprinkler schedule to early morning.</p>
</div>
</div>
</section>
</main>
<!-- BottomNavBar (Mobile Only per Shell Logic rules) -->
<nav class="md:hidden bg-white/90 dark:bg-slate-950/90 backdrop-blur-lg font-['Manrope'] text-[11px] font-bold tracking-wide uppercase fixed bottom-0 w-full z-50 rounded-t-2xl shadow-[0px_-4px_20px_rgba(0,51,102,0.05)] border-t border-slate-100 dark:border-slate-800">
<div class="fixed bottom-0 left-0 w-full flex justify-around items-center px-4 pb-6 pt-3">
<!-- Active Tab: Usage -->
<a class="flex flex-col items-center justify-center text-teal-600 dark:text-teal-400 bg-teal-50/50 dark:bg-teal-900/20 rounded-xl px-3 py-1 hover:scale-105 transition-transform active:scale-95 duration-150" href="#">
<span class="material-symbols-outlined icon-fill mb-1">dashboard</span>
                Usage
            </a>
<!-- Inactive Tabs -->
<a class="flex flex-col items-center justify-center text-slate-400 dark:text-slate-500 hover:text-blue-900 dark:hover:text-blue-100 hover:scale-105 transition-transform active:scale-95 duration-150 px-3 py-1" href="#">
<span class="material-symbols-outlined mb-1">account_balance_wallet</span>
                Payments
            </a>
<a class="flex flex-col items-center justify-center text-slate-400 dark:text-slate-500 hover:text-blue-900 dark:hover:text-blue-100 hover:scale-105 transition-transform active:scale-95 duration-150 px-3 py-1" href="#">
<span class="material-symbols-outlined mb-1">qr_code_scanner</span>
                Scan
            </a>
<a class="flex flex-col items-center justify-center text-slate-400 dark:text-slate-500 hover:text-blue-900 dark:hover:text-blue-100 hover:scale-105 transition-transform active:scale-95 duration-150 px-3 py-1" href="#">
<span class="material-symbols-outlined mb-1">contact_support</span>
                Support
            </a>
<a class="flex flex-col items-center justify-center text-slate-400 dark:text-slate-500 hover:text-blue-900 dark:hover:text-blue-100 hover:scale-105 transition-transform active:scale-95 duration-150 px-3 py-1" href="#">
<span class="material-symbols-outlined mb-1">person</span>
                Profile
            </a>
</div>
</nav>
</body></html>

qris payment

<!DOCTYPE html>

<html class="light" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>TKR SuperApp - QRIS Payment</title>
<!-- Fonts -->
<link href="https://fonts.googleapis.com" rel="preconnect"/>
<link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&amp;family=Manrope:wght@500;600;700;800&amp;display=swap" rel="stylesheet"/>
<!-- Material Symbols -->
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<!-- Tailwind CSS -->
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<!-- Tailwind Config -->
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    colors: {
                        "primary": "#001e40",
                        "surface-container-lowest": "#ffffff",
                        "surface": "#f9f9ff",
                        "surface-bright": "#f9f9ff",
                        "surface-container-high": "#dee8ff",
                        "outline": "#737780",
                        "on-secondary-container": "#006e70",
                        "on-primary-fixed-variant": "#1f477b",
                        "on-secondary-fixed": "#002020",
                        "tertiary": "#1b1f21",
                        "surface-dim": "#cfdaf1",
                        "inverse-surface": "#263142",
                        "on-surface-variant": "#43474f",
                        "on-tertiary-fixed-variant": "#434749",
                        "primary-fixed": "#d5e3ff",
                        "on-secondary": "#ffffff",
                        "surface-container": "#e7eeff",
                        "primary-container": "#003366",
                        "on-error-container": "#93000a",
                        "on-primary": "#ffffff",
                        "secondary-container": "#56f5f8",
                        "tertiary-fixed-dim": "#c4c7c9",
                        "secondary-fixed": "#5af8fb",
                        "inverse-on-surface": "#ebf1ff",
                        "on-tertiary-fixed": "#181c1e",
                        "on-primary-container": "#799dd6",
                        "surface-container-highest": "#d8e3fa",
                        "secondary-fixed-dim": "#2ddbde",
                        "on-surface": "#111c2c",
                        "tertiary-fixed": "#e0e3e5",
                        "error": "#ba1a1a",
                        "surface-variant": "#d8e3fa",
                        "background": "#f9f9ff",
                        "on-error": "#ffffff",
                        "on-secondary-fixed-variant": "#004f51",
                        "outline-variant": "#c3c6d1",
                        "on-tertiary-container": "#999c9e",
                        "primary-fixed-dim": "#a7c8ff",
                        "on-tertiary": "#ffffff",
                        "on-background": "#111c2c",
                        "tertiary-container": "#303436",
                        "on-primary-fixed": "#001b3c",
                        "inverse-primary": "#a7c8ff",
                        "surface-container-low": "#f0f3ff",
                        "error-container": "#ffdad6",
                        "surface-tint": "#3a5f94",
                        "secondary": "#00696b"
                    },
                    borderRadius: {
                        "DEFAULT": "0.25rem",
                        "lg": "0.5rem",
                        "xl": "0.75rem",
                        "full": "9999px"
                    },
                    spacing: {
                        "base": "4px",
                        "margin-desktop": "48px",
                        "xs": "4px",
                        "gutter": "16px",
                        "md": "16px",
                        "margin-mobile": "16px",
                        "sm": "8px",
                        "lg": "24px",
                        "xl": "32px"
                    },
                    fontFamily: {
                        "h3": ["Manrope"],
                        "label-caps": ["Inter"],
                        "body-sm": ["Inter"],
                        "h2": ["Manrope"],
                        "body-lg": ["Inter"],
                        "h1": ["Manrope"],
                        "body-md": ["Inter"]
                    },
                    fontSize: {
                        "h3": ["20px", { "lineHeight": "28px", "fontWeight": "600" }],
                        "label-caps": ["12px", { "lineHeight": "16px", "letterSpacing": "0.05em", "fontWeight": "600" }],
                        "body-sm": ["14px", { "lineHeight": "20px", "fontWeight": "400" }],
                        "h2": ["24px", { "lineHeight": "32px", "fontWeight": "600" }],
                        "body-lg": ["18px", { "lineHeight": "28px", "fontWeight": "400" }],
                        "h1": ["32px", { "lineHeight": "40px", "fontWeight": "700" }],
                        "body-md": ["16px", { "lineHeight": "24px", "fontWeight": "400" }]
                    }
                }
            }
        }
    </script>
<style>
        /* Hide scrollbar for a cleaner mockup look */
        .no-scrollbar::-webkit-scrollbar {
            display: none;
        }
        .no-scrollbar {
            -ms-overflow-style: none;
            scrollbar-width: none;
        }
    </style>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
  </head>
<body class="bg-surface-container-low min-h-screen flex flex-col md:flex-row items-center justify-center gap-12 p-8 font-body-md text-on-surface">
<!-- Screen 1: Bill Details & QRIS Bottom Sheet (Active Flow) -->
<div class="relative w-[390px] h-[844px] bg-background rounded-[40px] border-[8px] border-surface-container-high shadow-2xl overflow-hidden flex flex-col">
<!-- Shared Component: TopAppBar -->
<header class="docked full-width top-0 sticky z-50 bg-white/80 dark:bg-slate-900/80 backdrop-blur-md border-b border-slate-100 dark:border-slate-800 shadow-[0px_4px_20px_rgba(0,51,102,0.08)] flex justify-between items-center w-full px-4 h-16 max-w-7xl mx-auto transition-all duration-300 ease-in-out font-['Manrope'] text-sm font-medium tracking-tight">
<div class="flex items-center gap-3">
<div class="w-8 h-8 rounded-full bg-primary-container text-on-primary flex items-center justify-center font-bold text-xs uppercase overflow-hidden">
<img alt="User Avatar" class="w-full h-full object-cover" data-alt="close up professional headshot of a smiling woman with dark hair in a well lit studio" src="https://lh3.googleusercontent.com/aida-public/AB6AXuDnActEkE8bRbyk-XHdWEMGjSyj4R1QeJDTAcEbS1OD0jS6ubYM6Lz7IeVCfspmY_6f6M9L0wht1ZXg-_kH9ixQFkxD8F5Fd1sXCBVNsTPM5TjpubwMFws_01JDg_O1CI8rqxWv8Jv_JboBByY3sQfNNo9sI90pGVNiVitcTZbPFhymrkd1ikZhWFUN1QSLpy_JvhrZ9DcUTTkpgbzeOhIFzwo_M5lA2I65pmc525IMGrnI3xmgXGgqRUEvGE264F6NljaO2vbsqDI"/>
</div>
<span class="text-xl font-extrabold text-blue-900 dark:text-white">TKR SuperApp</span>
</div>
<button class="hover:bg-slate-50 dark:hover:bg-slate-800 p-2 rounded-full transition-all duration-300 ease-in-out flex items-center justify-center">
<span class="material-symbols-outlined text-blue-900 dark:text-blue-50">notifications</span>
</button>
</header>
<!-- Main Content Area (Behind overlay) -->
<main class="flex-1 overflow-y-auto no-scrollbar pt-6 pb-32 px-4">
<div class="mb-6 flex justify-between items-end">
<div>
<h1 class="font-h2 text-h2 text-primary">Water Bill</h1>
<p class="font-body-sm text-body-sm text-on-surface-variant">Billing Period: Oct 2023</p>
</div>
<span class="bg-error-container text-on-error-container font-label-caps text-label-caps px-3 py-1 rounded-full">Unpaid</span>
</div>
<!-- Bento Card: Bill Summary -->
<div class="bg-surface-container-lowest rounded-xl p-lg shadow-[0px_4px_20px_rgba(0,51,102,0.08)] border border-outline-variant/30 mb-md relative overflow-hidden">
<!-- Decorative subtle shape -->
<div class="absolute -right-10 -top-10 w-32 h-32 bg-surface-container/50 rounded-full blur-2xl"></div>
<p class="font-body-sm text-body-sm text-on-surface-variant mb-1">Total Amount Due</p>
<h2 class="font-h1 text-h1 text-primary mb-4">Rp 452.500</h2>
<div class="flex justify-between items-center py-3 border-t border-surface-container-highest">
<span class="font-body-sm text-body-sm text-on-surface-variant">Due Date</span>
<span class="font-body-md text-body-md font-semibold text-error">15 Nov 2023</span>
</div>
<div class="flex justify-between items-center py-3 border-t border-surface-container-highest">
<span class="font-body-sm text-body-sm text-on-surface-variant">Customer ID</span>
<span class="font-body-md text-body-md font-semibold text-primary">TKR-9827364</span>
</div>
</div>
<!-- Secondary Card: Usage Info -->
<div class="bg-surface-container-lowest rounded-xl p-md shadow-[0px_4px_20px_rgba(0,51,102,0.08)] border border-outline-variant/30 flex items-center gap-4">
<div class="w-12 h-12 rounded-lg bg-surface-container flex items-center justify-center">
<span class="material-symbols-outlined text-primary">water_drop</span>
</div>
<div>
<p class="font-label-caps text-label-caps text-on-surface-variant">Usage This Month</p>
<p class="font-h3 text-h3 text-primary">32 m³</p>
</div>
</div>
</main>
<!-- Shared Component: BottomNavBar (Visible but behind backdrop) -->
<nav class="fixed bottom-0 w-full z-[40] border-t rounded-t-2xl bg-white/90 dark:bg-slate-950/90 backdrop-blur-lg border-t border-slate-100 dark:border-slate-800 shadow-[0px_-4px_20px_rgba(0,51,102,0.05)] fixed bottom-0 left-0 w-full flex justify-around items-center px-4 pb-6 pt-3 font-['Manrope'] text-[11px] font-bold tracking-wide uppercase transition-all duration-300 ease-in-out">
<button class="flex flex-col items-center justify-center text-slate-400 dark:text-slate-500 hover:text-blue-900 dark:hover:text-blue-100 hover:scale-105 transition-transform active:scale-95 duration-150">
<span class="material-symbols-outlined mb-1">dashboard</span>
                Usage
            </button>
<button class="flex flex-col items-center justify-center text-teal-600 dark:text-teal-400 bg-teal-50/50 dark:bg-teal-900/20 rounded-xl px-3 py-1 hover:scale-105 transition-transform active:scale-95 duration-150">
<span class="material-symbols-outlined mb-1" style="font-variation-settings: 'FILL' 1;">account_balance_wallet</span>
                Payments
            </button>
<button class="flex flex-col items-center justify-center text-slate-400 dark:text-slate-500 hover:text-blue-900 dark:hover:text-blue-100 hover:scale-105 transition-transform active:scale-95 duration-150">
<span class="material-symbols-outlined mb-1">qr_code_scanner</span>
                Scan
            </button>
<button class="flex flex-col items-center justify-center text-slate-400 dark:text-slate-500 hover:text-blue-900 dark:hover:text-blue-100 hover:scale-105 transition-transform active:scale-95 duration-150">
<span class="material-symbols-outlined mb-1">contact_support</span>
                Support
            </button>
<button class="flex flex-col items-center justify-center text-slate-400 dark:text-slate-500 hover:text-blue-900 dark:hover:text-blue-100 hover:scale-105 transition-transform active:scale-95 duration-150">
<span class="material-symbols-outlined mb-1">person</span>
                Profile
            </button>
</nav>
<!-- Simulated Bottom Sheet Overlay for QRIS -->
<div class="absolute inset-0 bg-primary/40 backdrop-blur-[2px] z-[60] flex flex-col justify-end">
<!-- Sheet Container -->
<div class="bg-surface-container-lowest w-full rounded-t-[32px] px-6 pt-4 pb-10 shadow-[0px_-10px_40px_rgba(0,30,64,0.2)]">
<!-- Drag Handle -->
<div class="w-12 h-1.5 bg-outline-variant/50 rounded-full mx-auto mb-6"></div>
<div class="text-center mb-6">
<h2 class="font-h2 text-h2 text-primary mb-1">Scan to Pay</h2>
<p class="font-body-sm text-body-sm text-on-surface-variant">Use any supported banking or e-wallet app</p>
</div>
<!-- QR Card -->
<div class="bg-white border-2 border-surface-container-highest rounded-2xl p-6 mx-auto w-[260px] flex flex-col items-center relative shadow-[0px_4px_20px_rgba(0,51,102,0.04)]">
<!-- Fake QRIS Logo Header -->
<div class="flex items-center gap-1 mb-4 border-b border-surface-container-highest pb-2 w-full justify-center">
<span class="font-h3 text-h3 text-[#ED1C24] font-bold tracking-tighter">QR</span>
<span class="font-h3 text-h3 text-[#00529C] font-bold tracking-tighter">IS</span>
</div>
<!-- QR Code Placeholder -->
<div class="w-48 h-48 bg-surface-container-high rounded flex items-center justify-center overflow-hidden mb-4 relative">
<!-- Simulated QR Pattern via CSS grid -->
<div class="absolute inset-2 grid grid-cols-6 grid-rows-6 gap-1 opacity-80">
<div class="col-span-2 row-span-2 bg-primary rounded-sm border-[3px] border-white ring-2 ring-primary"></div>
<div class="col-span-1 row-span-1 bg-primary rounded-sm col-start-4"></div>
<div class="col-span-2 row-span-2 bg-primary rounded-sm border-[3px] border-white ring-2 ring-primary col-start-5"></div>
<div class="col-span-1 row-span-1 bg-primary rounded-sm row-start-3 col-start-2"></div>
<div class="col-span-2 row-span-1 bg-primary rounded-sm row-start-4 col-start-3"></div>
<div class="col-span-2 row-span-2 bg-primary rounded-sm border-[3px] border-white ring-2 ring-primary row-start-5 col-start-1"></div>
<div class="col-span-1 row-span-1 bg-primary rounded-sm row-start-6 col-start-4"></div>
<div class="col-span-1 row-span-1 bg-primary rounded-sm row-start-5 col-start-6"></div>
</div>
</div>
<p class="font-body-sm text-body-sm text-on-surface-variant mb-1">Amount to pay</p>
<p class="font-h2 text-h2 text-primary font-bold">Rp 452.500</p>
</div>
</div>
</div>
</div>
<!-- Screen 2: Payment Success (Transactional/Splash Screen) -->
<!-- Nav Shell is explicitly suppressed here per rules -->
<div class="relative w-[390px] h-[844px] bg-primary rounded-[40px] border-[8px] border-surface-container-high shadow-2xl overflow-hidden flex flex-col items-center justify-center p-6 text-center">
<!-- Decorative Ambient Background Elements -->
<div class="absolute top-[-10%] right-[-20%] w-96 h-96 bg-secondary/30 rounded-full blur-[80px]"></div>
<div class="absolute bottom-[-10%] left-[-20%] w-80 h-80 bg-primary-fixed-dim/20 rounded-full blur-[60px]"></div>
<div class="relative z-10 flex flex-col items-center w-full">
<!-- Simulated Lottie / Success Icon -->
<div class="w-28 h-28 bg-surface-container-lowest rounded-full flex items-center justify-center mb-8 shadow-[0px_10px_40px_rgba(0,105,107,0.3)]">
<span class="material-symbols-outlined text-secondary" style="font-size: 64px; font-variation-settings: 'FILL' 1;">check_circle</span>
</div>
<h1 class="font-h1 text-h1 text-on-primary mb-2">Payment Successful!</h1>
<p class="font-body-md text-body-md text-surface-container-high mb-10 opacity-90">Thank you. Your water bill has been processed.</p>
<!-- Glassmorphism Receipt Card -->
<div class="w-full bg-white/10 backdrop-blur-md rounded-2xl p-6 border border-white/20 text-left shadow-xl mb-12">
<div class="flex justify-between items-center mb-4 pb-4 border-b border-white/20">
<span class="font-body-sm text-body-sm text-surface-container-highest">Total Paid</span>
<span class="font-h2 text-h2 text-on-primary">Rp 452.500</span>
</div>
<div class="space-y-3">
<div class="flex justify-between">
<span class="font-body-sm text-body-sm text-surface-container-highest">Ref Number</span>
<span class="font-body-sm text-body-sm text-on-primary font-semibold">TRX-88291002</span>
</div>
<div class="flex justify-between">
<span class="font-body-sm text-body-sm text-surface-container-highest">Date &amp; Time</span>
<span class="font-body-sm text-body-sm text-on-primary font-semibold">24 Oct 2023, 14:32</span>
</div>
<div class="flex justify-between">
<span class="font-body-sm text-body-sm text-surface-container-highest">Payment Method</span>
<span class="font-body-sm text-body-sm text-on-primary font-semibold">QRIS</span>
</div>
</div>
</div>
<!-- Primary Action -->
<button class="w-full bg-surface-container-lowest text-primary font-h3 text-h3 py-4 rounded-xl shadow-[0px_4px_20px_rgba(0,0,0,0.15)] hover:bg-surface transition-colors">
                Back to Dashboard
            </button>
</div>
</div>
</body></html>


scan page: 

<!DOCTYPE html>

<html lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>TKR SuperApp - Smart Meter Scanner</title>
<!-- Google Fonts -->
<link href="https://fonts.googleapis.com" rel="preconnect"/>
<link crossorigin="" href="https://fonts.gstatic.com" rel="preconnect"/>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&amp;family=Manrope:wght@500;600;700;800&amp;display=swap" rel="stylesheet"/>
<!-- Material Symbols -->
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<style>
        .material-symbols-outlined {
            font-family: 'Material Symbols Outlined';
            font-weight: normal;
            font-style: normal;
            font-size: 24px;
            line-height: 1;
            letter-spacing: normal;
            text-transform: none;
            display: inline-block;
            white-space: nowrap;
            word-wrap: normal;
            direction: ltr;
            -webkit-font-feature-settings: 'liga';
            -webkit-font-smoothing: antialiased;
        }
    </style>
<!-- Tailwind CSS -->
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    "colors": {
                        "primary": "#001e40",
                        "surface-container-lowest": "#ffffff",
                        "surface": "#f9f9ff",
                        "surface-bright": "#f9f9ff",
                        "surface-container-high": "#dee8ff",
                        "outline": "#737780",
                        "on-secondary-container": "#006e70",
                        "on-primary-fixed-variant": "#1f477b",
                        "on-secondary-fixed": "#002020",
                        "tertiary": "#1b1f21",
                        "surface-dim": "#cfdaf1",
                        "inverse-surface": "#263142",
                        "on-surface-variant": "#43474f",
                        "on-tertiary-fixed-variant": "#434749",
                        "primary-fixed": "#d5e3ff",
                        "on-secondary": "#ffffff",
                        "surface-container": "#e7eeff",
                        "primary-container": "#003366",
                        "on-error-container": "#93000a",
                        "on-primary": "#ffffff",
                        "secondary-container": "#56f5f8",
                        "tertiary-fixed-dim": "#c4c7c9",
                        "secondary-fixed": "#5af8fb",
                        "inverse-on-surface": "#ebf1ff",
                        "on-tertiary-fixed": "#181c1e",
                        "on-primary-container": "#799dd6",
                        "surface-container-highest": "#d8e3fa",
                        "secondary-fixed-dim": "#2ddbde",
                        "on-surface": "#111c2c",
                        "tertiary-fixed": "#e0e3e5",
                        "error": "#ba1a1a",
                        "surface-variant": "#d8e3fa",
                        "background": "#f9f9ff",
                        "on-error": "#ffffff",
                        "on-secondary-fixed-variant": "#004f51",
                        "outline-variant": "#c3c6d1",
                        "on-tertiary-container": "#999c9e",
                        "primary-fixed-dim": "#a7c8ff",
                        "on-tertiary": "#ffffff",
                        "on-background": "#111c2c",
                        "tertiary-container": "#303436",
                        "on-primary-fixed": "#001b3c",
                        "inverse-primary": "#a7c8ff",
                        "surface-container-low": "#f0f3ff",
                        "error-container": "#ffdad6",
                        "surface-tint": "#3a5f94",
                        "secondary": "#00696b"
                    },
                    "borderRadius": {
                        "DEFAULT": "0.25rem",
                        "lg": "0.5rem",
                        "xl": "0.75rem",
                        "full": "9999px"
                    },
                    "spacing": {
                        "base": "4px",
                        "margin-desktop": "48px",
                        "xs": "4px",
                        "gutter": "16px",
                        "md": "16px",
                        "margin-mobile": "16px",
                        "sm": "8px",
                        "lg": "24px",
                        "xl": "32px"
                    },
                    "fontFamily": {
                        "h3": ["Manrope"],
                        "label-caps": ["Inter"],
                        "body-sm": ["Inter"],
                        "h2": ["Manrope"],
                        "body-lg": ["Inter"],
                        "h1": ["Manrope"],
                        "body-md": ["Inter"]
                    },
                    "fontSize": {
                        "h3": ["20px", { "lineHeight": "28px", "fontWeight": "600" }],
                        "label-caps": ["12px", { "lineHeight": "16px", "letterSpacing": "0.05em", "fontWeight": "600" }],
                        "body-sm": ["14px", { "lineHeight": "20px", "fontWeight": "400" }],
                        "h2": ["24px", { "lineHeight": "32px", "fontWeight": "600" }],
                        "body-lg": ["18px", { "lineHeight": "28px", "fontWeight": "400" }],
                        "h1": ["32px", { "lineHeight": "40px", "fontWeight": "700" }],
                        "body-md": ["16px", { "lineHeight": "24px", "fontWeight": "400" }]
                    }
                }
            }
        }
    </script>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
  </head>
<body class="bg-background text-on-background h-screen flex flex-col overflow-hidden font-body-md text-body-md selection:bg-secondary selection:text-on-secondary">
<!-- TopAppBar from JSON -->
<header class="docked full-width top-0 sticky z-50 bg-white/80 dark:bg-slate-900/80 backdrop-blur-md border-b border-slate-100 dark:border-slate-800 shadow-[0px_4px_20px_rgba(0,51,102,0.08)] transition-all duration-300 ease-in-out">
<div class="flex justify-between items-center w-full px-4 h-16 max-w-7xl mx-auto">
<div class="flex items-center gap-3">
<!-- Leading Avatar -->
<div class="w-8 h-8 rounded-full overflow-hidden bg-surface-variant flex-shrink-0 border border-outline-variant">
<img alt="User profile avatar" class="w-full h-full object-cover" src="https://lh3.googleusercontent.com/aida-public/AB6AXuBUoA6FHFBjBqighPLMpT9kNc9UJmykxDvA32YjAgJUoSQeYN4wT8GqnxgwxkVV4_mtiCdwmPmxQ5z256KUBWUf2zii6qVHJK9fR2S3eCxDuUVGj12ltSl-etLhXX_Gemc4mQMyFFQ7VLiQxHZQI58dphEoXf2Dh-UlRz_jKKEOOnhFvvNJfQKiJhRX3w-Sq7-uroMt5kJFzYNwBsEkHrt7tmFc4O9e5n0g67TqUPnewutshEEvepYAhFDLgd-FeTzi2UXRB0jmUr8"/>
</div>
<!-- Headline -->
<span class="text-xl font-extrabold text-blue-900 dark:text-white font-['Manrope'] tracking-tight">TKR SuperApp</span>
</div>
<!-- Trailing Icon -->
<button class="text-blue-900 dark:text-blue-50 hover:bg-slate-50 dark:hover:bg-slate-800 transition-all duration-300 ease-in-out p-2 rounded-full flex items-center justify-center">
<span class="material-symbols-outlined" data-weight="fill" style="font-variation-settings: 'FILL' 0;">notifications</span>
</button>
</div>
</header>
<!-- Main Scanner Canvas -->
<main class="flex-grow relative bg-tertiary overflow-hidden flex flex-col justify-between">
<!-- Camera Background Feed Simulation -->
<div class="absolute inset-0 z-0">
<img alt="Camera feed" class="w-full h-full object-cover object-center opacity-90 blur-[1px]" data-alt="Close up view of a digital utility water meter display panel with clear black numbers on a white background, sharp focus, industrial setting, soft diffuse lighting" src="https://lh3.googleusercontent.com/aida-public/AB6AXuCMPQYHFWv3YCXkON-MwsvNWeHxjwVCU3GFCb5bIEPjhJajc7oR_1PLIxvuFD6RLJN8mQ7-j8ewb1FGAvO2Sf-HZqiTg4gDcGCUIC89a29wwfR1zWSxUdPxakNxy5uR3Ya07_TO1YJE4ixAbe6WZFGPT619SpNhXTidUQsz3z3MsyP_HGJ6ByaeiBbdeFnvh95GQFPOYDtnNji0-GZ3AJXD1j9A3Z3uYJdEKzbETgPj6OWuY0e1LIAih9euVX5Z_H3Jvr1OuhLhsWE"/>
</div>
<!-- Camera Controls Overlay (Top) -->
<div class="relative z-20 w-full px-6 py-6 flex justify-between items-start">
<button class="w-10 h-10 rounded-full bg-black/40 backdrop-blur-sm flex items-center justify-center text-white hover:bg-black/60 transition-colors">
<span class="material-symbols-outlined text-[20px]">close</span>
</button>
<div class="flex flex-col gap-4">
<button class="w-10 h-10 rounded-full bg-black/40 backdrop-blur-sm flex items-center justify-center text-secondary-fixed hover:bg-black/60 transition-colors shadow-lg">
<span class="material-symbols-outlined text-[20px]">flash_on</span>
</button>
<button class="w-10 h-10 rounded-full bg-black/40 backdrop-blur-sm flex items-center justify-center text-white hover:bg-black/60 transition-colors shadow-lg">
<span class="material-symbols-outlined text-[20px]">center_focus_strong</span>
</button>
</div>
</div>
<!-- Scanning Frame & Overlay mask -->
<div class="absolute inset-0 z-10 pointer-events-none overflow-hidden flex flex-col items-center justify-center">
<!-- Instructions Above Frame -->
<div class="mb-8 px-8 py-3 rounded-full bg-black/60 backdrop-blur-md shadow-lg border border-white/10">
<p class="font-body-lg text-body-lg text-white text-center font-medium tracking-wide">
                    Align the meter numbers within the box
                </p>
</div>
<!-- The Cutout Frame -->
<div class="relative w-[85%] max-w-sm aspect-[2/1] rounded-xl shadow-[0_0_0_4000px_rgba(0,30,64,0.75)] ring-1 ring-white/30">
<!-- Corner Brackets (Visuals) -->
<div class="absolute top-0 left-0 w-8 h-8 border-t-4 border-l-4 border-secondary-fixed rounded-tl-xl -translate-x-1 -translate-y-1"></div>
<div class="absolute top-0 right-0 w-8 h-8 border-t-4 border-r-4 border-secondary-fixed rounded-tr-xl translate-x-1 -translate-y-1"></div>
<div class="absolute bottom-0 left-0 w-8 h-8 border-b-4 border-l-4 border-secondary-fixed rounded-bl-xl -translate-x-1 translate-y-1"></div>
<div class="absolute bottom-0 right-0 w-8 h-8 border-b-4 border-r-4 border-secondary-fixed rounded-br-xl translate-x-1 translate-y-1"></div>
<!-- Scanning Line Indicator -->
<div class="absolute top-1/2 left-0 w-full h-[2px] bg-secondary-fixed/80 shadow-[0_0_8px_rgba(90,248,251,0.8)]"></div>
</div>
<!-- Status Text Below Frame -->
<div class="mt-6 flex items-center gap-2 text-surface-container-high bg-black/40 px-4 py-1.5 rounded-full backdrop-blur-sm">
<span class="material-symbols-outlined text-[16px] text-secondary-fixed">document_scanner</span>
<span class="font-body-sm text-body-sm font-medium">Auto-detecting...</span>
</div>
</div>
<!-- Capture Button Area (Bottom) -->
<div class="relative z-20 w-full pb-[100px] pt-8 flex justify-center items-end bg-gradient-to-t from-primary/90 to-transparent">
<!-- Shutter Button Container -->
<div class="flex items-center justify-center gap-12">
<!-- Gallery Action (Secondary) -->
<button class="w-12 h-12 rounded-full bg-surface/10 backdrop-blur-md flex items-center justify-center text-white border border-white/20 hover:bg-surface/20 transition-colors">
<span class="material-symbols-outlined">photo_library</span>
</button>
<!-- Primary Capture Button -->
<button class="w-20 h-20 rounded-full border-[3px] border-white/80 p-1 flex items-center justify-center shadow-[0_0_20px_rgba(0,0,0,0.3)] hover:scale-105 active:scale-95 transition-transform duration-200 group">
<div class="w-full h-full rounded-full bg-white group-hover:bg-surface-variant transition-colors shadow-inner flex items-center justify-center">
<div class="w-14 h-14 rounded-full border border-outline-variant/30"></div>
</div>
</button>
<!-- Manual Entry Action (Secondary) -->
<button class="w-12 h-12 rounded-full bg-surface/10 backdrop-blur-md flex items-center justify-center text-white border border-white/20 hover:bg-surface/20 transition-colors">
<span class="material-symbols-outlined">keyboard</span>
</button>
</div>
</div>
</main>
<!-- BottomNavBar from JSON -->
<nav class="fixed bottom-0 left-0 w-full flex justify-around items-center px-4 pb-6 pt-3 z-50 border-t rounded-t-2xl bg-white/90 dark:bg-slate-950/90 backdrop-blur-lg border-slate-100 dark:border-slate-800 shadow-[0px_-4px_20px_rgba(0,51,102,0.05)] md:hidden">
<!-- Tab 0: Usage (Inactive) -->
<button class="flex flex-col items-center justify-center text-slate-400 dark:text-slate-500 hover:text-blue-900 dark:hover:text-blue-100 hover:scale-105 transition-transform active:scale-95 duration-150">
<span class="material-symbols-outlined mb-1">dashboard</span>
<span class="font-['Manrope'] text-[11px] font-bold tracking-wide uppercase">Usage</span>
</button>
<!-- Tab 1: Payments (Inactive) -->
<button class="flex flex-col items-center justify-center text-slate-400 dark:text-slate-500 hover:text-blue-900 dark:hover:text-blue-100 hover:scale-105 transition-transform active:scale-95 duration-150">
<span class="material-symbols-outlined mb-1">account_balance_wallet</span>
<span class="font-['Manrope'] text-[11px] font-bold tracking-wide uppercase">Payments</span>
</button>
<!-- Tab 2: Scan (Active) -->
<button class="flex flex-col items-center justify-center text-teal-600 dark:text-teal-400 bg-teal-50/50 dark:bg-teal-900/20 rounded-xl px-3 py-1 hover:scale-105 transition-transform active:scale-95 duration-150">
<span class="material-symbols-outlined mb-1" data-weight="fill" style="font-variation-settings: 'FILL' 1;">qr_code_scanner</span>
<span class="font-['Manrope'] text-[11px] font-bold tracking-wide uppercase">Scan</span>
</button>
<!-- Tab 3: Support (Inactive) -->
<button class="flex flex-col items-center justify-center text-slate-400 dark:text-slate-500 hover:text-blue-900 dark:hover:text-blue-100 hover:scale-105 transition-transform active:scale-95 duration-150">
<span class="material-symbols-outlined mb-1">contact_support</span>
<span class="font-['Manrope'] text-[11px] font-bold tracking-wide uppercase">Support</span>
</button>
<!-- Tab 4: Profile (Inactive) -->
<button class="flex flex-col items-center justify-center text-slate-400 dark:text-slate-500 hover:text-blue-900 dark:hover:text-blue-100 hover:scale-105 transition-transform active:scale-95 duration-150">
<span class="material-symbols-outlined mb-1">person</span>
<span class="font-['Manrope'] text-[11px] font-bold tracking-wide uppercase">Profile</span>
</button>
</nav>
<!-- Desktop Navigation Spacer (Hidden on mobile) -->
<div class="hidden md:block w-full h-[88px]"></div>
</body></html>
