# LinkedIn post draft

Attach: the demo video (see demo/VIDEO-SCRIPT.md) or screenshots 01, 03 and 02, in that order.

---

I built a small lead-routing automation in Make.com as a portfolio project.

A new lead arrives through a webhook. Google Gemini reads it and scores it Hot, Warm or Cold with a one-line reason. A router sends Hot leads down their own route, where a contact is also created in HubSpot. Everything else goes down a fallback route. Each lead is logged to Google Sheets, and the sender gets a reply with the score.

A few details I wanted to get right:
- Invalid emails are filtered out before any AI call is made
- If the AI step fails, the lead is still saved as "Unscored" for manual review, so nothing is lost
- The fallback route catches any unexpected score instead of dropping the lead

What I tested: Hot, Warm and Cold leads, an invalid email, and a forced AI failure (I sent a message too large for Gemini, and the error handler saved the lead as Unscored).

This is a demo built with sample leads on Make's free plan, not client work. Only Hot leads go to HubSpot, and the webhook has no authentication, so it is not production-ready as it stands.

GitHub link: [add your repo link]

#MakeCom #Automation #AIAutomation #LeadManagement #NoCode #Gemini

---

## Notes before posting
- Check the video and screenshots do not show your webhook URL or connection details.
- Replace the GitHub placeholder with the real link.
- Edit the wording to sound like you. This is a draft.
