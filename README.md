# Plan Plafón

Aplicación web para planificar y seguir el entrenamiento de escalada. Se adapta a cada escalador según su edad, su experiencia, el grado que escala, el material de su rocódromo y los días que entrena en el rocódromo y en la roca.

**App en marcha:** https://msanchis.github.io/plan-plafon/

## Para quién es

Para cualquier escalador, joven o mayor, que empiece o que tenga experiencia. La app ajusta el tipo de trabajo y su intensidad a cada perfil:

| Perfil | Enfoque |
|---|---|
| Infantil (menos de 12 años) | Juego, coordinación, equilibrio y técnica. Sin trabajo específico de dedos. |
| Adolescente (12-17) | Técnica y fuerza general. Sin campus ni lastre. Sin multipresa antes de los 16 años. |
| Adulto | Periodización completa: técnica, fuerza, potencia y resistencia. |
| Veterano (40-59) y sénior (60+) | Más recuperación, como mucho dos sesiones intensas por semana, sin campus, nunca al fallo y calentamientos más largos. |
| Iniciación (por debajo de 6a) | Prioridad a la técnica y a la escalada en roca. |

## Funciones

- **Registro y acceso** con correo y contraseña. Cada escalador tiene su cuenta y solo ve sus datos.
- **Perfil:** edad, años escalando, grado máximo reciente, días de rocódromo y de roca, y material disponible (plafón, Moonboard o Kilter, vías de cuerda, multipresa, campus, barra, pesas y gomas).
- **Macrociclo de 12 semanas** dividido en tres mesociclos (base, fuerza y potencia). Cada mesociclo tiene 3 semanas de carga progresiva y 1 de descarga.
- **Microciclos semanales:** reparten las sesiones según los días elegidos y separan las sesiones intensas entre sí y de los días de roca.
- **Sesiones detalladas** con calentamiento, parte principal, complementario y vuelta a la calma. Indican grados objetivo concretos calculados a partir del grado de cada escalador.
- **Reloj de trabajo y descanso** con avisos sonoros.
- **Valoración tras cada sesión** (muy fácil, fácil, bien, dura, muy dura) y registro de molestias.
- **Adaptación automática y controlada:**
  - Cada valoración cambia el volumen de ese tipo de sesión un 5 % (un 10 % si es «muy fácil» o «muy dura»).
  - Cuando el ajuste supera el ±15 %, el grado objetivo cambia un paso y el volumen vuelve al 100 %.
  - Si se marcan molestias en los dedos, la app quita el trabajo de dedos durante 7 días.
- **Progreso:**
  - Porcentaje de sesiones hechas por microciclo, mesociclo y macrociclo.
  - Quesitos por mesociclo y barras por semana.
  - Líneas de valoración y de volumen aplicado.
- **Ayuda:**
  - Biblioteca de 40 ejercicios con buscador.
  - Explicación de cada ejercicio: para qué sirve, paso a paso, claves y errores frecuentes.
  - Dibujos de cada paso (117 viñetas).
- **Diseño sencillo y con colores por función:** naranja para Hoy, azul para el Plan, verde para el Progreso, morado para el Historial, rosa para el Perfil y amarillo para la Ayuda.
- **Registro en dos pasos:** crear la cuenta (nombre, correo y contraseña de al menos 8 caracteres, repetida) y, al entrar por primera vez, un asistente de 3 pantallas (quién eres, tu nivel y tu semana).
- **Tu momento de entrenamiento:** en la pantalla Hoy, el avance de la semana, del mesociclo y de la temporada, y un botón «Continuar» que lleva a la siguiente sesión pendiente.
- **Plan plegable:** mesociclos y semanas como apartados que se abren y se cierran; por defecto se abre el actual y la app recuerda lo que abres.
- **Reloj a pantalla completa:** amarillo en la preparación, rojo en el trabajo y verde en el descanso, con pitidos. La preparación se elige en 0, 3, 5 o 10 segundos.
- **Cuatro interfaces a elegir:** desde el botón «Aspecto» (arriba en todas las pantallas, también en la de entrada y registro) o en Perfil, cada escalador elige entre Viva (colorida y juvenil), Formal (grises, negros y azules suaves, letra con serifa y esquinas rectas), Primavera (colores pastel) y Moderna (neutra, letra Space Grotesk, esquinas rectas y botones sobrios). Cada una cambia los colores, la letra y la forma de botones, tarjetas, campos, casillas y menú. La elección se guarda en su perfil y en el dispositivo.
- **Empezar o continuar:** en Plan (o desde «Empezar de nuevo o cambiar de semana» en Hoy) se puede empezar la temporada desde la semana 1 o continuar en cualquier semana del 1 al 12. Las sesiones hechas se conservan.
- **Animaciones de los ejercicios:** si un ejercicio tiene su GIF en `img/ej/` (ver `img/ej/LEEME.md`), se muestra en lugar del dibujo.
- **Multipresa basada en los estudios:** 2 sesiones por semana con al menos un día entre ellas. Mesociclo de base: intermitentes 10 s / 5 s (López-Rivera 2019); fuerza: máximas de 10 s con margen de 3 s y 3-4-5 series, subiendo 1,25 kg cada vez que se completan (López-Rivera 2019; Mundry 2021); potencia: intermitentes al 80 % (Devise 2022); descarga: una sesión suave al 60 % (Devise 2022). No se mezclan máximas e intermitentes en el mismo bloque. Cada ejercicio indica en qué se basa.
- **Recomendaciones de Paso Clave:** multipresa desde los 16 años y 2 años de escalada sistemática; sin lastre y en regletas de 20 mm o más en adolescentes; campus desde 7a y solo adultos; veteranos con 72 h entre sesiones duras, poco volumen de dedos, sin campus y destrepando.
- **Panel de administración:** ver los datos de cada escalador; ajustar la fase, el volumen general y, por tipo de sesión, el porcentaje de volumen y tiempo y la dificultad (±3 grados); dar de alta escaladores nuevos, darlos de baja, reactivarlos o borrar su cuenta (función `admin-users` de Supabase, en `supabase/functions/`); y comentar sesiones concretas con un mensaje y, si se quiere, un volumen distinto para ese día. El escalador ve los mensajes en la sesión y en su historial.
- **Foto de perfil:** cada escalador puede añadir una foto desde Perfil. Se guarda reducida en un bucket privado de Supabase («avatars») y solo la ven él y el administrador.
- **Core y calentamiento ampliados:** bloque «Core» en cada sesión con ejercicios que rotan (plancha frontal y lateral, cuerpo hueco, bicho muerto, perro de caza, press Pallof, escalador, elevaciones de piernas y, para avanzados, front lever agrupado) y calentamiento con apertura y cierre de dedos, gato-camello, dislocaciones de hombro con goma y sentadilla profunda. Todos tienen dibujos paso a paso.
- **Fuentes y referencias:** desde Ayuda, la lista de todos los artículos y páginas web en los que se basa la app, con sus enlaces.
- **Panel de administrador:** el entrenador ve a todos los escaladores, sus valoraciones y molestias. Puede forzar la fase de cada uno, ajustar su volumen y dejarle una nota.

## Tecnología

- **Interfaz:** un único archivo `index.html` con HTML, CSS y JavaScript, sin compilación. Los dibujos están hechos en SVG dentro del propio código.
- **Base de datos y usuarios:** [Supabase](https://supabase.com) (PostgreSQL y Auth), mediante `@supabase/supabase-js`.
- **Alojamiento:** GitHub Pages.

## Estructura del repositorio

| Archivo | Contenido |
|---|---|
| `index.html` | La aplicación completa. |
| `config.js` | Dirección del proyecto de Supabase y clave pública (anon o publishable). |
| `schema.sql` | Tablas, funciones y reglas de seguridad de la base de datos. |
| `LEEME.md` | Guía paso a paso de instalación. |

## Instalación

Resumen; los detalles están en [`LEEME.md`](LEEME.md).

1. Crea un proyecto en Supabase y ejecuta `schema.sql` en **SQL Editor**.
2. Copia la **Project URL** y la clave pública en `config.js`.
3. Sube `index.html` y `config.js` a un repositorio de GitHub y activa **Settings → Pages** (rama `main`, carpeta raíz).
4. En Supabase, entra en **Authentication → URL Configuration** y pon la dirección de la app como **Site URL** y como **Redirect URL**.
5. Crea tu cuenta en la app y hazte administrador:

   ```sql
   insert into public.admins (user_id)
   select id from auth.users where email = 'tu-correo@ejemplo.com';
   ```

## Seguridad y datos

- La clave de `config.js` es pública por diseño. Los datos los protegen las reglas de seguridad por filas (RLS) de `schema.sql`:
  - Cada escalador solo puede leer y modificar su propio perfil.
  - Solo el administrador puede leer todos los perfiles.
  - La fase, el volumen y la nota del entrenador se guardan en un campo aparte que solo cambia el administrador, mediante la función `set_admin_fields`.
  - Sin iniciar sesión no se puede leer ni escribir nada.
- **Datos que se guardan:** nombre, apellidos, correo, edad, años escalando, grado, disponibilidad, material, historial de sesiones con su valoración y molestias, y ajustes de adaptación.

## Fundamentos del entrenamiento

Las pautas por edad y nivel siguen las recomendaciones de estos artículos de [Paso Clave](https://www.pasoclave.com):

- [¿Por qué entrenar para escalar?](https://www.pasoclave.com/por-que-entrenar-escalar/)
- [Entrenamiento para escaladores veteranos](https://www.pasoclave.com/entrenamiento-veteranos-escaladores-mayores/)
- [Entrenamiento de escalada para niños y adolescentes](https://www.pasoclave.com/entrenamiento-ninos-adolescentes-escalada/)

La app es una herramienta de planificación y no sustituye a un entrenador ni a un profesional sanitario. Ante dolor o molestias persistentes, sobre todo en los dedos de escaladores en edad de crecimiento, consulta a un especialista.

## Próximos pasos

- Versión como app para Android e iOS.
