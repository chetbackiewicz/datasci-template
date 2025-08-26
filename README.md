# Data Science Dev Environment Template (GitHub Codespaces + JupyterLab)

Simple, batteries-included starting point to spin up a reproducible data science environment in minutes using GitHub’s “Use this template” + Codespaces. It also shows how to run JupyterLab inside a Codespace and how to work locally if you prefer.

## Quick start

1) Create your repo from this template
- On GitHub, Fork this Repository
- Name it, choose visibility, and create

2) Launch a Codespace or JupyterLab
- Open your new repo → Code → Create codespace on main
- The VS Code (web) editor will open in your browser

3) Choose how you want to work
- Option A: Use VS Code’s built-in Jupyter Notebooks (recommended for most)
- Option B: Run JupyterLab UI inside the Codespace (instructions below)

---

## Option A: VS Code Notebooks in Codespaces

Works out-of-the-box. Create or open any `.ipynb` file and run cells. The Python extension is preinstalled in Codespaces. If you need packages, create a virtual environment and install them as shown below.

## Option B: JupyterLab inside Codespaces

Set up a clean virtual environment and start JupyterLab on a forwarded port.

1) Create and activate a virtual environment

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
```

2) Install JupyterLab (and register a kernel, optional but handy)

```bash
pip install jupyterlab ipykernel
python -m ipykernel install --user --name=datasci-template --display-name "Python (datasci-template)"
```

3) Start JupyterLab on a Codespaces port

```bash
jupyter lab --ip 0.0.0.0 --port 8888 --no-browser
```

- When prompted, Codespaces will forward port 8888. Keep it Private and click Open in Browser.
- In JupyterLab, pick the "Python (datasci-template)" kernel for notebooks.

4) Save your environment (recommended)

```bash
pip freeze > requirements.txt
```

> Tip: Next time you open the Codespace, just `source .venv/bin/activate` and `pip install -r requirements.txt` to restore packages.

---

## Local development (optional)

Prefer running locally instead of Codespaces?

- Requirements: Git, Python 3.10+, Node optional, and either VS Code or your favorite editor.
- Clone your repo, then create a venv and install deps:

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt  # if present
```

- Run JupyterLab locally:

```bash
jupyter lab
```

> Pro tip: If you plan to use containers locally, add a `.devcontainer` later and open with “Dev Containers” (VS Code). See Next steps.

---

## Suggested project layout

- `notebooks/` — exploratory work, EDA, experiments
- `src/` — reusable Python modules and pipelines
- `data/` — data files (consider subfolders: `raw/`, `interim/`, `processed/`) and add a `.gitignore`
- `models/` — trained models and artifacts (often `.gitignored`)
- `reports/` — generated figures, dashboards, and write-ups
- `requirements.txt` — pinned Python dependencies for reproducibility

Create folders as needed; this template is intentionally minimal.

---

## Common tasks

- Create venv: `python3 -m venv .venv && source .venv/bin/activate`
- Install deps: `pip install -r requirements.txt`
- Add a dep: `pip install <pkg> && pip freeze > requirements.txt`
- Start JupyterLab: `jupyter lab --ip 0.0.0.0 --port 8888 --no-browser` (Codespaces) or just `jupyter lab` (local)

---

## Troubleshooting

- venv creation fails on Debian/Ubuntu
	- Run: `sudo apt-get update && sudo apt-get install -y python3-venv`
- Port doesn’t open in Codespaces
	- Open the Ports panel → ensure 8888 is forwarded → Right-click → Open in Browser
- Jupyter kernel not listed in JupyterLab
	- Re-run: `python -m ipykernel install --user --name=datasci-template --display-name "Python (datasci-template)"`

---

## Next steps (optional improvements)

- Add a `.devcontainer/` to preinstall Python, extensions, and tools (black, isort, ruff, mamba, etc.)
- Add a CI workflow (lint, tests) and a data-friendly `.gitignore`
- Add Makefile or task runner for repeatable commands

---

## License

MIT — use freely.