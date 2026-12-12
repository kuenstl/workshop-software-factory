# Troubleshooting

| Symptom | Cause and fix |
| --- | --- |
| The wizard says **Git was not found** | Install Git for Windows, then click **Check git again**. |
| The wizard does not accept the address | Paste the address as the browser shows it: `https://github.com/<owner>/thermostat-<your-name>`. No `http://`, no user name or token in it. |
| **Which agent works for you?** says "Not found" for Copilot or Claude | Install the CLI and sign in (`copilot` then `/login`, or `claude auth login`), then click **Look for the tools again**. If you installed it while the wizard was open, restart the app. |
| **Ready for real mode?** says `github-token` is missing | The GitHub CLI is not installed or not signed in. Run `gh auth login` and `gh auth status`, then open the wizard again: **Getting started → Run setup again**. |
| No tickets under **I Refine** | Issues are off on your repository (**Settings → General → Features → Issues**; a copy from the template has them on), or the factory has not read them yet: it picks up new issues by itself, so wait a moment. |
| A new issue does not show up | The factory picks up new issues by itself. Wait a moment; if it still does not show, check that it is open on the same repository (**Health & settings**). |
| `gh issue create` fails | Run it inside your clone, so `gh` knows the repository. `could not add label: 'bug' not found`: create the label once with `gh label create bug`, then run the command again. Not signed in: `gh auth login`. |
| **Check against today's code** fails with an error, not with failing scenarios | Your repository's `main` does not build. Run `dotnet test` in your clone and fix `main` first. |
| **Approve and start** says the run did not start | The reason is shown on the plan page, for example no agent available or the limit of runs reached. Fix it and click **Start run**. |
| A run stopped | Open it under **III Implementation** and read **How it stopped** and **Open questions** first, then **Steps taken**. |
| **Use this template** is missing on thermostat-demo | Ask the trainer: the repository must be marked as a template. |
| You cannot choose your company organization as owner | You may not create repositories there. Use your personal account, or ask your GitHub admin. |
| The pull request has no **build** check | Actions are off on your repository: open its **Actions** tab and enable the workflows. In a company organization, its Actions policy may block them; ask your GitHub admin. |
| Anything else | **Health & settings** shows the factory's connections and where its GitHub access comes from. For the factory itself, see the Software Factory documentation: [desktop app and server](https://github.com/kuenstl/software-factory/blob/main/docs/desktop-and-server.md), [agents (Copilot and Claude)](https://github.com/kuenstl/software-factory/blob/main/docs/copilot-executor.md). |
