# When it goes wrong

Three problems to be ready for. The version numbers only set the scene. They are not a list of known Microsoft defects.

## Invoices get stuck

Say you use an add-on for vendor invoices and update to 10.0.41. Three days later, invoices stop processing and 500 of them are waiting.

[Find the failed jobs](scripts/3_failed_isv_jobs.sql), then:

- **Right away.** Check the job's history, then restart or reschedule it.
- **Short term.** Split large jobs into smaller ones. Big attachments are a common cause.
- **Long term.** Work with the vendor on a lasting fix.
- **Next time.** Set an alert for jobs that run longer than normal.

## The update fails

Say you are updating to 10.0.43 and it stops halfway. The message says it found a duplicate key. The new version needs each record to be unique, and your table already holds two of the same.

[Find the duplicates](scripts/5_duplicate_keys.sql), then:

1. Don't panic. A failed deployment returns to its original state.
2. Agree with the data owner on which record to keep.
3. Clean the data in a sandbox, then run the update again there.
4. Repeat the same fix in production through a supported process.

**Next time.** Check your add-on and custom tables before every update.

## Pages get slower

Say you update to 10.0.42 and pages that took 2 seconds now take almost 3. The update worked, but users are waiting.

[Find the slowest queries](scripts/4_slowest_queries.sql), then:

- Compare the results with the baseline you took before the update
- Refresh the database statistics
- Look for missing indexes on add-on and custom tables
- Send slow add-on queries to the vendor for a permanent fix

## What these three teach

- Test how fast it is, and test the add-ons. "Does it open?" isn't enough.
- Share progress and expected finish times with managers.
- Write runbooks, so the fix never depends on one person.

Back to [service updates](README.md).
