# 1. Setup

You fork the thermostat, install the Software Factory desktop app and connect it to your fork. The
only thing you type into the factory is your fork's address. You do not create or paste any token.

## Before you start

Install these on your Windows PC:

- [ ] **Git for Windows**: https://git-scm.com/download/win
- [ ] **GitHub CLI**: https://cli.github.com. Then sign in once:

  ```bash
  gh auth login
  ```

  The factory takes its GitHub access from this sign-in, so you never store a GitHub token in it.
- [ ] **One agent**, signed in:
  - **GitHub Copilot**: install the Copilot CLI, run `copilot` and sign in with `/login`, or
  - **Claude**: install Claude Code and run `claude auth login`.
- [ ] **.NET 10 SDK**: https://dotnet.microsoft.com/download, to run the thermostat's tests yourself.

## 1. Fork the thermostat

1. Open https://github.com/kuenstl/thermostat-demo and click **Fork**. Keep the name `thermostat-demo`.
2. In your fork, open **Settings → General → Features** and tick **Issues**. Forks have issues
   switched off, and the factory reads its tickets from them.
3. Open the **Actions** tab of your fork and click **I understand my workflows, go ahead and enable them**.
   The factory reads the CI result of every pull request from GitHub Actions.
4. Clone your fork and run the tests once:

   ```bash
   git clone https://github.com/<your-name>/thermostat-demo.git
   ```

   ```bash
   cd thermostat-demo
   dotnet test
   ```

   All tests pass and none are skipped.

## 2. Install the Software Factory

Install the desktop app with the Windows installer (`Software Factory_…_x64-setup.exe`). It installs for
your user only and needs no admin rights.

The trainer hands out the installer. You can also download it yourself: on
https://github.com/kuenstl/software-factory/actions open the latest green **build** run on `main`
and download the artifact **desktop-Windows**.

## 3. Connect the factory to your fork

1. Start **Software Factory**. On its first start the setup wizard **Set up Software Factory** opens
   by itself.
2. If the factory opens instead (for example after you clicked **Try the demo instead**), open
   **Getting started** in the left navigation (the flag icon) and click **Switch to real mode**.
3. **Where is your code?** Paste your fork's address and click **Continue**:

   ```text
   https://github.com/<your-name>/thermostat-demo
   ```

   From a GitHub address the factory chooses the rest by itself. Tickets come from **GitHub Issues**
   of the same repository, and builds from **GitHub Actions**. Leave **Use other systems** closed.
4. **Which agent works for you?** Choose **GitHub Copilot** or **Claude**, whichever you signed in
   above, and click **Save and continue**. If it says "Not found", install or sign in to the tool,
   then click **Look for the tools again**.
5. **Tokens, then start.** There is nothing to enter. `github-token` shows as **Optional**, because
   the factory uses your GitHub CLI sign-in. When **Ready for real mode?** lists everything as
   **Done**, click **Start in real mode**.

The factory restarts in real mode and reads the issues of your fork. Your fork has no issues yet,
which is expected: you create them in [step 3](03-backlog.md).

## Done when

- [ ] **Getting started** shows the setup as done ("The setup works: all … checks pass").
- [ ] **Health & settings** shows your fork as the repository and GitHub as the source of the token.
- [ ] `dotnet test` passes in your clone of the fork.

Something red? See [Troubleshooting](troubleshooting.md).

Next: [2. The thermostat](02-the-thermostat.md)
