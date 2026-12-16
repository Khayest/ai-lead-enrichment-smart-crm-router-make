# AI-Powered Lead Enrichment & Smart CRM Router (Make.com)

https://github.com/user-attachments/assets/48f736b6-0b41-43d4-91b7-a27566220ff8

A Make.com scenario that receives a new lead through a webhook, asks Google Gemini to score it **Hot / Warm / Cold** with a one-line reason, routes it by score, and logs it to Google Sheets. The webhook replies to the sender with the score.

> **Portfolio / demo project.** Built on the Make free plan with sample leads. It is not client work and has not processed real customer data.

## Scenario

![Scenario canvas](screenshots/01-scenario-canvas.jpg)

```
Custom Webhook
   -> Filter: valid email only
   -> Google Gemini AI (score + rationale as JSON)
   -> Parse JSON
   -> Router
        |- Hot leads        -> Google Sheets (add row) -> HubSpot (create or update contact)
                                                     -> Webhook response (200 + score)
        |- Fallback (Warm / Cold / anything else)
                            -> Google Sheets (add row) -> Webhook response (200 + score)

Error handler on the Gemini module:
   -> Google Sheets (add row with Score = "Unscored")
```

## What each step does

| Step | Purpose |
|---|---|
| Custom webhook | Receives JSON: `name`, `email`, `company`, `message` |
| Filter "Valid email only" | Stops the run if the email does not contain `@`. No AI call is spent on bad input |
| Gemini "Simple text prompt" (Gemini 2.5 Flash) | Scores the lead and returns only `{"score":"Hot","rationale":"..."}` |
| Parse JSON | Splits the AI reply into `score` and `rationale` using a data structure |
| Router | Route 1 filter: `score = Hot`. Route 2 is the fallback, so every other result still gets logged |
| Google Sheets | Adds a row: Timestamp (Asia/Karachi), Name, Email, Company, Score, Rationale |
| HubSpot CRM (Hot route) | "Create or Update a Contact": email, company and name. Matching on email means a repeat lead updates the contact |
| Webhook response | Returns `{"status":"received","score":"..."}` with HTTP 200 to the sender |
| Error handler (Gemini) | If the AI call fails, the lead is still saved with Score `Unscored` and a manual-review note |

### Scoring rules given to the AI

- **Hot:** clear need, business email, buying intent or budget/timeline
- **Warm:** real interest but vague or early stage
- **Cold:** no clear need, personal email, empty or low-effort message

## Results

Sample leads sent through the webhook:

![Sheet results](screenshots/02-google-sheet-results.jpg)

Hot route, all modules green:

![Hot route run](screenshots/03-successful-run-hot-route.jpg)

HubSpot module output for the Hot lead (a Contact ID is returned):

![HubSpot module output](screenshots/06-hubspot-module-output.jpg)

Cold lead through the fallback route:

![Cold route run](screenshots/04-successful-run-cold-route.jpg)

Forced Gemini failure, handled by the error handler (the lead is saved as `Unscored`):

![Error handler run](screenshots/05-error-handler-run.jpg)

## Tested

| Test | Result |
|---|---|
| Hot sample lead (budget approved, wants a call this week) | Scored Hot, Hot route, row added, HubSpot contact created or updated, response `Hot` |
| Warm sample lead (comparing tools, no firm timeline) | Scored Warm, fallback route, row added, response `Warm` |
| Cold sample lead (just browsing, no budget) | Scored Cold, fallback route, row added, response `Cold` |
| Invalid email (`not-an-email`) | Stopped by the filter, no AI call, no row |
| Gemini failure (a message of about 4 MB, over the model's token limit) | Gemini returned a 400 error, the error handler saved the lead as `Unscored` with "AI scoring failed, needs manual review" |

The HubSpot step was confirmed in Make's module output (a Contact ID is returned). Sending the same email again updates the same contact instead of creating a duplicate.

## Run it yourself

1. In Make, create a scenario with the modules above. Connect your own Google account for Gemini and Sheets.
2. Create a Google Sheet with the headers `Timestamp | Name | Email | Company | Score | Rationale`.
3. Copy your own webhook URL from the Custom webhook module. **Keep it private.**
4. Click **Run once**, then send a sample lead:

```powershell
.\demo\send-test-lead.ps1 -WebhookUrl "https://hook.eu1.make.com/<your-webhook-id>" -Lead hot
```

Sample leads: `hot`, `warm`, `cold`, `bademail`.

## Limitations

- Scenario is saved but **inactive** (run manually with "Run once"). Turning it on uses Make operations on the free plan, which has monthly limits.
- Warm and Cold share one route and one sheet tab. The score column is what separates them.
- No duplicate check: the same email sent twice creates two rows.
- The webhook URL has no authentication. Anyone who has the URL can send data to it, so keep it private.
- HubSpot (free CRM) receives **Hot leads only**. Warm and Cold leads are logged to Google Sheets but are not sent to the CRM.
- The HubSpot step puts the full name into HubSpot's First Name field, because the webhook sends one `name` value. Splitting it into first and last name is a possible improvement.
- The error-handler row has no timestamp, and the Timestamp column currently shows UTC rather than Asia/Karachi time.
- AI scores are suggestions and can be wrong, so a person should review them before acting.

## Tools

Make.com (free plan), Google Gemini AI module, Google Sheets, HubSpot CRM (free), webhooks, JSON, router and filters, error handling.

## Files

```
screenshots/        scenario and results images
demo/send-test-lead.ps1   sends sample leads to the webhook
demo/VIDEO-SCRIPT.md      shot list for the demo recording
```
