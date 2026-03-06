---
description: Search Jira tickets by project and query, save results to a markdown file. Use when the user wants to find, filter, or export Jira tickets.
argument-hint: <search query>
allowed-tools: [mcp__plugin_atlassian_atlassian__getAccessibleAtlassianResources, mcp__plugin_atlassian_atlassian__searchJiraIssuesUsingJql, AskUserQuestion, Read, Edit, Write, Bash]
---

Search Jira tickets matching: $ARGUMENTS

## Step 0 — Resolve project key

Check `CLAUDE.md` for a cached project key. Look for a line in the form:

```
jira-project: MYPROJECT
```

- **If found**: use that key as `{PROJECT}`. Skip the project question in Step 1.
- **If not found**: include the project question in Step 1, then after getting the answer ask the user: "Save `{KEY}` as the default Jira project for this repo?" If yes, append the following to `CLAUDE.md`:

```
## Jira

jira-project: {KEY}
```

## Step 1 — Ask user for filters

Use `AskUserQuestion`. If the project key was not cached, include all three questions simultaneously. If the project key was already resolved, include only the two filter questions.

**Question 1** *(only if project key not cached)* — "Which Jira project?" (free text)
- Prompt the user for the project key (e.g. `MYPROJECT`, `C3`, `PLAT`).
- If `$ARGUMENTS` contains something that looks like a project key (all-caps word), pre-fill it as the suggested default.

**Question 2** — "Which ticket statuses should be included?" (multiSelect: true)
Options:
- label: "To Do", description: "Not started"
- label: "In Progress", description: "Actively being worked on"
- label: "In Review", description: "Under review"
- label: "Blocked", description: "Blocked by something"
- label: "Done", description: "Completed"
- label: "Cancelled", description: "Won't be done"

Wait — you may only offer 4 options via AskUserQuestion. Present the most common ones:
- "To Do"
- "In Progress"
- "Blocked"
- "Done"

If the user needs other statuses (In Review, Cancelled, Backlog, etc.), they can type them in the "Other" field.

**Question 3** — "Filter by description?" (single-select)
- label: "All tickets", description: "Include tickets regardless of description"
- label: "Has description", description: "Only tickets with a description filled in"
- label: "No description", description: "Only tickets missing a description"

## Step 2 — Get Atlassian cloud ID

Call `getAccessibleAtlassianResources` and capture the `cloudId` from the first result.

## Step 3 — Build JQL query

Combine filters into a JQL query:

```
project = {PROJECT} AND text ~ "$ARGUMENTS" [AND status IN (...)] [AND description IS [NOT] EMPTY] ORDER BY created DESC
```

Rules:
- Always include `project = {PROJECT}` using the key the user provided
- If user selected specific statuses: add `AND status IN ("To Do", "In Progress", ...)` — quote each status name
- If user selected "All tickets" for description: omit description clause entirely
- If user selected "Has description": add `AND description IS NOT EMPTY`
- If user selected "No description": add `AND description IS EMPTY`
- Use `maxResults: 50`

## Step 4 — Fetch tickets

Call `searchJiraIssuesUsingJql` with the built JQL. Include `"sprint"` in the `fields` array. Extract these fields for each issue:
- `key` → Ticket ID (e.g. C3-123)
- `fields.summary` → Title
- `fields.issuetype.name` → Ticket type
- `fields.status.name` → Status
- `fields.sprint` → Sprint (may be an object with a `name` field, or an array — use the last/active entry's `name`; if null or missing, display "Backlog")
- `fields.description` → Description (may be plain text or Atlassian Document Format JSON)

If description is in ADF (JSON with `content` array), extract readable text by walking `content[].content[].text` nodes and joining with newlines. Do not dump raw JSON.

If result count equals `maxResults`, paginate using `nextPageToken` until all results are fetched.

## Step 5 — Generate filename

Use `Bash` to get the current timestamp: `date +%Y-%m-%d_%H-%M-%S`

```
datetime:       current date and time as YYYY-MM-DD_HH-MM-SS
PROJECT_SLUG:   project key lowercased (e.g. "c3", "myproject")
SEARCH_SUMMARY: take the search query "$ARGUMENTS", lowercase it, replace spaces with hyphens, strip punctuation, keep max 6 words
filename:       jira-search-{PROJECT_SLUG}-{datetime}-{SEARCH_SUMMARY}.md
```

Example: project "C3", query "Bug tickets that are not yet started" at 14:30:05 → `jira-search-c3-2026-03-02_14-30-05-bug-tickets-not-yet-started.md`

## Step 6 — Write the markdown file

Save to the project root directory with this format:

```markdown
# Jira Search: {original search query}

**Date:** {YYYY-MM-DD}
**Project:** {PROJECT}
**Statuses:** {selected statuses, or "All"}
**Description filter:** {All tickets | Has description | No description}
**Total results:** {count}

---

## Results

### {TICKET-ID} — {Title}

| | |
|---|---|
| **Type** | {ticket type} |
| **Status** | {status} |
| **Sprint** | {sprint name, or "Backlog" if none} |

**Description:**
{description text, or *No description provided* if empty}

---
```

Repeat the `### TICKET-ID` block for each ticket, separated by `---`.

After writing, tell the user the filename and total result count.
