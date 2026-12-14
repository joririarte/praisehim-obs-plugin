// SPDX-License-Identifier: GPL-2.0-or-later
//
// Parte del plugin PraiseHim para OBS Studio. Es GPL porque enlaza contra libobs, que lo
// es: no es una elección nuestra sino la condición para poder ser un plugin de OBS.
// El texto completo está en LICENSE, junto a este directorio.

// Exactamente una unidad de compilación debe tener esta define antes del include
#define STB_IMAGE_IMPLEMENTATION

// Solo los formatos que sirve PraiseHim (#200): las páginas de multimedia son JPEG y los fondos
// —de donde sale el logo de la organización— son JPEG, PNG o GIF. stb_image decodifica lo que le
// llegue del servidor configurado, y casi todos sus CVE están en formatos que PraiseHim nunca manda
// (BMP, TGA, PSD, HDR, PIC, PNM): con esto, una imagen armada en esos formatos ni se intenta abrir.
#define STBI_ONLY_JPEG
#define STBI_ONLY_PNG
#define STBI_ONLY_GIF
#include <stb_image.h>
