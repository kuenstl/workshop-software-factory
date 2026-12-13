# 2. Setup

You create your own copy of the thermostat, install the Software Factory desktop app and connect it
to your repository. The only thing you type into the factory is your repository's address. You do not create or paste any token.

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

## 1. Create your own thermostat repository

You get your own copy of the thermostat from a template. A copy works in a company organization too:
every attendee can have one there, it can be private, and Issues are on from the start.

1. Open https://github.com/kuenstl/thermostat-demo and click **Use this template → Create a new repository**.
2. Fill in the form:
   - **Owner**: your personal account, or your company organization if you may create repositories there.
   - **Repository name**: `thermostat-<your-name>`, unique within the owner.
   - **Private** or **Public**: either works.

   Then click **Create repository**.
3. Open the **Actions** tab of your new repository. If GitHub asks, enable the workflows. The factory
   reads the CI result of every pull request from GitHub Actions. In a company organization, Actions
   must be allowed by its policy; ask your GitHub admin if the tab says they are disabled.
4. Clone your repository and run the tests once:

   ```bash
   git clone https://github.com/<owner>/thermostat-<your-name>.git
   ```

   ```bash
   cd thermostat-<your-name>
   dotnet test
   ```

   All tests pass and none are skipped.

## 2. Install the Software Factory

Install the desktop app with the Windows installer (`Software Factory_…_x64-setup.exe`). It installs for
your user only and needs no admin rights.

The trainer hands out the installer. You can also download it yourself: on
https://github.com/kuenstl/software-factory/actions open the latest green **build** run on `main`
and download the artifact **desktop-Windows**.

## 3. Connect the factory to your repository

1. Start **Software Factory**. On its first start the setup wizard **Set up Software Factory** opens
   by itself.
2. If the factory opens instead (for example after you clicked **Try the demo instead**), open
   **Getting started** in the left navigation (the flag icon) and click **Switch to real mode**.
3. **Where is your code?** Paste your repository's address and click **Continue**:

   ```text
   https://github.com/<owner>/thermostat-<your-name>
   ```

   From a GitHub address the factory chooses the rest by itself. Tickets come from **GitHub Issues**
   of the same repository, and builds from **GitHub Actions**. Leave **Use other systems** closed.
4. **Which agent works for you?** Choose **GitHub Copilot** or **Claude**, whichever you signed in
   above, and click **Save and continue**. If it says "Not found", install or sign in to the tool,
   then click **Look for the tools again**.
5. **Tokens, then start.** There is nothing to enter. `github-token` shows as **Optional**, because
   the factory uses your GitHub CLI sign-in. When **Ready for real mode?** lists everything as
   **Done**, click **Start in real mode**.

The factory restarts in real mode and reads the issues of your repository. It has no issues yet,
which is expected: each exercise creates the issues it needs.

## Done when

- [ ] **Getting started** shows the setup as done ("The setup works: all … checks pass").
- [ ] **Health & settings** shows your repository and GitHub as the source of the token.
- [ ] `dotnet test` passes in your clone.

Something red? See [Troubleshooting](troubleshooting.md).

Next: [3. Your factory folder](03-your-factory-folder.md)
