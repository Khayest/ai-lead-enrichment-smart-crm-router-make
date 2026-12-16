# Sends a sample lead to the Make webhook.
# Usage:
#   .\send-test-lead.ps1 -WebhookUrl "https://hook.eu1.make.com/<your-webhook-id>" -Lead hot
#   .\send-test-lead.ps1 -WebhookUrl "..." -Lead warm
#   .\send-test-lead.ps1 -WebhookUrl "..." -Lead cold
#   .\send-test-lead.ps1 -WebhookUrl "..." -Lead bademail
# Keep your real webhook URL private. Do not commit it to GitHub.

param(
    [Parameter(Mandatory = $true)][string]$WebhookUrl,
    [ValidateSet("hot", "warm", "cold", "bademail")][string]$Lead = "hot"
)

$samples = @{
    hot      = @{ name = "Daniel Reyes"; email = "daniel.reyes@northwindlogistics.com"; company = "Northwind Logistics"; message = "We need a lead routing system live by end of month. Budget is approved, can we book a call this week?" }
    warm     = @{ name = "Priya Sharma"; email = "priya@greenleafdesigns.com"; company = "Greenleaf Designs"; message = "We are comparing a few tools for lead follow-up, maybe next quarter." }
    cold     = @{ name = "Test User"; email = "test.user@gmail.com"; company = ""; message = "hi" }
    bademail = @{ name = "Test User"; email = "not-an-email"; company = ""; message = "hi" }
}

$body = $samples[$Lead] | ConvertTo-Json
Write-Host "Sending '$Lead' sample lead..."
Invoke-RestMethod -Uri $WebhookUrl -Method Post -ContentType "application/json" -Body $body
