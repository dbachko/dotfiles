# Local AI

A local MLX model server with Open WebUI in front of it, reachable at `*.localhost` names. Home profile only.

| URL | What |
| --- | --- |
| `http://open-webui.localhost`, `http://oi.localhost` | Open WebUI (container in OrbStack, host port 18080) |
| `http://mlx.localhost` | MLX OpenAI-compatible API (port 8080) |

Everything listens on loopback only: Caddy, dnsmasq, the MLX server and the Open WebUI port are bound to `127.0.0.1`,
so nothing is reachable from other machines on the network.

`mise bootstrap` installs the pieces (OrbStack, Caddy, dnsmasq, `mlx-lm`, `huggingface-hub`, `llm`),
links the three commands below into `~/.local/bin`, installs the model server's LaunchAgent,
and brings the Open WebUI container up. Both are declared in `mise/config.home.toml`.

## First run

Pick a model first (see [Model](#model)), then:

```sh
local-services install   # dnsmasq + Caddy for *.localhost; asks for sudo once (/etc/resolver)
mlx-lm-server start      # first start downloads the model
```

## Commands

- `mlx-lm-server start|stop|restart|status|logs|test|run`: the model server, run by the LaunchAgent `dev.mise.mlx-lm-server`.
  It starts on demand, not at login. Logs go to `~/Library/Logs/mlx-lm-server.log`.
- `open-webui up|stop|restart|down|update|logs|ps`: the Open WebUI container. `mise bootstrap` already keeps it up.
- `local-services start|stop|reload|status|test [host]|add <name> <port>`: Caddy routes in `Caddyfile`.

## Model

The model name is not kept in the repo. Set it in `mise/config.local.toml` (not tracked), as a Hugging Face repo or a local path:

```toml
[vars]
mlx_model = "owner/model-name"
```

After setting or changing it:

```sh
mise bootstrap macos launchd-agents apply && mlx-lm-server restart
```

To try another model without changing the config, run it in the foreground:

```sh
mlx-lm-server stop
MLX_LM_MODEL=owner/model-name mlx-lm-server run
```

## Troubleshooting

- `mlx.localhost` returns 502: Caddy is up but MLX isn't; check `mlx-lm-server status` and `mlx-lm-server logs`.
- `open-webui.localhost` shows another app: something else holds port 18080 (`lsof -nP -iTCP:18080 -sTCP:LISTEN`).
- Route changes not picked up: `local-services reload`.
