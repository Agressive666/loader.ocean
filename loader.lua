export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    const username = url.searchParams.get("username");

    if (!username) {
      return new Response("Usuario nao informado", {
        status: 400
      });
    }

    // CONFIGURACOES DO GITHUB

    const githubApi =
      "https://api.github.com/repos/Agressive666/-OceanLife/contents/";

    const headers = {
      "Authorization": `Bearer ${env.GITHUB_TOKEN}`,
      "Accept": "application/vnd.github.raw+json",
      "User-Agent": "ocean-life-loader"
    };

    // BAIXAR WHITELIST

    const whitelistResponse = await fetch(
      githubApi + "whitelist.txt",
      { headers }
    );

    if (!whitelistResponse.ok) {
      return new Response(
        "Erro ao acessar whitelist: " + whitelistResponse.status,
        { status: 500 }
      );
    }

    const whitelistText = await whitelistResponse.text();

    // PROCESSAR WHITELIST

    const normalizedUsername = username.trim().toLowerCase();

    const whitelist = whitelistText
      .split(/\r?\n/)
      .map(name => name.trim().toLowerCase())
      .filter(name => name.length > 0);

    if (!whitelist.includes(normalizedUsername)) {
      return new Response("WHITELIST_ERROR", {
        status: 403,
        headers: {
          "Content-Type": "text/plain",
          "Cache-Control": "no-store"
        }
      });
    }

    // BAIXAR SCRIPT PRIVADO

    const scriptResponse = await fetch(
      githubApi + "ontop.lua",
      { headers }
    );

    if (!scriptResponse.ok) {
      return new Response(
        "Erro ao acessar script: " + scriptResponse.status,
        { status: 500 }
      );
    }

    const script = await scriptResponse.text();

    // ENTREGAR SCRIPT

    return new Response(script, {
      status: 200,
      headers: {
        "Content-Type": "text/plain; charset=utf-8",
        "Cache-Control": "no-store"
      }
    });
  }
};
