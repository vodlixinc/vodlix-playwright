# Vodlix Playwright Tests

QA test recording repo for [vodlix.com](https://vodlix.com).

---

## Setup

> **Prerequisites:** [Node.js LTS](https://nodejs.org) must be installed first.

**Mac / Linux** — open Terminal in this folder:
```bash
./setup.sh
```

**Windows** — open PowerShell in this folder:
```powershell
powershell -ExecutionPolicy Bypass -File setup.ps1
```

The script checks for Node.js, installs npm dependencies, and downloads the Chromium browser automatically.

---

## Record a New Test

1. Run the recorder and interact with the app:
   ```bash
   npm run record:vodlix
   ```
2. Playwright opens a browser + inspector. Do your flow.
3. Copy the generated code from the inspector.
4. Save it as `tests/<feature-name>.spec.ts`.

---

## Run Tests

```bash
npm test              # headless (CI)
npm run test:headed   # with browser visible
npm run report        # open last HTML report
```

---

## Adding Tests

- One file per feature: `tests/login.spec.ts`, `tests/checkout.spec.ts`, etc.
- Use `baseURL` (`https://vodlix.com`) — just do `page.goto('/')` or `/some-path`.
- Screenshots & videos auto-save on failure in `test-results/`.

---

## File Structure

```
tests/
  example.spec.ts     ← starter template
  <your-feature>.spec.ts
playwright.config.ts  ← config (baseURL, browsers, retries)
```
