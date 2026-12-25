# Plan Plafón: puesta en marcha (Supabase + GitHub Pages)

Archivos:
- `index.html`: la app.
- `config.js`: aquí van la dirección y la clave pública de tu base de datos.
- `schema.sql`: crea las tablas y las reglas de seguridad.

## 1. Base de datos en Supabase
1. Crea una cuenta gratuita en https://supabase.com y pulsa **New project** (región recomendada: Europe West).
2. Entra en **SQL Editor → New query**, pega todo el contenido de `schema.sql` y pulsa **Run**.
3. Entra en **Project Settings → API**. Copia la **Project URL** y la clave **anon public**.
4. Abre `config.js` y sustituye `https://TU-PROYECTO.supabase.co` y `TU-CLAVE-ANON-PUBLICA` por esos dos valores.
   La clave anon es pública por diseño: lo que protege los datos son las reglas de `schema.sql`.

## 2. Publicar la app en GitHub Pages
1. Crea una cuenta en https://github.com y pulsa **New repository**. Ponle de nombre `plan-plafon` y márcalo como **Public**.
2. En el repositorio, pulsa **Add file → Upload files**, sube `index.html` y `config.js` y pulsa **Commit changes**.
3. Entra en **Settings → Pages**. En *Source* elige **Deploy from a branch**, la rama `main` y la carpeta `/ (root)`, y pulsa **Save**.
4. En 1-2 minutos la app estará en `https://TU-USUARIO.github.io/plan-plafon/`.

## 3. Conectar los correos de confirmación con la app
En Supabase, entra en **Authentication → URL Configuration**:
- **Site URL**: `https://TU-USUARIO.github.io/plan-plafon/`
- **Redirect URLs**: añade esa misma dirección.

## 4. Hacerte administrador
1. Abre la app, pulsa **Crear cuenta** con tu correo y confirma el enlace que te llega por correo.
2. En Supabase, entra en **SQL Editor** y ejecuta esta línea con tu correo:
   `insert into public.admins (user_id) select id from auth.users where email = 'tu-correo@ejemplo.com';`
3. Recarga la app: aparecerá la pestaña **Admin** con todos los escaladores.

## 5. Escaladores
Comparte la dirección de la app. Cada escalador crea su cuenta, confirma su correo y rellena su perfil.
Cada uno solo ve sus datos; tú ves los de todos y puedes poner fase, volumen y nota.

## A tener en cuenta
- **Correos de confirmación:** el servicio de correo incluido en Supabase envía muy pocos correos por hora.
  - Si se van a registrar muchas personas a la vez, configura tu propio servidor de correo en **Authentication → Emails → SMTP Settings**.
  - También puedes desactivar la confirmación en **Authentication → Sign In / Providers → Email → Confirm email**.
- **Pausa por inactividad:** los proyectos gratuitos de Supabase se pausan si pasan varios días sin uso. Se reactivan desde el panel.
- **Cambios en la app:** para actualizar la app, sube la nueva versión de `index.html` al repositorio. No toques `config.js`.
