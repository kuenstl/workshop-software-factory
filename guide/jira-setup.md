# Setup with Jira

The workshop uses GitHub Issues: you need nothing on this page for steps 1–15. Use it when your
team's tickets live in **Jira Data Center** (8.14 or later), for [your own repository](16-your-own-repository.md)
or for a trainer who runs the workshop on Jira.

You prepare four things in Jira (a user, a project, issue types, custom fields), then tell the factory
about them. The factory's **Health & settings** page checks the result against Jira before anyone
approves a spec.

Jira administration needs the **Jira Administrators** permission. No admin at hand? Send this page to
yours.

## 1. A user and a token for the factory

The factory writes comments, creates issues and sub-tasks and moves tickets. It does so under one Jira
user; agents never see its token.

1. Take a technical user (e.g. `svc-software-factory`) or, for a try-out, your own.
2. Give it these project permissions (**Project settings → Permissions**):
   - **Browse Projects**
   - **Create Issues** (also covers sub-tasks)
   - **Add Comments**
   - **Transition Issues** (only if you set a workflow in [step 6](#6-tell-the-factory))
3. Signed in as that user: **Profile → Personal Access Tokens → Create token**. Give it a name
   (`Software Factory`) and an expiry date. Copy the token; Jira shows it only once.

## 2. The project

Use your team's project, or create one for a try-out: **Projects → Create project** →
**Scrum software development** (or Kanban). Note the **key**: capital letters and digits only, e.g.
`ACME` or `THJK` (thermostat + your initials).

The factory syncs every issue of the project. Only some of them are work for it? Narrow it with `Jql`
in [step 6](#6-tell-the-factory), e.g. `statusCategory != Done AND issuetype not in (Epic)`.

## 3. Issue types

The issue type of a ticket decides which run starts when its plan is approved
(`factory/run-types.yaml`, `issueTypes`):

| Issue type in Jira | Run type | What the agent does |
| --- | --- | --- |
| Story, Task, Feature, Improvement | `implement-ticket` | Implements the spec, with tests |
| Bug, Defect | `fix-bug` | Reproduces the bug in a failing test first, then fixes it |
| Refactoring, Tech Debt | `refactor` | Changes the structure, not the behaviour |
| Test | `add-tests` | Adds tests, no production code |
| Flaky Test | `fix-flaky-test` | Makes one test deterministic |
| any other | `implement-ticket` (`defaultRunType`) | |

You also need **one sub-task type**: when you approve a plan, the factory can split it into sub-tasks
(Jira's default is `Sub-task`; a German Jira calls it `Unteraufgabe`).

Check the project's types under **Project settings → Issue types**. A type is missing?

1. **Administration (⚙) → Issues → Issue types → Add issue type**, e.g. `Refactoring` (standard
   type) or `Technical task` (sub-task type).
2. **Issue type schemes** → the project's scheme → **Edit** → drag the new type into
   **Issue types for current scheme** → **Save**.

Your types have other names (`Anforderung`, `Fehler`)? Keep them, and list them under `issueTypes` in
your `run-types.yaml` instead. One issue type may belong to only one run type.

## 4. Custom fields

Jira has no standard field for acceptance criteria. All fields below are optional; without them the
factory still works, it just keeps the rules in the description and comments.

| Field | Type | Factory setting | What for |
| --- | --- | --- | --- |
| Acceptance criteria | Text Field (multi-line) | `AcceptanceCriteriaField` | The refined rules, one per line; read by the sync, written on approval |
| Epic Name | Jira Software's own | `EpicNameField` | Needed when the factory creates a new feature as an epic |
| Epic Link | Jira Software's own | `EpicLinkField` | Links a new feature to the epic named in its refinement |

To add **Acceptance criteria**:

1. **Administration (⚙) → Issues → Custom fields → Add custom field → Text Field (multi-line)**.
2. Name: `Acceptance criteria`. **Create**.
3. Tick the project's screens (create, edit and view screen of the project's screen scheme) →
   **Update**. A field missing from the create screen makes every create fail with
   "Field … cannot be set".

To find a field's **id** (`customfield_10200`): in **Custom fields**, open the field's **⚙ →
Configure**; the address ends in `customFieldId=10200`. Or open
`https://<your-jira>/rest/api/2/field` in the browser: it lists every field with its id, Epic Name and
Epic Link too.

### Fields your project requires

Many projects make fields required: **Component/s**, a team, a product select. The factory must fill
them, or Jira refuses the issues it creates. Note each required field's id and a value; they go into
`FeatureFields` (new features) and `SubTaskFields` (sub-tasks) in [step 6](#6-tell-the-factory). The
value is written as Jira's REST API takes it:

| Field kind | Value |
| --- | --- |
| Components | `[{"name":"Thermostat"}]` |
| Single select | `{"value":"Heating"}` |
| Text | `"Team Blue"` |
| Number | `3` |

## 5. Workflow statuses (optional)

The factory can move a ticket on the board. Note the **status names** (not the transition names) of
your workflow, under **Project settings → Workflows**:

| Moment | Example status |
| --- | --- |
| Spec approved | `Selected for Development` |
| A run that changes code starts | `In Progress` |
| The run opened its pull request | `In Review` |

A transition with a screen of required fields cannot be done by the factory; the move is audited as
failed and the work goes on.

## 6. Tell the factory

1. **Getting started → Run setup again** (or the wizard at first start).
2. **Where is your code?** Your repository's address. With GitHub: open **Use other systems** and tick
   **Tickets from Jira instead of GitHub Issues**. Enter the **Jira address** (`https://…`) and the
   **Jira project key**.
3. **Tokens, then start.** Paste the token from [step 1](#1-a-user-and-a-token-for-the-factory) into
   `jira-token`. It goes to the protected store, never into a file.
4. Close the factory. Open `settings.json` in `%LOCALAPPDATA%\SoftwareFactory\data` and add your
   values from steps 2–5 to `Factory:Jira`. Leave out what you do not use:

   ```json
   {
     "Factory": {
       "Jira": {
         "BaseUrl": "https://jira.example.com",
         "Jql": "statusCategory != Done AND issuetype not in (Epic)",
         "FeatureIssueTypes": [ "Story", "Bug", "Task" ],
         "SubTaskIssueType": "Sub-task",
         "AcceptanceCriteriaField": "customfield_10200",
         "EpicLinkField": "customfield_10101",
         "FeatureFields": { "components": "[{\"name\":\"Thermostat\"}]" },
         "SubTaskFields": { "components": "[{\"name\":\"Thermostat\"}]" },
         "Workflow": {
           "SpecApproved": "Selected for Development",
           "RunStarted": "In Progress",
           "PullRequestOpened": "In Review"
         }
       }
     }
   }
   ```

   - `FeatureIssueTypes`: the types a new feature from a refinement can be created as; the first is
     the default.
   - `FeatureFields`, `SubTaskFields`: each value is JSON **inside a string**, so quotes are escaped
     (`\"`). A value that is not JSON stops the start and names the key.
   - `Jql`: no `ORDER BY`.
5. Start the factory again.

All settings: [desktop app and server guide](https://github.com/kuenstl/software-factory/blob/main/docs/desktop-and-server.md#a-customised-jira-project-req-jby9-adr-gcr8).

## Done when

- [ ] **Health & settings**: the **Jira** check is green and names your user and the issue types it
      checked. Red? It names each missing type, each required field nothing fills and each field
      that is not on the create screen: fix that in Jira or in `settings.json`, then check again.
- [ ] **I Refine** lists the issues of your project, without sub-tasks.
- [ ] A test ticket: refine it to an approved spec; the comment appears in Jira, and the ticket moves to
      your `SpecApproved` status if you set one.

Something red? [Troubleshooting](troubleshooting.md).

Back to [2. Setup](02-setup.md) or [16. Your own repository](16-your-own-repository.md).
