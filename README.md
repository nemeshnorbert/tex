# TeX

Keep this checkout named `tex` under a development directory such as
`~/dev`. Each document is an independent Git checkout beside it or one
level below a group directory. There are no submodules.

## First use

On Linux install Docker Engine with Compose, VS Code and Dev Containers.
For a new machine after publication, run:

```bash
mkdir -p ~/dev/math-notes
cd ~/dev
git clone git@github.com:nemeshnorbert/tex.git
git clone git@github.com:nemeshnorbert-math-notes/dunford-pettis-property.git math-notes/dunford-pettis-property
cd tex
code .
```

If the migration already created these directories, just open `~/dev/tex`.
Choose **Dev Containers: Reopen in Container**. The first build may download
TeX Live. The container runs as scribbler (UID/GID 1000 by default) without sudo.

The parent of tex is mounted read/write at `/workspace`, including unrelated
files and repositories. Use a dedicated parent if you want to limit access.
Never clone tex directly under your home directory with this configuration.
The editor opens /workspace. Shared settings live in .devcontainer/devcontainer.json
so the parent needs no .vscode folder. Rebuild the container after changing
the configuration.

Clone more repositories directly under ~/dev or under publications, research,
math-notes or robotics. No rebuild is needed. Use **Git: Open Repository**
if a clone is missing in Source Control. Commit and back up each repository
separately.

## Writing and building

Open the main TeX document. Save to build, or use **Ctrl+Alt+B**.
**Ctrl+Alt+V** opens the PDF. LaTeX Workshop uses latexmk with pdfLaTeX
and SyncTeX. Output goes into `out/` beside the root document. For a chapter,
use a TeX root directive if automatic root detection is ambiguous.

To run the same recipe in the container terminal from the workspace root:

```bash
bash tex/.devcontainer/build.sh research/my-paper/main.tex
```

The build script uses the shared .latexmkrc inherited from tex_notes unless
the document directory has its own .latexmkrc or latexmkrc. Keep any custom
rules in the paper. Review unfamiliar repositories before building because
latexmk configuration can execute code and all mounted papers are writable.

The workspace includes LaTeX Workshop and Vim. Update the shared
settings in .devcontainer/devcontainer.json. Document edits need no rebuild.

## Image maintenance

The Dockerfile matches the Mathematics build through its TeX Live installation.
Keep both initial RUN instructions unchanged. Add packages in the third RUN.
Scientific Python and elan are inherited from the shared installation.
Node.js and Codex are outside this shared portion.

From the tex checkout, use the same Docker context and builder as Mathematics.
Check the build output before opening the container:

```bash
BUILDKIT_PROGRESS=plain docker compose -f .docker/docker-compose.yml build tex
```

Look for CACHED on the first two RUN steps. This is a real build. If either
starts running, Ctrl+C stops it. A different Ubuntu image digest, platform,
build arguments or builder cache can cause a miss. An existing image alone
does not ensure that the builder still has its cache records. Avoid --pull,
--no-cache and cache pruning when trying to reuse the installation.

After building, open in VS Code or run a terminal directly:

```bash
docker compose -f .docker/docker-compose.yml run --rm tex bash
```

## Codex

Rebuild the Dev Container after applying this change. The image includes
the stable Codex CLI. Each Dev Container start checks npm for a newer
stable version as scribbler. Run the check manually at any time:

```bash
bash /workspace/tex/.devcontainer/update-codex.sh
codex login status
```

Sign in with ChatGPT in the Codex panel or use `codex login --device-auth`.
VS Code manages the openai.chatgpt extension separately. Keep its automatic
updates enabled. Check the installed version in the Dev Container extensions view.

The nemeshnorbert-tex-codex Docker volume holds ~/.codex across rebuilds,
including any file-based credentials and session history. Protect this volume
and avoid removing it with Compose down -v. It is separate from the host home
and the Mathematics container. The workspace still exposes the full parent
directory and any forwarded Git credentials to tools running inside the container.
