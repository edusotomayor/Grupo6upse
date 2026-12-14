<!DOCTYPE html>
<html lang="es" class="scroll-smooth">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Recurso Web | El Formato JPG en el Desarrollo Web – Grupo 6</title>
  <!-- Tailwind CSS para diseño moderno, limpio y 100% responsivo -->
  <script src="https://cdn.tailwindcss.com"></script>
  <!-- Fuente Inter para máxima legibilidad -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap" rel="stylesheet" />
  <script>
    tailwind.config = {
      theme: {
        extend: {
          fontFamily: {
            sans: ['Inter', 'sans-serif'],
          },
          colors: {
            brand: {
              50: '#eff6ff',
              100: '#dbeafe',
              500: '#3b82f6',
              600: '#2563eb',
              700: '#1d4ed8',
              900: '#0f172a',
            }
          }
        }
      }
    };
  </script>
  <style>
    /* Patrón ajedrezado para representar transparencia (canal alfa) en demostraciones visuales */
    .checkerboard {
      background-color: #ffffff;
      background-image: 
        linear-gradient(45deg, #cbd5e1 25%, transparent 25%), 
        linear-gradient(-45deg, #cbd5e1 25%, transparent 25%), 
        linear-gradient(45deg, transparent 75%, #cbd5e1 75%), 
        linear-gradient(-45deg, transparent 75%, #cbd5e1 75%);
      background-size: 16px 16px;
      background-position: 0 0, 0 8px, 8px -8px, -8px 0px;
    }

    /* Barra de desplazamiento sutil */
    ::-webkit-scrollbar {
      width: 8px;
      height: 8px;
    }
    ::-webkit-scrollbar-track {
      background: #f1f5f9;
    }
    ::-webkit-scrollbar-thumb {
      background: #94a3b8;
      border-radius: 9999px;
    }
    ::-webkit-scrollbar-thumb:hover {
      background: #64748b;
    }
  </style>
</head>
<body class="bg-slate-50 text-slate-800 font-sans antialiased selection:bg-blue-600 selection:text-white">

  <!-- Notificación flotante personalizada (reemplaza alert() y confirm()) -->
  <div id="toast-notification" class="fixed bottom-5 right-5 z-50 transform translate-y-24 opacity-0 transition-all duration-300 pointer-events-none">
    <div class="bg-slate-900 text-white px-5 py-3 rounded-xl shadow-xl border border-slate-700 flex items-center gap-3 text-sm font-medium">
      <span class="w-2.5 h-2.5 rounded-full bg-emerald-400 animate-pulse"></span>
      <span id="toast-message">Acción completada</span>
    </div>
  </div>

  <!-- Barra de Navegación Superior Fija -->
  <header class="sticky top-0 z-40 bg-white/90 backdrop-blur-md border-b border-slate-200 shadow-sm">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="flex items-center justify-between h-16">
        <!-- Logo e Identificación Institucional -->
        <a href="#inicio" class="flex items-center gap-3 group">
          <div class="w-10 h-10 rounded-xl bg-gradient-to-br from-blue-600 to-indigo-700 text-white flex items-center justify-center font-extrabold text-sm shadow-md group-hover:scale-105 transition-transform">
            JPG
          </div>
          <div>
            <span class="block text-sm font-bold text-slate-900 leading-tight">Recurso Web • Grupo 6</span>
            <span class="block text-xs text-slate-500">Tecnología de la Información y Multimedia (UPSE)</span>
          </div>
        </a>

        <!-- Enlaces rápidos en escritorio -->
        <nav class="hidden lg:flex items-center gap-1 text-xs font-medium text-slate-600">
          <a href="#tema-1" class="px-2.5 py-2 rounded-lg hover:bg-blue-50 hover:text-blue-700 transition">1. Historia</a>
          <a href="#tema-2" class="px-2.5 py-2 rounded-lg hover:bg-blue-50 hover:text-blue-700 transition">2. Compresión</a>
          <a href="#tema-3" class="px-2.5 py-2 rounded-lg hover:bg-blue-50 hover:text-blue-700 transition">3. Técnica</a>
          <a href="#tema-4" class="px-2.5 py-2 rounded-lg hover:bg-blue-50 hover:text-blue-700 transition">4. Usos</a>
          <a href="#tema-5" class="px-2.5 py-2 rounded-lg hover:bg-blue-50 hover:text-blue-700 transition">5. Ventajas</a>
          <a href="#tema-6" class="px-2.5 py-2 rounded-lg hover:bg-blue-50 hover:text-blue-700 transition">6. Optimización</a>
          <a href="#tema-7" class="px-2.5 py-2 rounded-lg hover:bg-blue-50 hover:text-blue-700 transition">7. SEO/UX</a>
          <a href="#tema-8" class="px-2.5 py-2 rounded-lg bg-blue-50 text-blue-700 font-semibold hover:bg-blue-100 transition">8. Comparativa</a>
        </nav>

        <!-- Botón móvil / Acceso directo al Simulador -->
        <div class="flex items-center gap-2">
          <a href="#simulador-jpg" class="px-3.5 py-2 rounded-xl bg-blue-600 hover:bg-blue-700 text-white text-xs sm:text-sm font-semibold shadow-sm transition">
            Simulador JPG
          </a>
          <button id="mobile-menu-btn" aria-label="Abrir menú" class="lg:hidden p-2.5 rounded-xl border border-slate-200 text-slate-700 hover:bg-slate-100">
            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
            </svg>
          </button>
        </div>
      </div>

      <!-- Menú desplegable para dispositivos móviles -->
      <div id="mobile-menu" class="hidden lg:hidden pb-4 pt-2 border-t border-slate-100">
        <div class="grid grid-cols-2 sm:grid-cols-4 gap-2 text-xs font-medium">
          <a href="#tema-1" class="p-2.5 rounded-lg bg-slate-50 hover:bg-blue-50 text-slate-700">1. Historia</a>
          <a href="#tema-2" class="p-2.5 rounded-lg bg-slate-50 hover:bg-blue-50 text-slate-700">2. Compresión</a>
          <a href="#tema-3" class="p-2.5 rounded-lg bg-slate-50 hover:bg-blue-50 text-slate-700">3. Técnica</a>
          <a href="#tema-4" class="p-2.5 rounded-lg bg-slate-50 hover:bg-blue-50 text-slate-700">4. Usos Web</a>
          <a href="#tema-5" class="p-2.5 rounded-lg bg-slate-50 hover:bg-blue-50 text-slate-700">5. Ventajas/Desv.</a>
          <a href="#tema-6" class="p-2.5 rounded-lg bg-slate-50 hover:bg-blue-50 text-slate-700">6. Optimización</a>
          <a href="#tema-7" class="p-2.5 rounded-lg bg-slate-50 hover:bg-blue-50 text-slate-700">7. SEO y UX</a>
          <a href="#tema-8" class="p-2.5 rounded-lg bg-blue-50 text-blue-700 font-semibold">8. Comparativa</a>
        </div>
      </div>
    </div>
  </header>

  <!-- Sección Hero / Portada del Recurso Web -->
  <section id="inicio" class="relative overflow-hidden bg-gradient-to-br from-slate-900 via-slate-800 to-blue-950 text-white py-16 sm:py-24">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 relative z-10">
      <div class="grid lg:grid-cols-12 gap-10 items-center">
        <div class="lg:col-span-7 space-y-6">
          <div class="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-blue-500/20 border border-blue-400/30 text-blue-200 text-xs font-semibold tracking-wide uppercase">
            <span>Universidad Estatal Península de Santa Elena (UPSE)</span>
          </div>
          <h1 class="text-3xl sm:text-5xl font-extrabold tracking-tight leading-tight">
            El Formato de Imagen <span class="text-transparent bg-clip-text bg-gradient-to-r from-blue-400 to-cyan-300">JPG</span> en el Desarrollo Web
          </h1>
          <p class="text-slate-300 text-base sm:text-lg leading-relaxed max-w-2xl">
            Recurso educativo interactivo desarrollado por el <strong>Grupo 6</strong> para analizar el estándar ISO/IEC 10918-1: su historia, algoritmo de compresión con pérdida, optimización de rendimiento, impacto en SEO/UX y comparativa frente a formatos modernos como WebP y AVIF.
          </p>
          <div class="flex flex-wrap gap-3 pt-2">
            <a href="#simulador-jpg" class="px-6 py-3.5 rounded-xl bg-blue-600 hover:bg-blue-500 text-white font-semibold text-sm shadow-lg shadow-blue-600/30 transition">
              Probar Simulador de Compresión
            </a>
            <a href="#tema-1" class="px-6 py-3.5 rounded-xl bg-white/10 hover:bg-white/20 text-white font-semibold text-sm border border-white/15 transition">
              Explorar los 8 Temas
            </a>
          </div>
        </div>

        <!-- Tarjeta Resumen del Equipo (8 Integrantes) -->
        <div class="lg:col-span-5">
          <div class="bg-white/10 backdrop-blur-md border border-white/15 rounded-2xl p-6 shadow-2xl">
            <div class="flex items-center justify-between border-b border-white/10 pb-3 mb-4">
              <h2 class="text-sm font-bold uppercase tracking-wider text-blue-300">Integrantes • Grupo 6</h2>
              <span class="text-xs px-2.5 py-0.5 rounded-full bg-emerald-500/20 text-emerald-300 font-medium">8 Expositores</span>
            </div>
            <ul class="space-y-2.5 text-xs sm:text-sm">
              <li class="flex items-center justify-between gap-2">
                <span class="text-slate-200 font-medium">1. Marilis Victoria Tomala Hermenejildo</span>
                <a href="#tema-1" class="text-blue-300 hover:underline shrink-0">Tema 1</a>
              </li>
              <li class="flex items-center justify-between gap-2">
                <span class="text-slate-200 font-medium">2. Elkin Alexander Pilligua Meregildo</span>
                <a href="#tema-2" class="text-blue-300 hover:underline shrink-0">Tema 2</a>
              </li>
              <li class="flex items-center justify-between gap-2">
                <span class="text-slate-200 font-medium">3. Ayleen Concha Villavicencio</span>
                <a href="#tema-3" class="text-blue-300 hover:underline shrink-0">Tema 3</a>
              </li>
              <li class="flex items-center justify-between gap-2">
                <span class="text-slate-200 font-medium">4. Querubin Ruidael Velez Cardenas</span>
                <a href="#tema-4" class="text-blue-300 hover:underline shrink-0">Tema 4</a>
              </li>
              <li class="flex items-center justify-between gap-2">
                <span class="text-slate-200 font-medium">5. Scarlette Desiree Leon Arias</span>
                <a href="#tema-5" class="text-blue-300 hover:underline shrink-0">Tema 5</a>
              </li>
              <li class="flex items-center justify-between gap-2">
                <span class="text-slate-200 font-medium">6. Omar Giovanny Camacho Garcia</span>
                <a href="#tema-6" class="text-blue-300 hover:underline shrink-0">Tema 6</a>
              </li>
              <li class="flex items-center justify-between gap-2">
                <span class="text-slate-200 font-medium">7. Bianca Anaheli Tomala Quirumbay</span>
                <a href="#tema-7" class="text-blue-300 hover:underline shrink-0">Tema 7</a>
              </li>
              <li class="flex items-center justify-between gap-2">
                <span class="text-slate-200 font-medium">8. Eduardo Andrés Sotomayor Vargas</span>
                <a href="#tema-8" class="text-blue-300 hover:underline shrink-0">Tema 8</a>
              </li>
            </ul>
          </div>
        </div>
      </div>
    </div>
  </section>

  <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12 space-y-20">

    <!-- ===================================================================== -->
    <!-- TEMA 1: ¿QUÉ ES EL FORMATO JPG Y SU HISTORIA?                         -->
    <!-- ===================================================================== -->
    <section id="tema-1" class="scroll-mt-24 bg-white rounded-3xl p-6 sm:p-10 shadow-sm border border-slate-200">
      <div class="flex flex-wrap items-center justify-between gap-4 border-b border-slate-100 pb-6 mb-8">
        <div>
          <span class="inline-block px-3 py-1 rounded-full bg-orange-100 text-orange-800 text-xs font-bold uppercase tracking-wide mb-2">
            Tema 1 • Fundamentos e Historia
          </span>
          <h2 class="text-2xl sm:text-3xl font-extrabold text-slate-900">¿Qué es el formato JPG y su historia?</h2>
        </div>
        <div class="bg-slate-50 px-4 py-2.5 rounded-2xl border border-slate-200 text-right">
          <span class="block text-[11px] uppercase tracking-wider text-slate-400 font-semibold">Expositor(a) Responsable</span>
          <span class="text-sm font-bold text-slate-800">Marilis Victoria Tomala Hermenejildo</span>
        </div>
      </div>

      <div class="grid lg:grid-cols-12 gap-8 items-start">
        <div class="lg:col-span-5 space-y-4 text-slate-600 leading-relaxed">
          <p>
            <strong>JPG</strong> (siglas de <em>Joint Photographic Experts Group</em>, el comité internacional de expertos que lo desarrolló) es un estándar mundial de codificación y compresión de imágenes digitales diseñado específicamente para <strong>fotografías e imágenes de tono continuo</strong>.
          </p>
          <p>
            Antes de su creación, las imágenes digitales sin comprimir ocupaban megabytes enteros, haciendo inviable su envío por redes telefónicas o su almacenamiento en discos de baja capacidad. JPG resolvió este desafío reduciendo el peso hasta en una relación de 10:1 sin degradación visual perceptible para el ojo humano.
          </p>
          <div class="p-4 rounded-2xl bg-orange-50 border border-orange-100 text-sm text-orange-950">
            <strong>Dato clave:</strong> Las extensiones <code class="bg-white px-1.5 py-0.5 rounded font-mono text-xs">.jpg</code> y <code class="bg-white px-1.5 py-0.5 rounded font-mono text-xs">.jpeg</code> representan exactamente el mismo formato. La abreviatura de tres letras nació por la limitación de nombres de archivo en sistemas MS-DOS y Windows antiguos.
          </div>
        </div>

        <!-- Línea de tiempo interactiva -->
        <div class="lg:col-span-7 bg-slate-50 rounded-2xl p-6 border border-slate-200">
          <h3 class="text-sm font-bold uppercase tracking-wider text-slate-500 mb-4">Línea de Tiempo Interactiva (Haz clic en cada hito)</h3>
          <div class="grid grid-cols-2 sm:grid-cols-4 gap-2 mb-6" id="timeline-buttons">
            <button data-year="1986" class="timeline-btn active px-3 py-2.5 rounded-xl text-xs font-bold bg-blue-600 text-white shadow-sm transition">
              1986 • Creación
            </button>
            <button data-year="1992" class="timeline-btn px-3 py-2.5 rounded-xl text-xs font-bold bg-white text-slate-700 border border-slate-200 hover:bg-blue-50 transition">
              1992 • Estándar ISO
            </button>
            <button data-year="2000" class="timeline-btn px-3 py-2.5 rounded-xl text-xs font-bold bg-white text-slate-700 border border-slate-200 hover:bg-blue-50 transition">
              1995–2005 • Boom Web
            </button>
            <button data-year="2026" class="timeline-btn px-3 py-2.5 rounded-xl text-xs font-bold bg-white text-slate-700 border border-slate-200 hover:bg-blue-50 transition">
              Actualidad • Respaldo
            </button>
          </div>

          <div id="timeline-display" class="bg-white rounded-2xl p-6 border border-slate-200 shadow-sm transition-all">
            <div class="flex items-center gap-3 mb-2">
              <span id="tl-badge" class="px-2.5 py-1 rounded-lg bg-blue-100 text-blue-800 text-xs font-extrabold">1986</span>
              <h4 id="tl-title" class="text-lg font-bold text-slate-900">Formación del Comité Joint Photographic Experts Group</h4>
            </div>
            <p id="tl-desc" class="text-sm text-slate-600 leading-relaxed">
              Especialistas de la ISO y la CCITT (actual ITU-T) se unieron para diseñar un método unificado que permitiera comprimir fotografías digitales en color y escala de grises para transmisión telemática y multimedia.
            </p>
          </div>
        </div>
      </div>
    </section>

    <!-- ===================================================================== -->
    <!-- TEMA 2: ¿CÓMO FUNCIONA LA COMPRESIÓN CON PÉRDIDA? + SIMULADOR CANVAS  -->
    <!-- ===================================================================== -->
    <section id="tema-2" class="scroll-mt-24 bg-white rounded-3xl p-6 sm:p-10 shadow-sm border border-slate-200">
      <div class="flex flex-wrap items-center justify-between gap-4 border-b border-slate-100 pb-6 mb-8">
        <div>
          <span class="inline-block px-3 py-1 rounded-full bg-purple-100 text-purple-800 text-xs font-bold uppercase tracking-wide mb-2">
            Tema 2 • Algoritmo y Simulación en Vivo
          </span>
          <h2 class="text-2xl sm:text-3xl font-extrabold text-slate-900">¿Cómo funciona la compresión con pérdida?</h2>
        </div>
        <div class="bg-slate-50 px-4 py-2.5 rounded-2xl border border-slate-200 text-right">
          <span class="block text-[11px] uppercase tracking-wider text-slate-400 font-semibold">Expositor Responsable</span>
          <span class="text-sm font-bold text-slate-800">Elkin Alexander Pilligua Meregildo</span>
        </div>
      </div>

      <!-- Flujo paso a paso del algoritmo JPEG -->
      <div class="grid sm:grid-cols-2 lg:grid-cols-4 gap-4 mb-10">
        <div class="p-5 rounded-2xl bg-purple-50/70 border border-purple-100">
          <span class="inline-flex items-center justify-center w-7 h-7 rounded-lg bg-purple-600 text-white text-xs font-bold mb-3">1</span>
          <h3 class="font-bold text-slate-900 text-sm mb-1.5">RGB a YCbCr</h3>
          <p class="text-xs text-slate-600 leading-relaxed">
            Separa el brillo o luminancia (<strong>Y</strong>) del color o crominancia (<strong>Cb, Cr</strong>). El ojo humano detecta mucho mejor el brillo que las variaciones sutiles de color.
          </p>
        </div>
        <div class="p-5 rounded-2xl bg-purple-50/70 border border-purple-100">
          <span class="inline-flex items-center justify-center w-7 h-7 rounded-lg bg-purple-600 text-white text-xs font-bold mb-3">2</span>
          <h3 class="font-bold text-slate-900 text-sm mb-1.5">Bloques 8×8 y DCT</h3>
          <p class="text-xs text-slate-600 leading-relaxed">
            Divide la imagen en cuadrículas de <strong>8×8 píxeles</strong> y aplica la Transformada Discreta del Coseno (DCT) para separar formas generales de detalles finos.
          </p>
        </div>
        <div class="p-5 rounded-2xl bg-purple-50/70 border border-purple-100">
          <span class="inline-flex items-center justify-center w-7 h-7 rounded-lg bg-purple-600 text-white text-xs font-bold mb-3">3</span>
          <h3 class="font-bold text-slate-900 text-sm mb-1.5">Cuantización (Pérdida)</h3>
          <p class="text-xs text-slate-600 leading-relaxed">
            Es el paso crítico: divide y redondea las frecuencias altas según el porcentaje de calidad elegido. Aquí se descartan datos irreversibles para ahorrar espacio.
          </p>
        </div>
        <div class="p-5 rounded-2xl bg-purple-50/70 border border-purple-100">
          <span class="inline-flex items-center justify-center w-7 h-7 rounded-lg bg-purple-600 text-white text-xs font-bold mb-3">4</span>
          <h3 class="font-bold text-slate-900 text-sm mb-1.5">Codificación Huffman</h3>
          <p class="text-xs text-slate-600 leading-relaxed">
            Ordena los valores en zig-zag y aplica compresión entrópica sin pérdida adicional para empaquetar los ceros repetidos en un archivo <code class="font-mono">.jpg</code> ligero.
          </p>
        </div>
      </div>

      <!-- SIMULADOR INTERACTIVO EN CANVAS -->
      <div id="simulador-jpg" class="scroll-mt-24 bg-slate-900 text-white rounded-2xl p-6 sm:p-8 border border-slate-800 shadow-xl">
        <div class="flex flex-wrap items-center justify-between gap-4 mb-6">
          <div>
            <span class="text-xs font-bold uppercase tracking-wider text-purple-400">Laboratorio Interactivo en Tiempo Real</span>
            <h3 class="text-xl font-bold text-white">Simulador de Compresión JPG (Calidad vs. Peso y Artefactos)</h3>
          </div>
          <div class="flex flex-wrap items-center gap-2">
            <button id="preset-landscape" class="px-3 py-1.5 rounded-lg bg-blue-600 text-white text-xs font-semibold hover:bg-blue-500 transition">
              Muestra: Paisaje
            </button>
            <button id="preset-text" class="px-3 py-1.5 rounded-lg bg-slate-700 text-slate-200 text-xs font-semibold hover:bg-slate-600 transition">
              Muestra: Texto y Logo
            </button>
            <label class="cursor-pointer px-3 py-1.5 rounded-lg bg-emerald-600 hover:bg-emerald-500 text-white text-xs font-semibold transition">
              Subir tu imagen
              <input type="file" id="upload-image-input" accept="image/*" class="hidden" />
            </label>
          </div>
        </div>

        <!-- Control deslizante de calidad -->
        <div class="bg-slate-800/80 rounded-xl p-4 mb-6 border border-slate-700">
          <div class="flex flex-wrap items-center justify-between gap-2 mb-2">
            <label for="quality-slider" class="text-sm font-semibold text-slate-200">
              Nivel de Calidad JPG: <span id="quality-value" class="text-amber-400 font-extrabold text-base">80%</span>
            </label>
            <div class="flex items-center gap-4 text-xs">
              <span class="text-slate-400">Original (Sin pérdida): <strong id="original-size" class="text-white">-- KB</strong></span>
              <span class="text-slate-400">JPG Comprimido: <strong id="compressed-size" class="text-emerald-400">-- KB</strong></span>
              <span class="px-2 py-0.5 rounded bg-emerald-500/20 text-emerald-300 font-bold" id="savings-badge">Ahorro: --%</span>
            </div>
          </div>
          <input type="range" id="quality-slider" min="1" max="100" value="80" class="w-full accent-blue-500 cursor-pointer h-2 bg-slate-700 rounded-lg" />
          <div class="flex justify-between text-[11px] text-slate-400 mt-1">
            <span>1% (Máxima compresión / Bloques 8×8 muy visibles)</span>
            <span>75–85% (Óptimo Web)</span>
            <span>100% (Mínima compresión / Mayor peso)</span>
          </div>
        </div>

        <!-- Comparación visual Antes vs Después -->
        <div class="grid md:grid-cols-2 gap-6">
          <div class="space-y-2">
            <div class="flex items-center justify-between text-xs text-slate-300 font-semibold">
              <span>1. Imagen Original (Referencia nítida)</span>
              <span class="text-slate-400">PNG / Canvas Base</span>
            </div>
            <div class="rounded-xl overflow-hidden border border-slate-700 bg-slate-950 aspect-video flex items-center justify-center">
              <canvas id="canvas-original" class="w-full h-full object-contain"></canvas>
            </div>
          </div>
          <div class="space-y-2">
            <div class="flex items-center justify-between text-xs text-slate-300 font-semibold">
              <span>2. Resultado JPG Comprimido (<span id="label-q-inline">80%</span>)</span>
              <span id="artifact-warning" class="text-emerald-400">Calidad visual óptima</span>
            </div>
            <div class="rounded-xl overflow-hidden border border-slate-700 bg-slate-950 aspect-video flex items-center justify-center">
              <img id="img-compressed-preview" alt="Vista previa comprimida en JPG" class="w-full h-full object-contain" />
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- ===================================================================== -->
    <!-- TEMA 3: CARACTERÍSTICAS TÉCNICAS PRINCIPALES                          -->
    <!-- ===================================================================== -->
    <section id="tema-3" class="scroll-mt-24 bg-white rounded-3xl p-6 sm:p-10 shadow-sm border border-slate-200">
      <div class="flex flex-wrap items-center justify-between gap-4 border-b border-slate-100 pb-6 mb-8">
        <div>
          <span class="inline-block px-3 py-1 rounded-full bg-teal-100 text-teal-800 text-xs font-bold uppercase tracking-wide mb-2">
            Tema 3 • Especificaciones Técnicas
          </span>
          <h2 class="text-2xl sm:text-3xl font-extrabold text-slate-900">Características técnicas principales</h2>
        </div>
        <div class="bg-slate-50 px-4 py-2.5 rounded-2xl border border-slate-200 text-right">
          <span class="block text-[11px] uppercase tracking-wider text-slate-400 font-semibold">Expositora Responsable</span>
          <span class="text-sm font-bold text-slate-800">Ayleen Concha Villavicencio</span>
        </div>
      </div>

      <div class="grid sm:grid-cols-2 lg:grid-cols-3 gap-6 mb-8">
        <div class="p-6 rounded-2xl border border-slate-200 bg-slate-50/50">
          <div class="w-10 h-10 rounded-xl bg-teal-100 text-teal-700 flex items-center justify-center font-bold mb-4">24b</div>
          <h3 class="font-bold text-slate-900 mb-2">Profundidad de Color de 24 Bits</h3>
          <p class="text-sm text-slate-600 leading-relaxed">
            Utiliza 8 bits por cada canal primario (Rojo, Verde y Azul), permitiendo representar hasta <strong>16,777,216 colores</strong> distintos, ideal para degradados naturales.
          </p>
        </div>

        <div class="p-6 rounded-2xl border border-slate-200 bg-slate-50/50">
          <div class="w-10 h-10 rounded-xl bg-rose-100 text-rose-700 flex items-center justify-center font-bold mb-4">No α</div>
          <h3 class="font-bold text-slate-900 mb-2">Sin Canal Alfa (Transparencia)</h3>
          <p class="text-sm text-slate-600 leading-relaxed">
            No soporta píxeles transparentes. Si se exporta una imagen con fondo vacío a JPG, el software rellenará el fondo automáticamente con un color sólido (blanco o negro).
          </p>
        </div>

        <div class="p-6 rounded-2xl border border-slate-200 bg-slate-50/50">
          <div class="w-10 h-10 rounded-xl bg-indigo-100 text-indigo-700 flex items-center justify-center font-bold mb-4">EXIF</div>
          <h3 class="font-bold text-slate-900 mb-2">Metadatos EXIF Integrados</h3>
          <p class="text-sm text-slate-600 leading-relaxed">
            Almacena datos técnicos internos como modelo de cámara, apertura, fecha, orientación e incluso coordenadas GPS, los cuales pueden eliminarse para reducir peso en web.
          </p>
        </div>
      </div>

      <!-- Demostración visual: Carga Baseline vs Progressive JPEG -->
      <div class="bg-teal-950 text-white rounded-2xl p-6 sm:p-8">
        <div class="flex flex-wrap items-center justify-between gap-4 mb-6">
          <div>
            <h3 class="text-lg font-bold">Demostración Visual: JPG Baseline (Secuencial) vs. JPG Progresivo</h3>
            <p class="text-xs text-teal-200 mt-1">Observa cómo percibe el usuario la carga de una imagen en conexiones lentas.</p>
          </div>
          <button id="replay-progressive-btn" class="px-4 py-2 rounded-xl bg-teal-500 hover:bg-teal-400 text-slate-950 text-xs font-bold transition">
            Simular Carga en Navegador
          </button>
        </div>

        <div class="grid sm:grid-cols-2 gap-6">
          <div class="bg-teal-900/60 p-4 rounded-xl border border-teal-800">
            <span class="block text-xs font-bold text-teal-300 mb-2">JPG Baseline (De arriba hacia abajo)</span>
            <div class="relative h-40 rounded-lg overflow-hidden bg-slate-800 border border-teal-700">
              <div class="absolute inset-0 bg-gradient-to-tr from-amber-500 via-sky-500 to-indigo-600 flex items-center justify-center font-bold text-white text-sm">
                Fotografía Cargada (100%)
              </div>
              <div id="baseline-curtain" class="absolute bottom-0 left-0 right-0 h-full bg-slate-800 transition-all duration-300 flex items-center justify-center text-xs text-slate-400">
                Esperando descarga línea por línea...
              </div>
            </div>
          </div>

          <div class="bg-teal-900/60 p-4 rounded-xl border border-teal-800">
            <span class="block text-xs font-bold text-teal-300 mb-2">JPG Progresivo (Pases de nitidez gradual)</span>
            <div class="relative h-40 rounded-lg overflow-hidden bg-slate-800 border border-teal-700">
              <div id="progressive-image" class="absolute inset-0 bg-gradient-to-tr from-amber-500 via-sky-500 to-indigo-600 flex items-center justify-center font-bold text-white text-sm blur-xl opacity-30 transition-all duration-500">
                Fotografía Cargada (100%)
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- ===================================================================== -->
    <!-- TEMA 4: USOS PRINCIPALES EN LA WEB Y CUÁNDO ELEGIRLO                  -->
    <!-- ===================================================================== -->
    <section id="tema-4" class="scroll-mt-24 bg-white rounded-3xl p-6 sm:p-10 shadow-sm border border-slate-200">
      <div class="flex flex-wrap items-center justify-between gap-4 border-b border-slate-100 pb-6 mb-8">
        <div>
          <span class="inline-block px-3 py-1 rounded-full bg-sky-100 text-sky-800 text-xs font-bold uppercase tracking-wide mb-2">
            Tema 4 • Criterios de Selección
          </span>
          <h2 class="text-2xl sm:text-3xl font-extrabold text-slate-900">Usos principales en la web y cuándo elegirlo</h2>
        </div>
        <div class="bg-slate-50 px-4 py-2.5 rounded-2xl border border-slate-200 text-right">
          <span class="block text-[11px] uppercase tracking-wider text-slate-400 font-semibold">Expositor Responsable</span>
          <span class="text-sm font-bold text-slate-800">Querubin Ruidael Velez Cardenas</span>
        </div>
      </div>

      <p class="text-sm text-slate-600 mb-6">
        Selecciona un caso de uso web para verificar si <strong>JPG</strong> es la elección adecuada o si conviene utilizar otro formato:
      </p>

      <div class="grid sm:grid-cols-2 lg:grid-cols-4 gap-3 mb-6" id="usecase-buttons">
        <button data-case="photo" class="usecase-btn p-4 rounded-2xl border-2 border-blue-600 bg-blue-50 text-left transition">
          <span class="block text-xs font-bold text-blue-700 uppercase">Caso 1</span>
          <span class="font-bold text-slate-900 text-sm">Fotografía de Producto o Paisaje</span>
        </button>
        <button data-case="logo" class="usecase-btn p-4 rounded-2xl border border-slate-200 bg-white hover:bg-slate-50 text-left transition">
          <span class="block text-xs font-bold text-slate-400 uppercase">Caso 2</span>
          <span class="font-bold text-slate-900 text-sm">Logotipo con Fondo Transparente</span>
        </button>
        <button data-case="screenshot" class="usecase-btn p-4 rounded-2xl border border-slate-200 bg-white hover:bg-slate-50 text-left transition">
          <span class="block text-xs font-bold text-slate-400 uppercase">Caso 3</span>
          <span class="font-bold text-slate-900 text-sm">Captura de Pantalla con Texto</span>
        </button>
        <button data-case="email" class="usecase-btn p-4 rounded-2xl border border-slate-200 bg-white hover:bg-slate-50 text-left transition">
          <span class="block text-xs font-bold text-slate-400 uppercase">Caso 4</span>
          <span class="font-bold text-slate-900 text-sm">Boletín por Correo / Respaldo</span>
        </button>
      </div>

      <div id="usecase-result" class="p-6 rounded-2xl bg-emerald-50 border border-emerald-200 flex flex-col sm:flex-row items-start sm:items-center justify-between gap-4">
        <div>
          <span id="uc-verdict" class="inline-block px-3 py-1 rounded-full bg-emerald-600 text-white text-xs font-bold mb-2">
            SÍ RECOMENDADO (O como respaldo de WebP/AVIF)
          </span>
          <h3 id="uc-title" class="text-lg font-bold text-slate-900">Fotografía de Producto, Galerías y Banners Reales</h3>
          <p id="uc-explanation" class="text-sm text-slate-700 mt-1 leading-relaxed">
            Las fotografías contienen miles de transiciones suaves de color donde la compresión con pérdida de JPG reduce drásticamente el peso sin que el visitante note pérdida de nitidez.
          </p>
        </div>
      </div>
    </section>

    <!-- ===================================================================== -->
    <!-- TEMA 5: VENTAJAS Y DESVENTAJAS EN EL DISEÑO WEB                       -->
    <!-- ===================================================================== -->
    <section id="tema-5" class="scroll-mt-24 bg-white rounded-3xl p-6 sm:p-10 shadow-sm border border-slate-200">
      <div class="flex flex-wrap items-center justify-between gap-4 border-b border-slate-100 pb-6 mb-8">
        <div>
          <span class="inline-block px-3 py-1 rounded-full bg-amber-100 text-amber-800 text-xs font-bold uppercase tracking-wide mb-2">
            Tema 5 • Balance Técnico
          </span>
          <h2 class="text-2xl sm:text-3xl font-extrabold text-slate-900">Ventajas y desventajas en el diseño web</h2>
        </div>
        <div class="bg-slate-50 px-4 py-2.5 rounded-2xl border border-slate-200 text-right">
          <span class="block text-[11px] uppercase tracking-wider text-slate-400 font-semibold">Expositora Responsable</span>
          <span class="text-sm font-bold text-slate-800">Scarlette Desiree Leon Arias</span>
        </div>
      </div>

      <div class="grid md:grid-cols-2 gap-6">
        <!-- Columna Ventajas -->
        <div class="rounded-2xl border border-emerald-200 bg-emerald-50/40 p-6">
          <h3 class="text-lg font-extrabold text-emerald-900 mb-4 flex items-center gap-2">
            <span class="w-6 h-6 rounded-full bg-emerald-600 text-white text-xs flex items-center justify-center">✓</span>
            Ventajas en el Diseño Web
          </h3>
          <ul class="space-y-3 text-sm text-slate-700">
            <li class="bg-white p-3.5 rounded-xl border border-emerald-100 shadow-sm">
              <strong class="text-slate-900 block">Compatibilidad universal absoluta:</strong>
              Se visualiza sin problemas en el 100 % de los navegadores, teléfonos, televisores y clientes de correo electrónico.
            </li>
            <li class="bg-white p-3.5 rounded-xl border border-emerald-100 shadow-sm">
              <strong class="text-slate-900 block">Excelente relación peso-calidad fotográfica:</strong>
              Permite reducir imágenes de varios megabytes a menos de 150 KB conservando una apariencia natural.
            </li>
            <li class="bg-white p-3.5 rounded-xl border border-emerald-100 shadow-sm">
              <strong class="text-slate-900 block">Control granular de compresión:</strong>
              El desarrollador elige el nivel exacto de calidad (0–100) según la importancia visual de cada sección.
            </li>
          </ul>
        </div>

        <!-- Columna Desventajas -->
        <div class="rounded-2xl border border-rose-200 bg-rose-50/40 p-6">
          <h3 class="text-lg font-extrabold text-rose-900 mb-4 flex items-center gap-2">
            <span class="w-6 h-6 rounded-full bg-rose-600 text-white text-xs flex items-center justify-center">✕</span>
            Desventajas en el Diseño Web
          </h3>
          <ul class="space-y-3 text-sm text-slate-700">
            <li class="bg-white p-3.5 rounded-xl border border-rose-100 shadow-sm">
              <strong class="text-slate-900 block">Ausencia de transparencia:</strong>
              No permite integrar logotipos o recortes sobre fondos degradados sin dejar un recuadro blanco o sólido.
            </li>
            <li class="bg-white p-3.5 rounded-xl border border-rose-100 shadow-sm">
              <strong class="text-slate-900 block">Degradación acumulativa y artefactos:</strong>
              Guardar un JPG varias veces deteriora la imagen y crea manchas alrededor de textos y líneas definidas.
            </li>
            <li class="bg-white p-3.5 rounded-xl border border-rose-100 shadow-sm">
              <strong class="text-slate-900 block">Superado en eficiencia por WebP y AVIF:</strong>
              A igual calidad visual, un archivo JPG pesa entre un 25 % y un 50 % más que los formatos modernos.
            </li>
          </ul>
        </div>
      </div>
    </section>

    <!-- ===================================================================== -->
    <!-- TEMA 6: OPTIMIZACIÓN DE IMÁGENES JPG PARA LA WEB                      -->
    <!-- ===================================================================== -->
    <section id="tema-6" class="scroll-mt-24 bg-white rounded-3xl p-6 sm:p-10 shadow-sm border border-slate-200">
      <div class="flex flex-wrap items-center justify-between gap-4 border-b border-slate-100 pb-6 mb-8">
        <div>
          <span class="inline-block px-3 py-1 rounded-full bg-pink-100 text-pink-800 text-xs font-bold uppercase tracking-wide mb-2">
            Tema 6 • Buenas Prácticas de Rendimiento
          </span>
          <h2 class="text-2xl sm:text-3xl font-extrabold text-slate-900">Optimización de imágenes JPG para la web</h2>
        </div>
        <div class="bg-slate-50 px-4 py-2.5 rounded-2xl border border-slate-200 text-right">
          <span class="block text-[11px] uppercase tracking-wider text-slate-400 font-semibold">Expositor Responsable</span>
          <span class="text-sm font-bold text-slate-800">Omar Giovanny Camacho Garcia</span>
        </div>
      </div>

      <div class="grid lg:grid-cols-12 gap-8 items-center">
        <!-- Checklist interactivo -->
        <div class="lg:col-span-7 space-y-3" id="optimization-checklist">
          <p class="text-sm text-slate-600 mb-3">Marca las técnicas aplicadas a una fotografía original de cámara (<strong>3,200 KB / 4000×3000 px</strong>) para calcular el ahorro:</p>
          
          <label class="flex items-start gap-3 p-4 rounded-2xl border border-slate-200 hover:bg-slate-50 cursor-pointer transition">
            <input type="checkbox" data-saving="65" class="opt-check mt-1 w-4 h-4 accent-pink-600 rounded" checked />
            <div>
              <span class="font-bold text-slate-900 text-sm block">1. Redimensionar al tamaño real del contenedor (1200×900 px)</span>
              <span class="text-xs text-slate-500">Evita descargar píxeles sobrantes que el navegador luego debe encoger (-65 % de peso).</span>
            </div>
          </label>

          <label class="flex items-start gap-3 p-4 rounded-2xl border border-slate-200 hover:bg-slate-50 cursor-pointer transition">
            <input type="checkbox" data-saving="20" class="opt-check mt-1 w-4 h-4 accent-pink-600 rounded" checked />
            <div>
              <span class="font-bold text-slate-900 text-sm block">2. Ajustar compresión JPG al rango óptimo (75 % – 85 %)</span>
              <span class="text-xs text-slate-500">Equilibrio ideal entre nitidez visual y ligereza de descarga (-20 % adicional).</span>
            </div>
          </label>

          <label class="flex items-start gap-3 p-4 rounded-2xl border border-slate-200 hover:bg-slate-50 cursor-pointer transition">
            <input type="checkbox" data-saving="5" class="opt-check mt-1 w-4 h-4 accent-pink-600 rounded" checked />
            <div>
              <span class="font-bold text-slate-900 text-sm block">3. Eliminar metadatos EXIF innecesarios</span>
              <span class="text-xs text-slate-500">Borra datos internos de cámara/GPS y protege la privacidad (-5 % adicional).</span>
            </div>
          </label>

          <label class="flex items-start gap-3 p-4 rounded-2xl border border-slate-200 hover:bg-slate-50 cursor-pointer transition">
            <input type="checkbox" data-saving="5" class="opt-check mt-1 w-4 h-4 accent-pink-600 rounded" />
            <div>
              <span class="font-bold text-slate-900 text-sm block">4. Implementar srcset, sizes y loading="lazy"</span>
              <span class="text-xs text-slate-500">Entrega versiones adaptadas a móviles y pospone la carga de imágenes fuera de pantalla.</span>
            </div>
          </label>
        </div>

        <!-- Panel de impacto de ahorro -->
        <div class="lg:col-span-5 bg-gradient-to-br from-pink-600 to-rose-700 text-white rounded-2xl p-6 sm:p-8 shadow-lg">
          <span class="text-xs uppercase tracking-wider font-bold text-pink-200">Simulación de Optimización</span>
          <h3 class="text-xl font-bold mt-1 mb-6">Peso Final Estimado</h3>

          <div class="space-y-4">
            <div class="flex justify-between text-sm border-b border-white/15 pb-2">
              <span class="text-pink-100">Archivo original sin optimizar:</span>
              <span class="font-bold">3,200 KB (3.2 MB)</span>
            </div>
            <div class="flex justify-between text-sm border-b border-white/15 pb-2">
              <span class="text-pink-100">Peso tras optimización:</span>
              <span id="opt-final-kb" class="font-extrabold text-2xl text-amber-300">320 KB</span>
            </div>
            <div class="pt-2">
              <div class="flex justify-between text-xs font-bold mb-1">
                <span>Reducción total lograda</span>
                <span id="opt-percent-text">90% más ligero</span>
              </div>
              <div class="w-full h-3 bg-black/30 rounded-full overflow-hidden">
                <div id="opt-progress-bar" class="h-full bg-amber-300 transition-all duration-300" style="width: 90%"></div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- ===================================================================== -->
    <!-- TEMA 7: IMPACTO EN EL SEO Y EXPERIENCIA DE USUARIO (UX)               -->
    <!-- ===================================================================== -->
    <section id="tema-7" class="scroll-mt-24 bg-white rounded-3xl p-6 sm:p-10 shadow-sm border border-slate-200">
      <div class="flex flex-wrap items-center justify-between gap-4 border-b border-slate-100 pb-6 mb-8">
        <div>
          <span class="inline-block px-3 py-1 rounded-full bg-emerald-100 text-emerald-800 text-xs font-bold uppercase tracking-wide mb-2">
            Tema 7 • Posicionamiento y Usabilidad
          </span>
          <h2 class="text-2xl sm:text-3xl font-extrabold text-slate-900">Impacto en el SEO y experiencia de usuario (UX)</h2>
        </div>
        <div class="bg-slate-50 px-4 py-2.5 rounded-2xl border border-slate-200 text-right">
          <span class="block text-[11px] uppercase tracking-wider text-slate-400 font-semibold">Expositora Responsable</span>
          <span class="text-sm font-bold text-slate-800">Bianca Anaheli Tomala Quirumbay</span>
        </div>
      </div>

      <div class="grid md:grid-cols-3 gap-6">
        <div class="p-6 rounded-2xl bg-slate-50 border border-slate-200">
          <span class="text-xs font-extrabold uppercase tracking-wider text-emerald-700">Core Web Vitals</span>
          <h3 class="text-lg font-bold text-slate-900 mt-1 mb-2">Métrica LCP (Largest Contentful Paint)</h3>
          <p class="text-sm text-slate-600 leading-relaxed">
            Google mide cuánto tarda en mostrarse el elemento visual principal de la página (generalmente la imagen portada). Un JPG optimizado mantiene el LCP por debajo de <strong>2.5 segundos</strong>, favoreciendo el ranking SEO.
          </p>
        </div>

        <div class="p-6 rounded-2xl bg-slate-50 border border-slate-200">
          <span class="text-xs font-extrabold uppercase tracking-wider text-emerald-700">Experiencia Móvil (UX)</span>
          <h3 class="text-lg font-bold text-slate-900 mt-1 mb-2">Menor Tasa de Rebote</h3>
          <p class="text-sm text-slate-600 leading-relaxed">
            Cuando un sitio supera los 3 segundos de carga en redes móviles 4G/5G, aumenta drásticamente el abandono de usuarios. Reducir el peso de las imágenes mejora la retención y el ahorro de datos.
          </p>
        </div>

        <div class="p-6 rounded-2xl bg-slate-50 border border-slate-200">
          <span class="text-xs font-extrabold uppercase tracking-wider text-emerald-700">Indexación y Accesibilidad</span>
          <h3 class="text-lg font-bold text-slate-900 mt-1 mb-2">Nombres Descriptivos y Atributo <code class="font-mono text-xs">alt</code></h3>
          <p class="text-sm text-slate-600 leading-relaxed">
            Nombrar el archivo como <code class="bg-white px-1.5 py-0.5 rounded text-xs">compresion-jpg-web.jpg</code> (en vez de <code class="text-xs">IMG_001.jpg</code>) y añadir texto alternativo <code class="text-xs">alt</code> mejora el SEO en Google Imágenes y la lectura para personas con discapacidad visual.
          </p>
        </div>
      </div>
    </section>

    <!-- ===================================================================== -->
    <!-- TEMA 8: COMPARATIVA: JPG VS. OTROS FORMATOS WEB ACTUALES              -->
    <!-- ===================================================================== -->
    <section id="tema-8" class="scroll-mt-24 bg-white rounded-3xl p-6 sm:p-10 shadow-sm border-2 border-blue-200">
      <div class="flex flex-wrap items-center justify-between gap-4 border-b border-slate-100 pb-6 mb-8">
        <div>
          <span class="inline-block px-3 py-1 rounded-full bg-indigo-100 text-indigo-800 text-xs font-bold uppercase tracking-wide mb-2">
            Tema 8 • Comparativa Tecnológica Actual
          </span>
          <h2 class="text-2xl sm:text-3xl font-extrabold text-slate-900">Comparativa: JPG vs. otros formatos web actuales</h2>
        </div>
        <div class="bg-blue-50 px-4 py-2.5 rounded-2xl border border-blue-200 text-right">
          <span class="block text-[11px] uppercase tracking-wider text-blue-600 font-semibold">Expositor Responsable</span>
          <span class="text-sm font-bold text-slate-900">Eduardo Andrés Sotomayor Vargas</span>
        </div>
      </div>

      <!-- Filtros interactivos de la tabla comparativa -->
      <div class="flex flex-wrap items-center justify-between gap-3 mb-5">
        <p class="text-sm text-slate-600">Filtra los formatos según la necesidad de tu proyecto web:</p>
        <div class="flex flex-wrap gap-2" id="format-filters">
          <button data-filter="all" class="fmt-filter-btn px-3.5 py-1.5 rounded-xl text-xs font-bold bg-blue-600 text-white transition">
            Todos (5)
          </button>
          <button data-filter="photo" class="fmt-filter-btn px-3.5 py-1.5 rounded-xl text-xs font-bold bg-slate-100 text-slate-700 hover:bg-blue-50 transition">
            Ideal para Fotografía
          </button>
          <button data-filter="alpha" class="fmt-filter-btn px-3.5 py-1.5 rounded-xl text-xs font-bold bg-slate-100 text-slate-700 hover:bg-blue-50 transition">
            Admite Transparencia
          </button>
          <button data-filter="modern" class="fmt-filter-btn px-3.5 py-1.5 rounded-xl text-xs font-bold bg-slate-100 text-slate-700 hover:bg-blue-50 transition">
            Máximo Ahorro de Peso
          </button>
        </div>
      </div>

      <!-- Tabla comparativa responsiva -->
      <div class="overflow-x-auto rounded-2xl border border-slate-200 mb-8">
        <table class="w-full text-left border-collapse text-sm">
          <thead>
            <tr class="bg-slate-900 text-white text-xs uppercase tracking-wider">
              <th class="p-4">Formato</th>
              <th class="p-4">Compresión</th>
              <th class="p-4">Transparencia / Animación</th>
              <th class="p-4">Peso vs. JPG</th>
              <th class="p-4">Cuándo elegirlo en la web</th>
            </tr>
          </thead>
          <tbody class="divide-y divide-slate-200" id="formats-table-body">
            <tr data-tags="photo" class="bg-blue-50/40 hover:bg-blue-50 transition">
              <td class="p-4 font-extrabold text-slate-900">JPG / JPEG</td>
              <td class="p-4 text-slate-700">Con pérdida</td>
              <td class="p-4 text-rose-600 font-medium">No admite</td>
              <td class="p-4 font-semibold text-slate-700">Base (100 %)</td>
              <td class="p-4 text-slate-600">Compatibilidad universal, correos electrónicos y respaldo (<em>fallback</em>) en navegadores antiguos.</td>
            </tr>
            <tr data-tags="photo alpha modern" class="hover:bg-slate-50 transition">
              <td class="p-4 font-extrabold text-indigo-700">WebP</td>
              <td class="p-4 text-slate-700">Con y sin pérdida</td>
              <td class="p-4 text-emerald-700 font-medium">Sí (Alfa y Animación)</td>
              <td class="p-4 font-bold text-emerald-700">-25 % a -35 % más ligero</td>
              <td class="p-4 text-slate-600">Estándar práctico actual para la mayoría de imágenes web por su excelente equilibrio entre peso y soporte.</td>
            </tr>
            <tr data-tags="photo alpha modern" class="hover:bg-slate-50 transition">
              <td class="p-4 font-extrabold text-indigo-700">AVIF</td>
              <td class="p-4 text-slate-700">Con y sin pérdida (AV1)</td>
              <td class="p-4 text-emerald-700 font-medium">Sí (Alfa, Animación y HDR)</td>
              <td class="p-4 font-bold text-emerald-700">Hasta -50 % más ligero</td>
              <td class="p-4 text-slate-600">Fotografías grandes o portadas donde se busca la máxima compresión posible y alta fidelidad de color.</td>
            </tr>
            <tr data-tags="alpha" class="hover:bg-slate-50 transition">
              <td class="p-4 font-extrabold text-slate-900">PNG</td>
              <td class="p-4 text-slate-700">Sin pérdida</td>
              <td class="p-4 text-emerald-700 font-medium">Sí (Alfa completo)</td>
              <td class="p-4 font-semibold text-rose-600">Mucho más pesado en fotos</td>
              <td class="p-4 text-slate-600">Capturas de pantalla, gráficos con texto nítido o imágenes en edición que no deben perder calidad.</td>
            </tr>
            <tr data-tags="alpha modern" class="hover:bg-slate-50 transition">
              <td class="p-4 font-extrabold text-slate-900">SVG</td>
              <td class="p-4 text-slate-700">Vectorial (XML)</td>
              <td class="p-4 text-emerald-700 font-medium">Sí (Escalable infinito)</td>
              <td class="p-4 font-bold text-emerald-700">Muy ligero (unos pocos KB)</td>
              <td class="p-4 text-slate-600">Logotipos, íconos de interfaz e ilustraciones geométricas que deben verse nítidas en cualquier pantalla.</td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Solución práctica HTML5 <picture> con botón copiar -->
      <div class="bg-slate-900 text-slate-100 rounded-2xl p-6 border border-slate-800">
        <div class="flex flex-wrap items-center justify-between gap-3 mb-3">
          <div>
            <span class="text-xs font-bold uppercase tracking-wider text-cyan-400">Buenas Prácticas HTML5</span>
            <h3 class="text-base font-bold text-white">Cómo combinar AVIF, WebP y JPG con la etiqueta <code class="text-cyan-300">&lt;picture&gt;</code></h3>
          </div>
          <button id="copy-picture-code" class="px-4 py-2 rounded-xl bg-blue-600 hover:bg-blue-500 text-white text-xs font-bold transition">
            Copiar Código HTML
          </button>
        </div>
        <pre id="picture-code-block" class="bg-slate-950 p-4 rounded-xl text-xs sm:text-sm font-mono text-cyan-200 overflow-x-auto border border-slate-800 leading-relaxed">&lt;picture&gt;
  &lt;!-- 1. Máxima compresión para navegadores compatibles --&gt;
  &lt;source srcset="hero-producto.avif" type="image/avif"&gt;
  &lt;!-- 2. Excelente equilibrio peso/velocidad --&gt;
  &lt;source srcset="hero-producto.webp" type="image/webp"&gt;
  &lt;!-- 3. Respaldo universal garantizado en JPG --&gt;
  &lt;img src="hero-producto.jpg" alt="Fotografía optimizada del producto" width="1200" height="800" loading="lazy"&gt;
&lt;/picture&gt;</pre>
      </div>
    </section>

    <!-- ===================================================================== -->
    <!-- MINI-CUESTIONARIO INTERACTIVO DE REPASO PARA LA EXPOSICIÓN            -->
    <!-- ===================================================================== -->
    <section id="cuestionario" class="bg-gradient-to-br from-blue-50 to-indigo-50 rounded-3xl p-6 sm:p-10 border border-blue-200">
      <div class="max-w-3xl mx-auto">
        <div class="text-center mb-8">
          <span class="inline-block px-3 py-1 rounded-full bg-blue-600 text-white text-xs font-bold uppercase tracking-wide mb-2">
            Evaluación Interactiva del Recurso Web
          </span>
          <h2 class="text-2xl sm:text-3xl font-extrabold text-slate-900">Pon a prueba lo aprendido sobre JPG</h2>
          <p class="text-sm text-slate-600 mt-1">Responde estas 3 preguntas clave de exposición y verifica tus resultados al instante.</p>
        </div>

        <div id="quiz-container" class="space-y-6">
          <!-- Pregunta 1 -->
          <div class="bg-white p-6 rounded-2xl shadow-sm border border-slate-200">
            <p class="font-bold text-slate-900 text-sm sm:text-base mb-3">1. ¿Por qué el formato JPG NO es recomendable para logotipos con fondo transparente?</p>
            <div class="space-y-2 text-sm">
              <label class="flex items-center gap-2.5 p-2.5 rounded-xl hover:bg-slate-50 cursor-pointer">
                <input type="radio" name="q1" value="a" class="accent-blue-600" />
                <span>Porque solo soporta 256 colores en escala de grises.</span>
              </label>
              <label class="flex items-center gap-2.5 p-2.5 rounded-xl hover:bg-slate-50 cursor-pointer">
                <input type="radio" name="q1" value="b" class="accent-blue-600" />
                <span>Porque carece de canal alfa (transparencia) y su compresión con pérdida genera artefactos en bordes definidos.</span>
              </label>
              <label class="flex items-center gap-2.5 p-2.5 rounded-xl hover:bg-slate-50 cursor-pointer">
                <input type="radio" name="q1" value="c" class="accent-blue-600" />
                <span>Porque los navegadores modernos ya dejaron de soportar archivos .jpg.</span>
              </label>
            </div>
          </div>

          <!-- Pregunta 2 -->
          <div class="bg-white p-6 rounded-2xl shadow-sm border border-slate-200">
            <p class="font-bold text-slate-900 text-sm sm:text-base mb-3">2. ¿Cuál es el rango de calidad recomendado al exportar fotografías JPG para la web?</p>
            <div class="space-y-2 text-sm">
              <label class="flex items-center gap-2.5 p-2.5 rounded-xl hover:bg-slate-50 cursor-pointer">
                <input type="radio" name="q2" value="a" class="accent-blue-600" />
                <span>Entre 75 % y 85 %, logrando gran ahorro de peso sin degradación visual perceptible.</span>
              </label>
              <label class="flex items-center gap-2.5 p-2.5 rounded-xl hover:bg-slate-50 cursor-pointer">
                <input type="radio" name="q2" value="b" class="accent-blue-600" />
                <span>Siempre al 100 % sin redimensionar, aunque pese 5 MB.</span>
              </label>
              <label class="flex items-center gap-2.5 p-2.5 rounded-xl hover:bg-slate-50 cursor-pointer">
                <input type="radio" name="q2" value="c" class="accent-blue-600" />
                <span>Entre 5 % y 10 % para que la página cargue instantáneamente.</span>
              </label>
            </div>
          </div>

          <!-- Pregunta 3 -->
          <div class="bg-white p-6 rounded-2xl shadow-sm border border-slate-200">
            <p class="font-bold text-slate-900 text-sm sm:text-base mb-3">3. Frente a JPG, ¿qué ventaja principal ofrecen formatos web actuales como WebP y AVIF?</p>
            <div class="space-y-2 text-sm">
              <label class="flex items-center gap-2.5 p-2.5 rounded-xl hover:bg-slate-50 cursor-pointer">
                <input type="radio" name="q3" value="a" class="accent-blue-600" />
                <span>Reducen entre un 25 % y un 50 % el peso del archivo a calidad similar y admiten transparencia.</span>
              </label>
              <label class="flex items-center gap-2.5 p-2.5 rounded-xl hover:bg-slate-50 cursor-pointer">
                <input type="radio" name="q3" value="b" class="accent-blue-600" />
                <span>Son formatos vectoriales matemáticos idénticos a SVG.</span>
              </label>
              <label class="flex items-center gap-2.5 p-2.5 rounded-xl hover:bg-slate-50 cursor-pointer">
                <input type="radio" name="q3" value="c" class="accent-blue-600" />
                <span>No requieren etiqueta &lt;img&gt; ni &lt;picture&gt; en HTML.</span>
              </label>
            </div>
          </div>

          <div class="flex flex-wrap items-center justify-between gap-4">
            <button id="check-quiz-btn" class="px-6 py-3 rounded-xl bg-blue-600 hover:bg-blue-700 text-white font-bold text-sm shadow-md transition">
              Verificar Respuestas
            </button>
            <div id="quiz-score-box" class="hidden px-4 py-2.5 rounded-xl bg-white border border-blue-200 text-sm font-bold text-slate-900"></div>
          </div>
        </div>
      </div>
    </section>

  </main>

  <!-- Pie de página institucional con créditos del Grupo 6 -->
  <footer class="bg-slate-900 text-slate-400 border-t border-slate-800 py-12 mt-16">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="grid md:grid-cols-2 gap-8 pb-8 border-b border-slate-800">
        <div>
          <h3 class="text-white font-bold text-base mb-2">Universidad Estatal Península de Santa Elena (UPSE)</h3>
          <p class="text-sm leading-relaxed">
            Recurso Web desarrollado como producto académico de la asignatura <strong>Tecnología de la Información y Multimedia en Línea</strong>. Tema: <em>El Formato de Imagen JPG en el Desarrollo Web</em>.
          </p>
        </div>
        <div>
          <h4 class="text-white font-bold text-sm uppercase tracking-wider mb-3">Integrantes del Grupo 6</h4>
          <div class="grid sm:grid-cols-2 gap-x-4 gap-y-1.5 text-xs">
            <span>• Marilis Victoria Tomala Hermenejildo</span>
            <span>• Elkin Alexander Pilligua Meregildo</span>
            <span>• Ayleen Concha Villavicencio</span>
            <span>• Querubin Ruidael Velez Cardenas</span>
            <span>• Scarlette Desiree Leon Arias</span>
            <span>• Omar Giovanny Camacho Garcia</span>
            <span>• Bianca Anaheli Tomala Quirumbay</span>
            <span>• Eduardo Andrés Sotomayor Vargas</span>
          </div>
        </div>
      </div>
      <div class="pt-6 flex flex-wrap items-center justify-between gap-4 text-xs">
        <span>© 2026 Grupo 6 • Proyecto Académico Recurso Web</span>
        <span>Estándar ISO/IEC 10918-1 (JPEG)</span>
      </div>
    </div>
  </footer>

  <!-- Lógica JavaScript Interactiva -->
  <script>
    document.addEventListener('DOMContentLoaded', () => {
      // -----------------------------------------------------------------------
      // 0. UTILIDAD DE NOTIFICACIONES (SIN ALERT)
      // -----------------------------------------------------------------------
      const toastEl = document.getElementById('toast-notification');
      const toastMsgEl = document.getElementById('toast-message');
      let toastTimer = null;

      function showToast(message) {
        toastMsgEl.textContent = message;
        toastEl.classList.remove('translate-y-24', 'opacity-0');
        clearTimeout(toastTimer);
        toastTimer = setTimeout(() => {
          toastEl.classList.add('translate-y-24', 'opacity-0');
        }, 3000);
      }

      // -----------------------------------------------------------------------
      // 1. MENÚ MÓVIL RESPONSIVO
      // -----------------------------------------------------------------------
      const mobileMenuBtn = document.getElementById('mobile-menu-btn');
      const mobileMenu = document.getElementById('mobile-menu');
      mobileMenuBtn.addEventListener('click', () => {
        mobileMenu.classList.toggle('hidden');
      });

      // -----------------------------------------------------------------------
      // 2. TEMA 1: LÍNEA DE TIEMPO INTERACTIVA
      // -----------------------------------------------------------------------
      const timelineData = {
        '1986': {
          badge: '1986',
          title: 'Formación del Comité Joint Photographic Experts Group',
          desc: 'Especialistas de la ISO y la CCITT (actual ITU-T) se unieron para diseñar un método unificado que permitiera comprimir fotografías digitales en color y escala de grises para transmisión telemática y multimedia.'
        },
        '1992': {
          badge: '1992',
          title: 'Publicación del Estándar Internacional ISO/IEC 10918-1',
          desc: 'Se aprueba oficialmente la especificación JPEG basada en la Transformada Discreta del Coseno (DCT), estableciendo las bases matemáticas que hoy siguen utilizando cámaras y navegadores.'
        },
        '2000': {
          badge: '1995–2005',
          title: 'Expansión Masiva en la Web y Cámaras Digitales',
          desc: 'Con la llegada de los primeros navegadores gráficos y las cámaras digitales comerciales, JPG se convierte en el formato dominante de Internet gracias a su equilibrio entre peso y color.'
        },
        '2026': {
          badge: 'Actualidad',
          title: 'Convivencia con WebP/AVIF y Respaldo Universal',
          desc: 'En la web moderna, JPG funciona como formato de compatibilidad universal y respaldo (fallback) dentro de etiquetas HTML5 <picture> junto a formatos de nueva generación.'
        }
      };

      const timelineBtns = document.querySelectorAll('.timeline-btn');
      const tlBadge = document.getElementById('tl-badge');
      const tlTitle = document.getElementById('tl-title');
      const tlDesc = document.getElementById('tl-desc');

      timelineBtns.forEach(btn => {
        btn.addEventListener('click', () => {
          timelineBtns.forEach(b => {
            b.classList.remove('bg-blue-600', 'text-white', 'shadow-sm');
            b.classList.add('bg-white', 'text-slate-700', 'border', 'border-slate-200');
          });
          btn.classList.remove('bg-white', 'text-slate-700', 'border', 'border-slate-200');
          btn.classList.add('bg-blue-600', 'text-white', 'shadow-sm');

          const info = timelineData[btn.dataset.year];
          tlBadge.textContent = info.badge;
          tlTitle.textContent = info.title;
          tlDesc.textContent = info.desc;
        });
      });

      // -----------------------------------------------------------------------
      // 3. TEMA 2: SIMULADOR INTERACTIVO DE COMPRESIÓN JPG EN CANVAS
      // -----------------------------------------------------------------------
      const canvasOriginal = document.getElementById('canvas-original');
      const ctxOrig = canvasOriginal.getContext('2d');
      const imgCompressedPreview = document.getElementById('img-compressed-preview');
      const qualitySlider = document.getElementById('quality-slider');
      const qualityValueEl = document.getElementById('quality-value');
      const labelQInline = document.getElementById('label-q-inline');
      const originalSizeEl = document.getElementById('original-size');
      const compressedSizeEl = document.getElementById('compressed-size');
      const savingsBadgeEl = document.getElementById('savings-badge');
      const artifactWarningEl = document.getElementById('artifact-warning');

      let basePngBytes = 0;

      // Dibuja una escena rica en colores y detalles (Paisaje fotográfico sintético)
      function drawLandscapeSample() {
        canvasOriginal.width = 640;
        canvasOriginal.height = 360;

        // Cielo degradado
        const sky = ctxOrig.createLinearGradient(0, 0, 0, 220);
        sky.addColorStop(0, '#0f172a');
        sky.addColorStop(0.5, '#1d4ed8');
        sky.addColorStop(1, '#f97316');
        ctxOrig.fillStyle = sky;
        ctxOrig.fillRect(0, 0, 640, 220);

        // Sol brillante
        const sun = ctxOrig.createRadialGradient(480, 140, 5, 480, 140, 70);
        sun.addColorStop(0, '#fef08a');
        sun.addColorStop(0.5, 'rgba(251, 191, 36, 0.6)');
        sun.addColorStop(1, 'rgba(251, 191, 36, 0)');
        ctxOrig.fillStyle = sun;
        ctxOrig.beginPath();
        ctxOrig.arc(480, 140, 70, 0, Math.PI * 2);
        ctxOrig.fill();

        // Montañas
        ctxOrig.fillStyle = '#1e293b';
        ctxOrig.beginPath();
        ctxOrig.moveTo(0, 220);
        ctxOrig.lineTo(140, 110);
        ctxOrig.lineTo(290, 220);
        ctxOrig.closePath();
        ctxOrig.fill();

        ctxOrig.fillStyle = '#334155';
        ctxOrig.beginPath();
        ctxOrig.moveTo(190, 220);
        ctxOrig.lineTo(360, 95);
        ctxOrig.lineTo(540, 220);
        ctxOrig.closePath();
        ctxOrig.fill();

        // Agua con reflejos
        const water = ctxOrig.createLinearGradient(0, 220, 0, 360);
        water.addColorStop(0, '#1e3a8a');
        water.addColorStop(1, '#0f172a');
        ctxOrig.fillStyle = water;
        ctxOrig.fillRect(0, 220, 640, 140);

        for (let i = 0; i < 18; i++) {
          ctxOrig.fillStyle = `rgba(253, 224, 71, ${0.35 - i * 0.015})`;
          ctxOrig.fillRect(430 + (i % 3) * 8, 226 + i * 7, 90 - i * 3, 2.5);
        }

        // Etiqueta sutil
        ctxOrig.fillStyle = 'rgba(255,255,255,0.85)';
        ctxOrig.font = '600 13px Inter, sans-serif';
        ctxOrig.fillText('Muestra Fotográfica: Degradados y Luz Natural', 18, 340);

        finalizeBaseImage();
      }

      // Dibuja muestra con bordes duros y texto para evidenciar artefactos de compresión JPG
      function drawTextLogoSample() {
        canvasOriginal.width = 640;
        canvasOriginal.height = 360;

        ctxOrig.fillStyle = '#ffffff';
        ctxOrig.fillRect(0, 0, 640, 360);

        // Formas geométricas de alto contraste
        ctxOrig.fillStyle = '#dc2626';
        ctxOrig.fillRect(40, 45, 130, 130);

        ctxOrig.fillStyle = '#2563eb';
        ctxOrig.beginPath();
        ctxOrig.arc(265, 110, 65, 0, Math.PI * 2);
        ctxOrig.fill();

        // Texto nítido de distintos tamaños
        ctxOrig.fillStyle = '#0f172a';
        ctxOrig.font = '800 32px Inter, sans-serif';
        ctxOrig.fillText('TEXTO NÍTIDO & BORDES', 40, 235);

        ctxOrig.fillStyle = '#334155';
        ctxOrig.font = '500 16px Inter, sans-serif';
        ctxOrig.fillText('Baja la calidad a 10% para observar las manchas (artefactos) alrededor de las letras.', 40, 275);

        ctxOrig.strokeStyle = '#16a34a';
        ctxOrig.lineWidth = 3;
        ctxOrig.strokeRect(380, 45, 220, 130);
        ctxOrig.fillStyle = '#16a34a';
        ctxOrig.font = '700 22px Inter, sans-serif';
        ctxOrig.fillText('LOGO / ICONO', 415, 118);

        finalizeBaseImage();
      }

      function finalizeBaseImage() {
        const pngDataUrl = canvasOriginal.toDataURL('image/png');
        basePngBytes = Math.round((pngDataUrl.length * 3) / 4);
        originalSizeEl.textContent = (basePngBytes / 1024).toFixed(1) + ' KB';
        updateJpegCompression();
      }

      function updateJpegCompression() {
        const q = parseInt(qualitySlider.value, 10);
        qualityValueEl.textContent = q + '%';
        labelQInline.textContent = q + '%';

        const jpegDataUrl = canvasOriginal.toDataURL('image/jpeg', q / 100);
        imgCompressedPreview.src = jpegDataUrl;

        const jpegBytes = Math.round((jpegDataUrl.length * 3) / 4);
        compressedSizeEl.textContent = (jpegBytes / 1024).toFixed(1) + ' KB';

        const savingPercent = Math.max(0, Math.round((1 - jpegBytes / basePngBytes) * 100));
        savingsBadgeEl.textContent = `Ahorro: ${savingPercent}%`;

        if (q < 30) {
          artifactWarningEl.textContent = 'Artefactos 8×8 muy visibles';
          artifactWarningEl.className = 'text-rose-400 font-bold';
        } else if (q <= 85) {
          artifactWarningEl.textContent = 'Equilibrio óptimo web';
          artifactWarningEl.className = 'text-emerald-400 font-bold';
        } else {
          artifactWarningEl.textContent = 'Peso elevado para web';
          artifactWarningEl.className = 'text-amber-300 font-bold';
        }
      }

      qualitySlider.addEventListener('input', updateJpegCompression);
      document.getElementById('preset-landscape').addEventListener('click', drawLandscapeSample);
      document.getElementById('preset-text').addEventListener('click', drawTextLogoSample);

      // Subir imagen propia del usuario para probar en el simulador
      document.getElementById('upload-image-input').addEventListener('change', (e) => {
        const file = e.target.files[0];
        if (!file) return;
        const reader = new FileReader();
        reader.onload = (event) => {
          const img = new Image();
          img.onload = () => {
            const maxW = 720;
            const scale = Math.min(1, maxW / img.width);
            canvasOriginal.width = Math.round(img.width * scale);
            canvasOriginal.height = Math.round(img.height * scale);
            ctxOrig.drawImage(img, 0, 0, canvasOriginal.width, canvasOriginal.height);
            finalizeBaseImage();
            showToast('Imagen cargada en el simulador JPG');
          };
          img.src = event.target.result;
        };
        reader.readAsDataURL(file);
      });

      // Inicializar simulador con paisaje
      drawLandscapeSample();

      // -----------------------------------------------------------------------
      // 4. TEMA 3: DEMOSTRACIÓN CARGA BASELINE VS PROGRESIVO
      // -----------------------------------------------------------------------
      const replayBtn = document.getElementById('replay-progressive-btn');
      const baselineCurtain = document.getElementById('baseline-curtain');
      const progressiveImg = document.getElementById('progressive-image');

      function runLoadingDemo() {
        // Reiniciar estados
        baselineCurtain.style.height = '100%';
        baselineCurtain.textContent = 'Descargando bloque superior...';
        progressiveImg.className = 'absolute inset-0 bg-gradient-to-tr from-amber-500 via-sky-500 to-indigo-600 flex items-center justify-center font-bold text-white text-sm blur-xl opacity-40 transition-all duration-500';

        // Paso 1 (30%)
        setTimeout(() => {
          baselineCurtain.style.height = '65%';
          progressiveImg.classList.remove('blur-xl', 'opacity-40');
          progressiveImg.classList.add('blur-md', 'opacity-75');
        }, 400);

        // Paso 2 (70%)
        setTimeout(() => {
          baselineCurtain.style.height = '25%';
          progressiveImg.classList.remove('blur-md', 'opacity-75');
          progressiveImg.classList.add('blur-xs', 'opacity-90');
        }, 1000);

        // Paso 3 (100%)
        setTimeout(() => {
          baselineCurtain.style.height = '0%';
          baselineCurtain.textContent = '';
          progressiveImg.classList.remove('blur-xs', 'opacity-90');
          progressiveImg.classList.add('blur-none', 'opacity-100');
        }, 1600);
      }

      replayBtn.addEventListener('click', runLoadingDemo);
      setTimeout(runLoadingDemo, 800);

      // -----------------------------------------------------------------------
      // 5. TEMA 4: GUÍA INTERACTIVA DE CASOS DE USO
      // -----------------------------------------------------------------------
      const useCases = {
        photo: {
          verdict: 'SÍ RECOMENDADO (O como respaldo de WebP/AVIF)',
          badgeClass: 'bg-emerald-600 text-white',
          boxClass: 'bg-emerald-50 border-emerald-200',
          title: 'Fotografía de Producto, Galerías y Banners Reales',
          desc: 'Las fotografías contienen miles de transiciones suaves de color donde la compresión con pérdida de JPG reduce drásticamente el peso sin que el visitante note pérdida de nitidez.'
        },
        logo: {
          verdict: 'NO RECOMENDADO (Usar SVG o PNG)',
          badgeClass: 'bg-rose-600 text-white',
          boxClass: 'bg-rose-50 border-rose-200',
          title: 'Logotipo con Fondo Transparente',
          desc: 'JPG no posee canal alfa (transparencia), por lo que rellenará el fondo con color blanco sólido y difuminará los bordes del logotipo. Utiliza SVG para vectores o PNG si es mapa de bits.'
        },
        screenshot: {
          verdict: 'NO RECOMENDADO (Usar PNG o WebP sin pérdida)',
          badgeClass: 'bg-rose-600 text-white',
          boxClass: 'bg-rose-50 border-rose-200',
          title: 'Captura de Pantalla con Texto e Interfaz',
          desc: 'Las letras pequeñas y líneas de interfaz sufren manchas (artefactos de compresión) en JPG. PNG conserva cada píxel exacto para una lectura nítida.'
        },
        email: {
          verdict: 'SÍ RECOMENDADO (Compatibilidad Universal)',
          badgeClass: 'bg-emerald-600 text-white',
          boxClass: 'bg-emerald-50 border-emerald-200',
          title: 'Boletines por Correo Electrónico y Sistemas Heredados',
          desc: 'Algunos clientes de correo antiguos bloquean o no soportan WebP/AVIF. JPG garantiza que todos los destinatarios visualicen la imagen correctamente.'
        }
      };

      const usecaseBtns = document.querySelectorAll('.usecase-btn');
      const usecaseResult = document.getElementById('usecase-result');
      const ucVerdict = document.getElementById('uc-verdict');
      const ucTitle = document.getElementById('uc-title');
      const ucExplanation = document.getElementById('uc-explanation');

      usecaseBtns.forEach(btn => {
        btn.addEventListener('click', () => {
          usecaseBtns.forEach(b => {
            b.className = 'usecase-btn p-4 rounded-2xl border border-slate-200 bg-white hover:bg-slate-50 text-left transition';
          });
          btn.className = 'usecase-btn p-4 rounded-2xl border-2 border-blue-600 bg-blue-50 text-left transition';

          const item = useCases[btn.dataset.case];
          usecaseResult.className = `p-6 rounded-2xl border flex flex-col sm:flex-row items-start sm:items-center justify-between gap-4 ${item.boxClass}`;
          ucVerdict.className = `inline-block px-3 py-1 rounded-full text-xs font-bold mb-2 ${item.badgeClass}`;
          ucVerdict.textContent = item.verdict;
          ucTitle.textContent = item.title;
          ucExplanation.textContent = item.desc;
        });
      });

      // -----------------------------------------------------------------------
      // 6. TEMA 6: CALCULADORA DE OPTIMIZACIÓN
      // -----------------------------------------------------------------------
      const optChecks = document.querySelectorAll('.opt-check');
      const optFinalKb = document.getElementById('opt-final-kb');
      const optPercentText = document.getElementById('opt-percent-text');
      const optProgressBar = document.getElementById('opt-progress-bar');

      function updateOptimizationCalc() {
        let totalSaving = 0;
        optChecks.forEach(chk => {
          if (chk.checked) {
            totalSaving += parseInt(chk.dataset.saving, 10);
          }
        });
        totalSaving = Math.min(95, totalSaving);
        const finalKb = Math.round(3200 * (1 - totalSaving / 100));
        optFinalKb.textContent = finalKb.toLocaleString('es-EC') + ' KB';
        optPercentText.textContent = `${totalSaving}% más ligero`;
        optProgressBar.style.width = `${totalSaving}%`;
      }

      optChecks.forEach(chk => chk.addEventListener('change', updateOptimizationCalc));
      updateOptimizationCalc();

      // -----------------------------------------------------------------------
      // 7. TEMA 8: FILTROS DE TABLA COMPARATIVA Y COPIADO DE CÓDIGO
      // -----------------------------------------------------------------------
      const filterBtns = document.querySelectorAll('.fmt-filter-btn');
      const tableRows = document.querySelectorAll('#formats-table-body tr');

      filterBtns.forEach(btn => {
        btn.addEventListener('click', () => {
          filterBtns.forEach(b => {
            b.className = 'fmt-filter-btn px-3.5 py-1.5 rounded-xl text-xs font-bold bg-slate-100 text-slate-700 hover:bg-blue-50 transition';
          });
          btn.className = 'fmt-filter-btn px-3.5 py-1.5 rounded-xl text-xs font-bold bg-blue-600 text-white transition';

          const filter = btn.dataset.filter;
          tableRows.forEach(row => {
            if (filter === 'all' || row.dataset.tags.includes(filter)) {
              row.classList.remove('hidden');
            } else {
              row.classList.add('hidden');
            }
          });
        });
      });

      // Copiar código <picture> usando document.execCommand('copy') para compatibilidad en iframes
      const copyBtn = document.getElementById('copy-picture-code');
      const codeBlock = document.getElementById('picture-code-block');

      copyBtn.addEventListener('click', () => {
        const tempTextarea = document.createElement('textarea');
        tempTextarea.value = codeBlock.textContent;
        document.body.appendChild(tempTextarea);
        tempTextarea.select();
        try {
          document.execCommand('copy');
          showToast('Código HTML <picture> copiado al portapapeles');
        } catch (err) {
          showToast('No se pudo copiar automáticamente');
        }
        document.body.removeChild(tempTextarea);
      });

      // -----------------------------------------------------------------------
      // 8. MINI-CUESTIONARIO DE AUTOEVALUACIÓN
      // -----------------------------------------------------------------------
      const checkQuizBtn = document.getElementById('check-quiz-btn');
      const quizScoreBox = document.getElementById('quiz-score-box');

      checkQuizBtn.addEventListener('click', () => {
        const answers = { q1: 'b', q2: 'a', q3: 'a' };
        let score = 0;

        Object.keys(answers).forEach(qName => {
          const selected = document.querySelector(`input[name="${qName}"]:checked`);
          if (selected && selected.value === answers[qName]) {
            score++;
          }
        });

        quizScoreBox.classList.remove('hidden');
        quizScoreBox.textContent = `Resultado: ${score} / 3 respuestas correctas ${score === 3 ? '¡Excelente dominio del tema!' : '— Revisa las secciones superiores para reforzar.'}`;
        showToast(`Puntaje obtenido: ${score} de 3`);
      });
    });
  </script>
</body>
</html>
