# DevOps CI/CD (GitHub Actions) — evidence

Real GitHub Actions runs (public repos under `antafre`):

- `my-first-cicd` (Hello pipeline): https://github.com/antafre/my-first-cicd/actions/runs/50560264082 (success)
- `cicd-python-app` (Python lint/test matrix + Docker build): https://github.com/antafre/cicd-python-app (workflow runs in Actions; initial run failed due to Python 3.9 on ubuntu-latest, fixed by matrix update)
- `cicd-node-app` (Node.js lint/test matrix + Docker build): https://github.com/antafre/cicd-node-app/actions/runs/50578324879 (success)
- `cicd-go-app` (Go lint/test/coverage + Docker build): https://github.com/antafre/cicd-go-app/actions/runs/50578377207 (success)

Notes:
- Each CI/CD task is implemented as a separate public repo (`cicd-*`) so Actions can run with real logs.
- This folder collects links/log pointers; see each repo's `.github/workflows/` and Actions tab for full logs.
