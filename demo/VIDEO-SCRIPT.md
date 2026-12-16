# Demo video script (60-90 seconds, no voice needed)

**Tool to record:** Windows Game Bar (press `Win + G`, then the Record button) or OBS Studio. Both are free. Game Bar records one app window at a time, so keep it on the browser.

**Before you record**
1. Open the Make scenario (editor view) in one browser tab and the Google Sheet in a second tab.
2. Delete the old sample rows in the sheet, keeping only the header row.
3. Hide the webhook URL. Do not show the webhook module's settings or the PowerShell command with the real URL. Use `-WebhookUrl` from an environment variable, or crop it out.
4. Close other tabs, email and notifications.

**Shots**

| Time | On screen | What to do | Caption (add in your video editor, or LinkedIn captions) |
|---|---|---|---|
| 0:00-0:08 | Scenario canvas | Slow pan across the scenario | "Webhook, AI scoring, router, Google Sheets" |
| 0:08-0:20 | Canvas, click Run once | Click **Run once** | "Scenario waits for a lead" |
| 0:20-0:30 | PowerShell | Run `.\send-test-lead.ps1 -WebhookUrl $env:LEAD_HOOK -Lead hot` | "Sample lead arrives (demo data)" |
| 0:30-0:45 | Canvas | Green ticks travel along the **Hot** route | "Gemini scores it Hot, router sends it down the Hot route" |
| 0:45-0:55 | Google Sheet | Row appears: score, rationale | "Row added with score and rationale" |
| 0:55-1:10 | Repeat | Click Run once, send `-Lead warm` | "Warm lead takes the fallback route" |
| 1:10-1:20 | Repeat | Click Run once, send `-Lead bademail` | "Invalid email is stopped by the filter. No AI call, no row." |

**Setting the environment variable (current PowerShell window only)**
```powershell
$env:LEAD_HOOK = "https://hook.eu1.make.com/<your-webhook-id>"
```

**Notes**
- Make's "Run once" waits for one incoming lead, so click it before each send.
- Keep it honest: say "demo with sample leads" in the post caption.
- Export as MP4. LinkedIn accepts up to 10 minutes, but 60-90 seconds performs better.
