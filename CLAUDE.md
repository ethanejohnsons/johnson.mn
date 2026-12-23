# Deployment rules

This repo deploys to the owner's home server automatically: every push to `main`
runs `docker compose up --build` from `compose.yaml` at the repo root.
You have no access to the server — the repo is the only way to change what runs.

## The site's address

`https://johnson.mn`, set by the `Host()` rule in `compose.yaml`.
Use `johnson-mn` for the service key and the router name.

## compose.yaml must

- Stay at the repo root, built from this repo (`build: .` or a subfolder).
- Put every web-facing service on the external `edge` network with the three
  `traefik.*` labels; the `loadbalancer.server.port` label must match the port
  the app listens on inside the container.
- Keep internal services (databases, workers) off `edge` and without `traefik` labels.
- Store data in named volumes.
- Keep the three home-only labels, unless the owner wants the site open to the internet.
  Changing them changes who can open it, so say so in the pull request.

## compose.yaml must never

- Publish host ports (`ports:`) — routing goes through Traefik only.
- Mount host paths (`/`, `/etc`, `/home`, `/var/run/docker.sock`, ...) — named volumes only.
- Use `privileged`, `network_mode: host`, `pid: host`, `cap_add` or `devices`.
- Contain readable secrets. Reference them as `${VAR}`. The encrypted values are in
  `deploy-secrets.txt`; the `new-site` skill's `site.sh secret` command adds them.

## Workflow

Open a pull request; don't push to `main`. Merging is the deploy.
To check a build locally: `docker compose build`.
