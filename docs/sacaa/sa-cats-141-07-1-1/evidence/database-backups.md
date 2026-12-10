# Database backup procedure

This describes how the database behind First Class LS is backed up, where the copies are kept, how long they are kept, how we find out if a backup fails, and how we check that a backup can actually be restored.

## In short

- Every night the database is copied, checked, locked with encryption and sent to separate storage away from the server.
- On Sundays that night's copy is also kept as the weekly copy.
- Nightly copies are kept for 7 days and weekly copies for 28 days. Until then the storage refuses to delete or overwrite them, even if the server itself is broken into.
- If a nightly backup fails or does not happen, an alert is raised.
- Once a month we take the latest copy of every database, restore it on a separate machine and check it holds real data.

## 1. The nightly backup

Every night at 02:00 UTC (04:00 in South Africa) the server runs the backup on its own. A random delay of up to 10 minutes is added so that two databases on the same server do not back up at the same moment. If the server was switched off at that time, the backup runs as soon as it is back on.

Each run does five things, in order:

1. **Copy.** It takes a full copy of the database.
2. **Check.** It reads the copy back to confirm it is a complete, readable database copy and not a broken file. If the check fails, the run stops and is reported as failed.
3. **Encrypt.** It locks the copy with encryption. The server holds only the key that locks copies, not the key that opens them. So even someone who took over the server could not read its backups.
4. **Send off the server.** It sends the encrypted copy to a separate storage service. Only the encrypted copy ever leaves the server. The unencrypted copy exists only briefly on the server while it is being checked and is then securely erased.
5. **Tidy up.** It removes old copies kept on the server itself, but only after the upload has succeeded, so a failed upload never throws away the last good local copy.

On Sundays the run also keeps that night's copy as the weekly copy, and sends it to storage alongside the nightly one.

## 2. Where the copies are kept

There are two places:

- **On the server**, for a fast restore of something recent.
- **In Cloudflare R2**, a storage service separate from the server. This is the copy that survives losing the server altogether. The storage is private: it has no public access and no public web address.

Once a month, during the restore test (section 5), the person running the test also downloads that month's encrypted copies to their own machine and keeps them. This gives a known-good copy outside of our backup storage location, in case the backup storage fails for any reason. These copies are still encrypted, so they are unreadable without the private key.

## 3. How long copies are kept, and the lock

| Copy | Kept for | Locked against deletion or overwriting for |
| --- | --- | --- |
| Nightly | 7 days | 7 days |
| Weekly | 28 days | 28 days |
| Monthly check | 5 years | 5 years |

## 4. Alerts when a backup fails

Each database has its own monitor in Sentry, our error and alerting service. Every backup run reports to it three times: when it starts, and then either "succeeded" or "failed".

The monitor raises an alert if:

- a run reports that it failed, or
- no run has reported by 15 minutes after the scheduled time, for example because the server is down or the schedule stopped, or
- a run has started but not finished within 60 minutes.

Alerts go to the team that looks after the servers.

## 5. The monthly restore test

A backup only counts once it has been restored. So once a month an authorised member of First Class staff:

1. takes last night's encrypted copy from storage onto their own machine, not the server, which proves recovery still works if the server is gone;
2. unlocks it with the private key, which is kept in our secure key store and never on any server;
3. restores it into a temporary, empty database;
4. checks the restored database actually contains data, not just that the restore said it worked;
5. deletes the temporary database and the unlocked copy.

The test is a script, so it runs the same way each time. It stops and says which step failed if anything goes wrong: no copy from last night, a copy that will not unlock, a damaged copy, or a restore that came back empty. Any of these is treated as an incident.

The test reports to its own Sentry monitor, which raises an alert if more than five weeks pass without one.

The person running the test records which databases passed and the date. If we ever have to restore for real, we use the most recent copy that passed this test.

Why monthly: nightly copies are kept for 7 days and weekly copies for 28, so every copy we hold is replaced within about a month. Testing monthly means no set of copies expires without having been tested at least once.

Where this is set up, in the First Class infrastructure repository: `docs/running-how-to/disaster-recovery/run-a-restore-drill.md` (the procedure), `roles/backups/files/restore-drill.sh` (the test script), `docs/explanations/the-operator-calendar.md` (why monthly), `docs/running-how-to/README.md` (the schedule of checks).

## 6. Restoring for real

If the live database has to be restored, there is a written step-by-step procedure. In short: stop the website from writing to the database, take the chosen copy from storage, unlock it on a separate machine, check it, restore it, then start the website again. Anything written after that copy was taken is lost, which is at most about a day.
