# Project coordinator: what the official docs say

Collected 2026-12-10. Main source: https://code.claude.com/docs/en/claude-projects (quoted verbatim).
Support articles: 9517075, 9519177, 18672918, 11817273 on support.claude.com.

## What it is
- "A project is one coordinating conversation with Claude plus the threads it starts to do the work."
- "The project conversation: one long-running session where Claude acts as the Project coordinator."
- Project memory: "Notes Claude keeps about the project, such as requirements, decisions, and pitfalls, stored as files."
  View or delete them in **Project settings > Memory**. Every cloud thread reads `MEMORY.md` when it starts.
- "A project belongs to one user. You can't share a project with another user."

## How to create one (user)
1. At claude.ai/code or in the Code tab of the desktop app, select **Projects** in the left sidebar (or **More > Projects**).
2. Select **New project**.
3. Fill in **Name**, **What do you want to work on?** (optional), **Context** (optional).
4. **Project coordinator** toggle: "if you see this toggle, leave it on." Off = classic project.
5. Click **Create project**.

## From an existing session (Pro, Max, Ultra only)
Session sidebar menu > **Continue in project** > **Continue as new project**.
Claude reads the session and posts **Setup recommendations**. Not available on Team and Enterprise.

## Overview pane (the "side window")
"The Overview pane beside the conversation tracks the project's threads."
Reopen via the side panel button at the top right. Tabs: **Threads**, **Context**, **Scheduled tasks**.

## Availability
- "Projects are in public beta on Pro, Max, Ultra, Team, and Enterprise plans."
- Pro, Max, Ultra: "rolling out gradually", with a waitlist.
- Team and Enterprise: an Owner turns on **Cloud sessions**, then **Chat and Cowork unified**, then **Project coordinator**.
  A support article says Projects starts turning on by default for Team plans on December 17, 2026 (date to re-check).
- Surfaces: claude.ai/code, desktop app, Claude mobile app. Not available in the terminal CLI, VS Code or JetBrains.
- The docs list the mobile app, but Juliana does not see it on her phone. Possibly still rolling out. Do not claim mobile in the reel.
- Not available to organizations with HIPAA, Zero Data Retention, CMEK or some custom retention settings.
