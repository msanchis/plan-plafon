-- Plan Plafón: tablas y reglas de seguridad.
-- Pégalo entero en Supabase → SQL Editor → New query → Run.

create table if not exists public.profiles (
  id uuid primary key references auth.users on delete cascade,
  data jsonb not null default '{}'::jsonb,
  admin jsonb not null default '{"fase":"auto","vf":"","nota":""}'::jsonb,
  updated_at timestamptz not null default now()
);

create table if not exists public.admins (
  user_id uuid primary key references auth.users on delete cascade
);

alter table public.profiles enable row level security;
alter table public.admins enable row level security;

-- ¿El usuario actual es administrador?
create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.admins where user_id = auth.uid());
$$;
revoke execute on function public.is_admin() from public, anon;
grant execute on function public.is_admin() to authenticated;

-- Cada escalador ve su perfil; el administrador ve todos.
drop policy if exists "leer perfil" on public.profiles;
create policy "leer perfil" on public.profiles for select
  to authenticated
  using (id = auth.uid() or public.is_admin());

drop policy if exists "crear perfil propio" on public.profiles;
create policy "crear perfil propio" on public.profiles for insert
  to authenticated
  with check (id = auth.uid());

drop policy if exists "editar perfil propio" on public.profiles;
create policy "editar perfil propio" on public.profiles for update
  to authenticated
  using (id = auth.uid()) with check (id = auth.uid());

-- El escalador solo puede escribir sus datos, nunca los ajustes del entrenador.
revoke all on public.profiles from anon, authenticated;
revoke all on public.admins from anon, authenticated;
grant select on public.admins to authenticated;
grant select on public.profiles to authenticated;
grant insert (id, data) on public.profiles to authenticated;
-- "id" hace falta porque Supabase lo reescribe al guardar; la regla RLS impide cambiarlo por otro.
grant update (id, data) on public.profiles to authenticated;

drop policy if exists "ver si soy admin" on public.admins;
create policy "ver si soy admin" on public.admins for select
  to authenticated
  using (user_id = auth.uid());

-- Fecha de última modificación automática.
create or replace function public.touch_updated_at() returns trigger
language plpgsql set search_path = public as $$ begin new.updated_at = now(); return new; end $$;
drop trigger if exists profiles_touch on public.profiles;
create trigger profiles_touch before insert or update on public.profiles
  for each row execute function public.touch_updated_at();

-- Solo el administrador cambia fase, volumen y nota de un escalador.
create or replace function public.set_admin_fields(uid uuid, adm jsonb) returns void
language plpgsql security definer set search_path = public as $$
begin
  if not public.is_admin() then raise exception 'Solo el administrador'; end if;
  update public.profiles set admin = adm where id = uid;
end $$;
revoke execute on function public.set_admin_fields(uuid, jsonb) from public, anon;
grant execute on function public.set_admin_fields(uuid, jsonb) to authenticated;

-- DESPUÉS de crear tu cuenta en la app, conviértete en administrador
-- (cambia el correo por el tuyo y ejecuta solo esta línea):
-- insert into public.admins (user_id) select id from auth.users where email = 'tu-correo@ejemplo.com';

-- Fotos de perfil: bucket privado. Cada escalador sube y borra la suya; el administrador puede verlas.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('avatars','avatars', false, 1048576, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update set public=false, file_size_limit=excluded.file_size_limit, allowed_mime_types=excluded.allowed_mime_types;
drop policy if exists "foto: ver la propia o admin" on storage.objects;
create policy "foto: ver la propia o admin" on storage.objects for select to authenticated
  using (bucket_id='avatars' and ((storage.foldername(name))[1] = auth.uid()::text or public.is_admin()));
drop policy if exists "foto: subir la propia" on storage.objects;
create policy "foto: subir la propia" on storage.objects for insert to authenticated
  with check (bucket_id='avatars' and (storage.foldername(name))[1] = auth.uid()::text);
drop policy if exists "foto: cambiar la propia" on storage.objects;
create policy "foto: cambiar la propia" on storage.objects for update to authenticated
  using (bucket_id='avatars' and (storage.foldername(name))[1] = auth.uid()::text)
  with check (bucket_id='avatars' and (storage.foldername(name))[1] = auth.uid()::text);
drop policy if exists "foto: borrar la propia" on storage.objects;
create policy "foto: borrar la propia" on storage.objects for delete to authenticated
  using (bucket_id='avatars' and (storage.foldername(name))[1] = auth.uid()::text);

-- Alta y baja de escaladores: función «admin-users» (supabase/functions/admin-users/index.ts).
