How to create and use a Personal Access Token (PAT) for programmatic workflow_dispatch

1) Create PAT
- GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic) → Generate new token
- Scopes: repo, workflow

2) Use with gh CLI
- gh auth login --with-token < token
- gh workflow run ...
