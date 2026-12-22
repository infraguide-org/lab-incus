# lab-incus
Build and operate an Incus cluster with system containers and virtual machines

## Repository layout
| Path | Content |
|---|---|
| `conf/` | `meta.yaml` - the labs this one builds on, `env/` - network and host layout of the environment, `tmuxp/` - tmux session with a window per host group. The cloud-init of the bare-metal host is `conf/user-data.yaml` of setup-sandbox, the same for every lab |
| `slides/` | slide sources (`src`) |

## Slides
No slides are published yet. Once they are, they will be available on GitHub Pages at
[infraguide-org.github.io/lab-incus](https://infraguide-org.github.io/lab-incus/) and on [infraguide.org](https://infraguide.org).
