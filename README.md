# D365 service updates: how I run them

How do you take a Microsoft update without your users noticing?

This is my own routine for Dynamics 365 Finance & Operations, the one I've used from version 10.0.26 through 10.0.48. I first shared it on LinkedIn in December 2026.

## What it delivered

<picture>
  <source media="(max-width: 560px), (min-width: 768px) and (max-width: 900px)" srcset="images/results-phone.png">
  <img src="images/results.png" alt="23 or more updates, 99.8% provisioning success, no critical incidents, downtime from 8 hours to 3.5, and 60% fewer support tickets after an update.">
</picture>

More than 1,000 people work in the system. No surprises is the whole goal.

## The short version

| When | What I do |
| --- | --- |
| **30 days before**<br>Get ready | Read the release notes and the known issues. |
| **30 days before**<br>Check the add-ons | Confirm every one supports the new version. |
| **3 weeks before**<br>Sandbox first | Apply the update and run the technical checks. |
| **2 weeks before**<br>UAT with the business | Key users test their real daily work. |
| **Update day**<br>Production | The same tested package, in a planned window. |
| **The week after**<br>Watch and learn | Monitor closely, then improve the checklist. |

## Go, no-go, or pause

| Decision | When I make it |
| --- | --- |
| **Go** | The checklist passes, every add-on is confirmed, and each business area has signed off. |
| **No-go** | A critical process fails. We fix it, test again, and move the date. |
| **Pause** | The fix won't be ready in time. Only one update can be paused at a time. |
| **Escalate** | The problem is in Microsoft's code. I open a support case with the steps to repeat it. |

With only three days to test, the only choice left is to hope. Starting a month ahead leaves time to make a real decision.

**You can't undo a service update.** If it fails halfway, Microsoft puts the environment back the way it was. Once it succeeds, there is no way back. So the testing has to happen first.

## The one rule I never bend

Production gets the exact package we tested. Never a fresh build, even if the only change looks harmless.

## If you want the detail

| Page | The question it answers |
|---|---|
| [Step by step](step-by-step.md) | What do I check at each step, and what happens on update day? |
| [When it goes wrong](when-it-goes-wrong.md) | Invoices get stuck, the update fails, or pages get slow. Now what? |
| [Scripts](scripts) | What do I run before and after? |
| [The whole guide, 20 pages](how-i-manage-service-updates.pdf) (PDF) | What does it look like, ready to print? |

My [ERP operating plan](https://github.com/princeanirah/erp-operating-plan) shows how updates fit around the finance calendar for a whole year.

This is my own experience, not a sample company. No employer is named, and it isn't affiliated with or endorsed by Microsoft.

## Who did what

I decide what gets built, I test it, and I stand behind it. AI tools like Claude help me draft scripts and documents. The decisions and the troubleshooting are mine.

Prince Anirah
