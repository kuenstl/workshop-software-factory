# 2. Setup

Create your copy of the thermostat, install the desktop app and connect the two. You type only your
repository's address; no token.

## Before you start

On your Windows PC:

- [ ] [Git for Windows](https://git-scm.com/download/win)
- [ ] [GitHub CLI](https://cli.github.com), then sign in once (the factory uses this sign-in):

  ```bash
  gh auth login
  ```

- [ ] One agent, signed in: **GitHub Copilot** (Copilot CLI: run `copilot`, then `/login`) or
  **Claude** (Claude Code: `claude auth login`).
- [ ] [.NET 10 SDK](https://dotnet.microsoft.com/download)

## 1. Create your thermostat repository

1. On https://github.com/kuenstl/thermostat-demo click **Use this template → Create a new repository**.
   Owner: your account or your company organization. Name: `thermostat-<your-name>`. Private or public.
2. Open the new repository's **Actions** tab and enable the workflows if asked. Disabled by your
   organization? Ask your GitHub admin.
3. Clone it and run the tests; all must pass:

   ```bash
   git clone https://github.com/<owner>/thermostat-<your-name>.git
   ```

   ```bash
   cd thermostat-<your-name>
   dotnet test
   ```

## 2. Install the Software Factory

Run the Windows installer `Software Factory_…_x64-setup.exe` (no admin rights needed). The trainer hands
it out; or download the artifact **desktop-Windows** from the latest green **build** run on `main` at
https://github.com/kuenstl/software-factory/actions.

## 3. Connect the factory to your repository

1. Start **Software Factory**. The wizard **Set up Software Factory** opens. (If the factory opens
   instead: **Getting started** → **Switch to real mode**.)
2. **Where is your code?** Paste `https://github.com/<owner>/thermostat-<your-name>` and click
   **Continue**. Leave **Use other systems** closed.
3. **Which agent works for you?** Choose the one you signed in and click **Save and continue**.
4. **Tokens, then start.** Nothing to enter. When everything shows **Done**, click **Start in real mode**.

The factory restarts and finds no issues yet. That is expected: each exercise creates its own.

Your team works with Jira? The workshop does not need it; for later, see [Setup with Jira](jira-setup.md).

## Done when

- [ ] **Getting started** says "The setup works".
- [ ] **Health & settings** shows your repository.
- [ ] `dotnet test` passes in your clone.

Something red? [Troubleshooting](troubleshooting.md).

Next: [3. Your factory folder](03-your-factory-folder.md)
