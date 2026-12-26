# Animaciones de los ejercicios

Cada ejercicio puede tener un GIF generado con Gemini (Nano Banana) a partir del prompt único.

- Nombre del archivo: `NN.gif`, donde `NN` es el número del ejercicio en el prompt (01 a 42).
- Después de subir un GIF, añade su número a `IMG_EJ` en `index.html`, por ejemplo `const IMG_EJ=new Set([1,2,17]);`.
- Si un ejercicio no tiene GIF, la app sigue mostrando los dibujos paso a paso.

Los 42 GIF actuales salen de las rejillas 2×2 generadas con Gemini (Nano Banana 3) el 26/12/2026: cada rejilla se recortó en sus 4 viñetas y se montó como GIF a unos 1,1 s por fotograma.
