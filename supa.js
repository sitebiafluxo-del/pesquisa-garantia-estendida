/* Liga o site ao Supabase: login por e-mail, banco (visitas e capa), fotos e downloads.
   Expõe window.claude.use(nome) com a mesma interface que o site usa dentro do Claude. */
(() => {
  const cfg = window.PESQUISA_CONFIG || {};
  const url = (cfg.SUPABASE_URL || '').replace(/\/$/, '');
  const configurado = /^https:\/\//.test(url) && !url.includes('SEU-PROJETO') && cfg.SUPABASE_ANON_KEY && !cfg.SUPABASE_ANON_KEY.includes('COLE-AQUI');
  window.FOTO_URL = configurado ? url + '/storage/v1/object/public/fotos/' : '';

  const caixa = () => {
    let b = document.getElementById('login');
    if (!b) {
      b = document.createElement('div');
      b.id = 'login';
      b.style.cssText = 'max-width:1180px;margin:20px auto 0;padding:0 max(4vw,16px)';
      document.querySelector('header.top').after(b);
    }
    return b;
  };
  const aviso = (txt, erro) => { const b = caixa(); b.innerHTML = ''; const d = document.createElement('div'); d.className = 'msg' + (erro ? ' err' : ''); d.textContent = txt; b.append(d); };

  if (!configurado || !window.supabase) {
    window.claude = { use: async () => null };
    aviso(!configurado ? 'Falta configurar o arquivo config.js com a URL e a chave pública do Supabase (veja o README).' : 'Não foi possível carregar o Supabase. Verifique a internet e recarregue a página.', true);
    return;
  }

  /* a sessão fica salva no aparelho e se renova sozinha: o link de acesso é pedido uma vez só */
  const sb = window.supabase.createClient(url, cfg.SUPABASE_ANON_KEY, {
    auth: { persistSession: true, autoRefreshToken: true, detectSessionInUrl: true, storageKey: 'pesquisa-ge-sessao' },
  });
  let email = null, papel = null;

  function mostrarLogin() {
    const b = caixa();
    b.innerHTML = `<form class="card" id="f-login" style="max-width:520px">
      <h2>Entrar</h2>
      <p class="mute" style="margin-top:0">Com senha você entra na hora. Sem senha, você recebe um link por e-mail: abra o link <b>neste mesmo aparelho e navegador</b>. É só uma vez: depois o acesso fica salvo aqui.</p>
      <label for="l-email">E-mail<input id="l-email" type="email" autocomplete="username" required></label>
      <label for="l-senha" style="margin-top:12px">Senha <small>(deixe em branco para receber o link)</small><input id="l-senha" type="password" autocomplete="current-password"></label>
      <div class="row" style="margin-top:12px"><button class="pri" type="submit" id="l-bt">Receber link de acesso</button></div>
      <p id="l-msg" role="status" style="margin:12px 0 0"></p></form>`;
    const senha = b.querySelector('#l-senha'), bt = b.querySelector('#l-bt');
    senha.addEventListener('input', () => { bt.textContent = senha.value ? 'Entrar' : 'Receber link de acesso'; });
    b.querySelector('form').addEventListener('submit', async ev => {
      ev.preventDefault();
      const em = b.querySelector('#l-email').value.trim().toLowerCase();
      const m = b.querySelector('#l-msg');
      bt.disabled = true;
      if (senha.value) {
        const { error } = await sb.auth.signInWithPassword({ email: em, password: senha.value });
        bt.disabled = false;
        if (!error) { location.reload(); return; }
        m.textContent = /invalid/i.test(error.message) ? 'E-mail ou senha incorretos.' : 'Não foi possível entrar: ' + error.message;
        return;
      }
      const { error } = await sb.auth.signInWithOtp({ email: em, options: { emailRedirectTo: location.origin + location.pathname } });
      bt.disabled = false;
      m.textContent = error ? (/rate|seconds|limit/i.test(error.message) ? 'Muitos pedidos de link em pouco tempo. Espere alguns minutos e tente de novo.' : 'Não foi possível enviar o link: ' + error.message) : `Enviamos um link para ${em}. Abra o e-mail neste aparelho e toque no link. Só é preciso fazer isso uma vez.`;
    });
  }

  function mostrarUsuario() {
    const p = document.querySelector('.top p');
    const s = document.createElement('span');
    s.textContent = ' · ' + email + ' ';
    const sair = document.createElement('button');
    sair.type = 'button'; sair.textContent = 'Sair';
    sair.style.cssText = 'min-height:0;padding:2px 10px;font-size:13px;background:transparent;color:#fff;border-color:rgba(255,255,255,.6)';
    sair.addEventListener('click', async () => {
      if (sair.dataset.ok !== '1') { sair.dataset.ok = '1'; sair.textContent = 'Confirmar saída (vai pedir novo link)'; setTimeout(() => { sair.dataset.ok = ''; sair.textContent = 'Sair'; }, 5000); return; }
      await sb.auth.signOut(); location.reload();
    });
    p.append(s, sair);
    if (!papel) aviso('O seu e-mail ainda não foi liberado para esta pesquisa. Peça ao responsável para incluí-lo.', true);
  }

  const pronto = (async () => {
    const { data: { session } } = await sb.auth.getSession();
    if (!session) { mostrarLogin(); return false; }
    email = (session.user.email || '').toLowerCase();
    const { data } = await sb.from('membros').select('papel').eq('email', email).maybeSingle();
    papel = data ? data.papel : null;
    mostrarUsuario();
    return true;
  })();

  const erro = e => {
    const x = new Error((e && e.message) || 'erro');
    x.code = e && (e.code === '42501' || /row-level security|permission|not allowed/i.test(e.message || '')) ? 'invalid_argument' : 'unavailable';
    return x;
  };

  /* ----- banco: coleções "visitas" e "tarefas", uma tabela cada (id, doc jsonb) ----- */
  const TABELAS = ['visitas', 'tarefas'];
  const estado = {};
  const st = t => (estado[t] ||= { ouvintes: [], timer: null, ligado: false });
  async function recarregar(t) {
    const e = st(t), docs = [];
    for (let de = 0; ; de += 1000) {
      const { data, error } = await sb.from(t).select('id,doc').order('id').range(de, de + 999);
      if (error) { e.ouvintes.forEach(o => o.onErr && o.onErr(erro(error))); return; }
      docs.push(...data);
      if (data.length < 1000) break;
    }
    const snap = { docs: docs.map(r => ({ id: r.id, data: () => r.doc })), metadata: { fromCache: false } };
    e.ouvintes.forEach(o => o.cb(snap));
  }
  const agendar = t => { const e = st(t); clearTimeout(e.timer); e.timer = setTimeout(() => recarregar(t), 400); };

  const db = {
    collection(nome) {
      if (!TABELAS.includes(nome)) throw new Error('coleção desconhecida');
      return {
        doc(id) {
          id = id || crypto.randomUUID();
          return {
            id,
            async set(doc) { const { error } = await sb.from(nome).upsert({ id, doc }); if (error) throw erro(error); agendar(nome); },
            async delete() { const { error } = await sb.from(nome).delete().eq('id', id); if (error) throw erro(error); agendar(nome); },
          };
        },
        onSnapshot(cb, onErr) {
          const e = st(nome);
          e.ouvintes.push({ cb, onErr });
          recarregar(nome);
          if (!e.ligado) {
            e.ligado = true;
            sb.channel(nome).on('postgres_changes', { event: '*', schema: 'public', table: nome }, () => agendar(nome)).subscribe();
            addEventListener('focus', () => agendar(nome));
          }
          return () => {};
        },
      };
    },
    doc(caminho) {
      const id = String(caminho).split('/')[1] || 'main';
      return {
        onSnapshot(cb) {
          sb.from('config').select('doc').eq('id', id).maybeSingle().then(({ data }) => cb({ exists: !!data, data: () => (data ? data.doc : undefined) }));
          return () => {};
        },
        async set(doc) { const { error } = await sb.from('config').upsert({ id, doc }); if (error) throw erro(error); },
      };
    },
  };

  /* ----- fotos (bucket público "fotos", nomes aleatórios) ----- */
  const assets = {
    async upload(blob, { type } = {}) {
      const ext = { 'image/png': 'png', 'image/webp': 'webp' }[type] || 'jpg';
      const nome = crypto.randomUUID() + '.' + ext;
      const { error } = await sb.storage.from('fotos').upload(nome, blob, { contentType: type || 'image/jpeg' });
      if (error) { const x = erro(error); if (/size|large/i.test(error.message || '')) x.code = 'too_large'; throw x; }
      return { id: nome };
    },
    async delete(id) { await sb.storage.from('fotos').remove([id]); },
  };

  /* ----- downloads ----- */
  const downloads = {
    async save({ filename, data }) {
      const blob = data instanceof Blob ? data : new Blob([data]);
      const a = document.createElement('a');
      a.href = URL.createObjectURL(blob); a.download = filename;
      document.body.append(a); a.click(); a.remove();
      setTimeout(() => URL.revokeObjectURL(a.href), 10000);
      return { status: 'saved' };
    },
  };

  const user = { async can() { return !!papel; }, async canEdit() { return papel === 'admin'; } };

  window.claude = {
    async use(nome) {
      const ok = await pronto;
      if (!ok) return null;
      return { db, assets, downloads, user }[nome] || null;
    },
  };
})();
