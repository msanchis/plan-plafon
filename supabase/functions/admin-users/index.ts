// Plan Plafón: alta, baja y lista de escaladores. Solo para administradores.
// Desplegada en Supabase como «admin-users» (verify_jwt activado).
import { createClient } from "npm:@supabase/supabase-js@2";

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};
const json = (b: unknown, s = 200) =>
  new Response(JSON.stringify(b), { status: s, headers: { ...cors, "Content-Type": "application/json" } });

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ error: "Método no permitido" }, 405);
  try {
    const url = Deno.env.get("SUPABASE_URL")!;
    const anon = Deno.env.get("SUPABASE_ANON_KEY")!;
    const svc = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
    const authH = req.headers.get("Authorization") || "";
    const asUser = createClient(url, anon, { global: { headers: { Authorization: authH } }, auth: { persistSession: false } });
    const { data: u } = await asUser.auth.getUser();
    const me = u?.user;
    if (!me) return json({ error: "Inicia sesión" }, 401);
    const { data: isAdmin, error: e0 } = await asUser.rpc("is_admin");
    if (e0 || !isAdmin) return json({ error: "Solo el administrador puede hacer esto" }, 403);

    const adm = createClient(url, svc, { auth: { persistSession: false } });
    const b = await req.json().catch(() => ({}));
    const id = typeof b.id === "string" ? b.id : "";
    if (["disable", "enable", "delete"].includes(b.action)) {
      if (!/^[0-9a-f-]{36}$/.test(id)) return json({ error: "Usuario no válido" }, 400);
      if (id === me.id) return json({ error: "No puedes darte de baja a ti mismo" }, 400);
    }

    switch (b.action) {
      case "list": {
        const { data, error } = await adm.auth.admin.listUsers({ page: 1, perPage: 1000 });
        if (error) throw error;
        return json({
          users: data.users.map((x) => ({
            id: x.id, email: x.email, created_at: x.created_at, last_sign_in_at: x.last_sign_in_at,
            banned_until: (x as { banned_until?: string }).banned_until || null, confirmed: !!x.email_confirmed_at,
          })),
        });
      }
      case "create": {
        const email = String(b.email || "").trim().toLowerCase();
        const password = String(b.password || "");
        const nombre = String(b.nombre || "").trim().slice(0, 60);
        if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(email)) return json({ error: "Correo no válido" }, 400);
        if (password.length < 8) return json({ error: "La contraseña debe tener al menos 8 caracteres" }, 400);
        if (!nombre) return json({ error: "Falta el nombre" }, 400);
        const { data, error } = await adm.auth.admin.createUser({ email, password, email_confirm: true, user_metadata: { nombre } });
        if (error) throw error;
        const { error: e2 } = await adm.from("profiles").upsert({ id: data.user.id, data: { nombre, email } });
        if (e2) throw e2;
        return json({ id: data.user.id });
      }
      case "disable": {
        const { error } = await adm.auth.admin.updateUserById(id, { ban_duration: "876000h" });
        if (error) throw error;
        return json({ ok: true });
      }
      case "enable": {
        const { error } = await adm.auth.admin.updateUserById(id, { ban_duration: "none" });
        if (error) throw error;
        return json({ ok: true });
      }
      case "delete": {
        const { data: files } = await adm.storage.from("avatars").list(id);
        if (files && files.length) await adm.storage.from("avatars").remove(files.map((f) => `${id}/${f.name}`));
        const { error } = await adm.auth.admin.deleteUser(id);
        if (error) throw error;
        return json({ ok: true });
      }
      default:
        return json({ error: "Acción desconocida" }, 400);
    }
  } catch (e) {
    const m = e instanceof Error ? e.message : String(e);
    return json({ error: m }, 400);
  }
});
