# Service updates, step by step

- [1. Get ready](#1-get-ready)
- [2. Check the add-ons](#2-check-the-add-ons)
- [3. Sandbox first](#3-sandbox-first)
- [4. UAT with the business](#4-uat-with-the-business)
- [5. Production](#5-production)
- [6. Watch and learn](#6-watch-and-learn)

## 1. Get ready

30 days before production.

| What I read | Why |
| --- | --- |
| **Release schedule** | Microsoft's published dates for each version. |
| **What's new or changed** | New features, and what they affect. |
| **Removed or deprecated features** | What is going away, and when. |
| **Issue search** | Problems other customers have already reported. |

I look for three things:

- Features that turn on by default and will surprise users
- Changes that touch our customizations or integrations
- Anything affecting finance, invoicing, or the warehouse

I would rather be a careful follower than first in line. I also check what the community and our partner are seeing before I commit to a date.

## 2. Check the add-ons

Add-ons are usually where an update bites. I manage seven of them, covering AP automation, tax, document output, treasury and EDI. What I ask every vendor:

1. Does our current version support the new Microsoft version?
2. If not, which version do we need, and when is it ready?
3. Are there known issues or setup steps after the update?
4. Who do I call if something breaks on update day?

I get the answer in writing. Then I test it anyway, from start to finish, because a vendor saying "compatible" is a good sign, not proof.

## 3. Sandbox first

Three weeks before production. Nothing goes straight to production. I prove the platform is healthy before any business user spends time on it.

- The update finished and the version number is right
- Users can sign in, and security roles still work
- Batch jobs start, run, and finish on time
- Integrations and data entities move data both ways
- Dual-write maps are running
- Documents print and reports open with real data
- Each add-on works from start to finish
- Key pages load about as fast as before

I record every error and its fix the day it happens. That running list is the first thing I check when the next update misbehaves.

## 4. UAT with the business

Two weeks before production. I can confirm the system runs. Only the business can confirm the work gets done. Key users run 150+ test scenarios, in an environment with recent production data.

| Area | What we always cover |
| --- | --- |
| **Order to cash** | Sales orders, shipping, invoicing, and tax. |
| **Procure to pay** | Purchase orders, receipts, and invoice approvals. |
| **Warehouse and EDI** | Picking, labels, and trading partner documents. |
| **Finance** | Posting, reconciliation, and key reports. |

No sign-off, no production. Someone from each business area signs off before the window is confirmed. When an update teaches us something, that scenario joins the checklist for good.

## 5. Production

**The week before**

- Tell users the date, the downtime, and what will look different
- Stay clear of month end and other busy periods
- Stage the tested package and the last known-good package
- Confirm who is on call, including the add-on vendors

**Update day**

My window is Tuesday night into Wednesday, 2:00 to 6:00 a.m.

| Time | What happens |
| --- | --- |
| **2:00 a.m.** | Confirm users are out and critical batch jobs have finished. |
| **2:30 a.m.** | Start the update and follow its progress from start to finish. |
| **5:30 a.m.** | The update usually finishes. Run the same technical checklist I used in the sandbox. A key user tests one real transaction in each area. |
| **6:00 a.m.** | If everything looks good, tell everyone the system is open, and where to report issues. |

Every company's schedule is different. This is the one that suits mine.

## 6. Watch and learn

The first week tells you the truth.

- **Batch jobs.** Failures, and jobs running longer than usual.
- **Integrations.** Error logs, stuck EDI files, and dual-write.
- **Performance.** Slow pages, long queries, and blocking.
- **Support tickets.** Several people with the same question is a signal.

## Five habits that keep updates quiet

1. Start 30 days early, every time.
2. Treat add-ons as part of the release.
3. Test real work with real users.
4. Ship only what you tested.
5. Document the fix the day you find it.

## Microsoft's rules

| Rule | What it means for planning |
| --- | --- |
| **4 a year** | Service updates arrive in February, April, July, and October. |
| **2 minimum** | You have to take at least two every year. |
| **1 pause** | You can pause one at a time, not several in a row. |
| **2 windows** | Each update has two automatic windows, about four weeks apart. |
| **7 days** | The chosen sandbox updates seven days before production. |

From [Microsoft's update schedule](https://learn.microsoft.com/en-us/dynamics365/fin-ops-core/fin-ops/get-started/public-preview-releases), checked December 2026. Confirm before you plan.

Back to [service updates](README.md).
