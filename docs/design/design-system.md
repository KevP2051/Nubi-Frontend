# 🌈 Nubi Design System

Version 2.0

---

# Objetivo

Crear una experiencia premium inspirada en aplicaciones coreanas, utilizando una interfaz divertida, colorida, amigable y altamente animada.

Toda pantalla del proyecto debe seguir este documento.

La prioridad siempre será mantener una identidad visual consistente en todo el ecosistema de Nubi.

---

# Filosofía de diseño

Las interfaces deben transmitir:

- Mucho espacio
- Mucha luz
- Mucho color
- Mucho movimiento
- Mucha personalidad

Nunca deben sentirse como un CRUD.

Nunca deben sentirse como una aplicación bancaria tradicional.

La experiencia debe sentirse cercana, optimista y agradable.

---

# Temas

## Light Theme

### Background

`#FAFAFD`

### Surface

`#FFFFFF`

### Card

`#FFFFFF`

### Border

`#E7EAF4`

### Divider

`#EEF1F7`

### Primary Text

`#1C2033`

### Secondary Text

`#6F7590`

### Tertiary Text

`#9AA1B8`

### Placeholder

`#B2B7C8`

### Disabled

`#D8DBE8`

---

## Dark Theme

### Background

`#090B16`

### Surface

`#131726`

### Card

`#191D2F`

### Border

`#272C42`

### Divider

`#22273D`

### Primary Text

`#FFFFFF`

### Secondary Text

`#A7AAC2`

### Tertiary Text

`#737A92`

### Placeholder

`#5B6076`

### Disabled

`#42475B`

---

# Colores

## Primary

`#7B4DFF`

## Primary Hover

`#6940F7`

## Secondary

`#FF6B81`

## Accent

`#34D6E7`

## Success

`#1ED6A3`

## Warning

`#FFB347`

## Error

`#FF5D74`

---

# Gradientes

## Primary Gradient

```
#6D3BFF
↓
#A445F7
↓
#FF7A59
```

Uso:

- CTA
- Hero Cards
- Balance
- Botones principales
- FAB

Nunca utilizar botones principales de un solo color.

---

## Secondary Gradient

```
#34D6E7
↓
#7B4DFF
```

Uso:

- Decoraciones
- Highlights
- Componentes especiales

---

## Decorative Gradient

```
#FFA94D
↓
#FF6B81
```

Uso:

- Mascota
- Assets
- Glow

---

# Tipografía

## Fuente

Plus Jakarta Sans

## Pesos

- Medium
- SemiBold
- Bold

Nunca utilizar Black.

---

# Sistema de espaciado

Grid de 8pt.

Valores oficiales:

```
4
8
12
16
20
24
32
40
48
64
```

Todo el proyecto debe respetar este sistema.

---

# Border Radius

## Small

16

## Medium

20

## Large

28

## XL

36

## Circular

999

Nunca utilizar esquinas cuadradas.

---

# Elevaciones

## Level 0

Background

## Level 1

Cards

## Level 2

Dialogs

## Level 3

Floating Action Button

## Level 4

Bottom Sheets

---

# Sombras

## Light Theme

```css
box-shadow:
0 10px 30px rgba(36,42,66,.08);
```

---

## Dark Theme

```css
box-shadow:
0 12px 40px rgba(0,0,0,.45);
```

Nunca utilizar sombras negras fuertes.

Siempre deben verse suaves y difuminadas.

---

# Glow

Se utiliza únicamente en:

- CTA
- FAB
- Mascota
- Hero Cards
- Gráficos
- Assets destacados

Siempre muy sutil.

Nunca exagerado.

---

# Fondo

El fondo siempre está compuesto por una combinación de:

- Color base
- Blobs suaves
- Glow ligero
- Blur
- Partículas decorativas

Todo implementado mediante Flutter.

Nunca utilizar imágenes de fondo.

---

# Iconografía

Todos los iconos deben seguir el mismo estilo.

Características:

- Rounded
- Modernos
- Simples
- Peso consistente

Nunca mezclar diferentes estilos de iconografía.

---

# Componentes

Todos los componentes deben compartir:

- Bordes redondeados
- Mucho padding
- Mucho espacio en blanco
- Glow muy ligero
- Sombras suaves
- Animaciones

Componentes oficiales:

- Filled Button
- Outlined Button
- Ghost Button
- FAB
- TextField
- PasswordField
- SearchField
- OTP Field
- Dropdown
- Goal Card
- Transaction Card
- Category Card
- Statistics Card
- Bottom Sheet
- Dialog
- Snackbar
- Toast
- Progress Bar
- Pie Chart
- Line Chart

Nunca crear una variante nueva si ya existe una equivalente.

---

# Categorías

## Gasto

Color

`#FF5D74`

---

## Ingreso

Color

`#1ED6A3`

---

## Transferencia

Color

`#FFB347`

---

## Meta

Color

`#7B4DFF`

---

## Información

Color

`#4DA8FF`

---

# Cards de Metas

## Viaje

Background

`#F8F1FF`

Progress

`#8D4BFF`

---

## Emergencia

Background

`#ECFCF7`

Progress

`#23CFA0`

---

## Tecnología

Background

`#EDF5FF`

Progress

`#3B82F6`

---

# Assets

Todos los assets deben seguir exactamente el mismo estilo artístico.

Características:

- Glossy
- Pastel
- Rounded
- Toy Style
- Soft Shadows
- Glow
- Sparkles

Ejemplos:

🌳 Árbol

☁️ Nubes

🏆 Trofeo

📷 Cámara

🎁 Regalo

💻 Laptop

📱 Celular

✈️ Avión

☕ Café

🚲 Bicicleta

🍔 Comida

🚗 Auto

🎧 Música

Nunca mezclar estilos de ilustración.

---

# Mascota

La mascota representa la personalidad de Nubi.

Puede aparecer en:

- Login
- Registro
- Verificación de correo
- Onboarding
- Dashboard
- Metas
- Empty States
- Logros

No debe aparecer en exceso.

No debe utilizarse en pantallas administrativas como:

- Configuración
- Categorías
- Perfil
- Transacciones

Siempre debe aportar contexto emocional.

---

# Estados emocionales

La mascota debe existir en los siguientes estados:

😊 Feliz

🥺 Preocupado

🤔 Pensativo

🎉 Celebrando

😢 Triste

😴 Dormido

😎 Motivado

Todos con exactamente el mismo estilo artístico.

---

# Gráficos

Todos los gráficos deben ser:

- Coloridos
- Animados
- Con gradientes
- Con glow
- Muy limpios

Nunca monocromáticos.

Nunca usar estilos corporativos.

---

# Motion

## Duraciones

Fast

150ms

Normal

250ms

Slow

350ms

Hero

500ms

---

## Curvas

- Ease Out
- Ease In Out
- Spring

---

## Animaciones

- Fade
- Slide
- Scale
- Hero
- Floating
- Pulse
- Count Up
- Shimmer

Las animaciones deben sentirse fluidas y naturales.

Nunca exageradas.

---

# Pantallas

Todas las pantallas deben seguir las referencias visuales oficiales del proyecto.

Aspectos obligatorios:

- Mucho espacio en blanco
- Mucha jerarquía visual
- Bordes muy redondeados
- Glow sutil
- Colores vivos
- Gradientes
- Sombras suaves
- Animaciones fluidas
- Consistencia absoluta entre Light y Dark Mode

La referencia visual siempre tiene prioridad sobre cualquier interpretación personal.

---

# Restricciones

Nunca diseñar interfaces que se sientan:

- Bancarias tradicionales
- Corporativas
- Minimalistas extremas
- Grises
- Sobrecargadas
- Aburridas

Nunca inventar nuevos componentes si ya existe uno equivalente.

Nunca cambiar el estilo artístico de la mascota.

Nunca mezclar estilos de ilustraciones.

Nunca mezclar estilos de iconografía.

Nunca romper la consistencia entre pantallas.

---

# Regla de oro

Antes de considerar terminada cualquier pantalla, debe responder "Sí" a todas las siguientes preguntas:

- ¿Se siente premium?
- ¿Se siente divertida?
- ¿Se siente amigable?
- ¿Se siente moderna?
- ¿Parece parte del universo de Nubi?
- ¿Respeta el Design System?

Si alguna respuesta es **No**, la pantalla debe rediseñarse.