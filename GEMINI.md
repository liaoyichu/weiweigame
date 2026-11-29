# Workspace Auto-Sync & Deployment Rules

Whenever any game file (`index.html`, `assets/`, etc.) in this repository is modified, **always automatically keep both local and remote (`github.io`) in sync** before finishing your turn:

1. **Verify Changes**:
   - Run an inline JS syntax check on `index.html` and run relevant Playwright verification scripts so zero runtime/shader regressions are shipped.
2. **Keep Local Port `8080` Running & Synced**:
   - Ensure a local HTTP server is listening on port `8080` serving the repository root (`lsof -i :8080 || python3 -m http.server 8080`). Because `http.server` reads directly from the working directory, `http://127.0.0.1:8080/` and `http://localhost:8080/` immediately reflect every local save.
3. **Commit & Auto-Push to `origin/master` (`github.io`)**:
   - Stage only the intentionally modified files (do not stage untracked debug/temp files), commit with a clear Chinese message, and push to `origin master` (`git -c http.version=HTTP/1.1 -c http.postBuffer=524288000 push origin master`, also triggered automatically by `.git/hooks/post-commit`).
4. **Verify GitHub Pages Deployment**:
   - Watch the `Deploy to GitHub Pages` GitHub Actions workflow (`gh run watch ... --exit-status`) until `success`, and confirm `https://liaoyichu.github.io/weiweigame/` serves the updated code.
