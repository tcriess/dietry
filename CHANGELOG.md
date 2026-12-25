# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- 

### Changed
- 

### Fixed
- 

### Deprecated
- 

### Removed
- 

### Security
- 

---

## [1.10.5] — 2026-12-25

### Added
- **iPhone app (experimental)**: the Community Edition now runs on iOS, with
  Google login, reminders and Apple Health import. It has only been tested in
  Apple's Simulator so far. It is not in the App Store: the release includes an
  unsigned app file to install yourself, see the README.

### Changed
- **Faster food search**: searching no longer scans the whole food database.
  Self-hosters need to run the database migrations for this.
- **No Pro offers for now**: upgrade hints stay hidden until Pro can be bought.

### Fixed
- **New food photos show right away** in the food list, without reopening it.
- **No more crash when closing some dialogs**, such as naming a holiday,
  entering a barcode by hand or resetting the password.
- **Readable status bar** on the login screen.

---

## [1.10.4] — 2026-11-07

### Fixed
- **Pro accounts show as Pro everywhere**: the info screen could show
  "Cloud Edition · Free" for paid accounts, and some paid report sections were
  missing for them.
- **No accidental downgrade to Free**: if your plan can't be checked (offline,
  server hiccup), the app keeps your last known plan instead of falling back
  to Free.

---

## [1.10.3] — 2026-11-07

### Fixed
- **Entry forms stay usable with the keyboard open**: adding food or an
  activity, and the goal recommendation, no longer get squashed when the
  keyboard slides in. Save moves to the top bar while you type.
- **Smaller quick-add confirmation**: meal and "how sure?" are now dropdowns
  side by side, so the buttons no longer cover the meal choice.
- **Staying signed in is more reliable**: the login token is refreshed in
  time, and a brief connection problem no longer risks signing you out.

---

## [1.10.2] — 2026-10-31

### Added
- **Past days close themselves**: a day with entries is closed automatically
  once the day after it is over, so yesterday stays open all of today. A day
  you reopen stays open. Turn it off in your profile, or in the ⋮ menu in
  guest mode.

### Changed
- **Reports count today once it is closed**: until then, today is still left
  out of averages and totals, as before.

---

## [1.10.1] — 2026-10-30

### Changed
- **Copy from a closed day**: long-press a food entry on a closed day to copy
  it to another day or meal. The closed day itself stays untouched — moving
  and deleting are still off until you reopen it.

### Fixed
- A food entered by hand could be saved without a name once the form was
  scrolled down to the Save button.
- On the overview, "Consumed" was cut off ("1450 …") when burned calories
  were shown next to it; the figures now stack when they don't fit.

---

## [1.10.0] — 2026-10-14

### Added
- **Close a day**: done eating? Close the day from the overview. A closed day
  is read-only — no adding, editing, moving or deleting, on any tab — until you
  tap "Reopen". Its food-log and water reminders stay quiet. Works in guest
  mode and syncs across your devices.
- **Day tags**: tags that every entry of the day shares (e.g. "vegan") now show
  on the overview.

### Fixed
- Pasta and rice from Open Food Facts were treated like potatoes when converting
  cooked to dry weight, so 125 g cooked pasta became 152 g dry.
- Editing an entry logged by cooked weight let you switch it to raw grams,
  which silently changed its nutrition values; the unit is now locked.
- "Clear my data" in guest mode left per-day exercise credit settings behind.
- The goal screen and the goal card in your profile now use the same macro
  colours as the rest of the app.

### Self-hosting
- Run migration **V12** (new `closed_days` table) before updating the app;
  older app versions keep working with it.

---

## [1.9.0] — 2026-10-07

### Added
- **Goals you can actually reach**: the summary now treats calories as a limit
  and protein and water as targets. The calorie bar turns red once you are over
  budget; protein and water show "goal reached" in green, and going over them is
  fine.
- **Body fat counts**: with a body fat reading from the last 60 days, your
  calories are calculated from your lean mass, and protein is based on lean mass
  instead of total weight.
- **Your own water goal stays**: a water goal you set by hand is no longer
  overwritten when a new weight recalculates your goals. "Use recommendation"
  switches it back to the calculated value.
- **"Calculate nutrition goal"** (formerly "Goal Recommendation") is now in the
  main menu and behind a "Recalculate goal" button on the goal card in your
  profile.

### Changed
- **Realistic protein and water targets**: protein is now 1.2 g/kg to maintain,
  1.5 to lose and 1.6 to gain (was 2 g/kg), based on at most your weight at
  BMI 25. Water is 25 ml/kg from drinks only, 1.5–2.5 l (was 35 ml/kg, which
  counted the water in food too). New targets apply at your next weigh-in or
  recalculation.
- **Tracking methods explained plainly**, with new names: "Daily life included
  + log workouts", "All inclusive" and "Resting rate + log all movement". You
  pick the method first, and the activity level follows it.

### Fixed
- **Sport counted twice**: activity levels were described by how often you
  train, even with the method where workouts are logged separately. With that
  method they now describe your job and daily routine.
- The goal screen always started on the default tracking method and switched
  macro-only mode off, so recalculating there silently changed your method.
- Changing the water goal in the profile switched macro-only and protein-only
  mode off.

### Self-hosting
- Run migration **V11** (`water_goal_custom` on `nutrition_goals`) before
  updating the app; older app versions keep working with it.

---

## [1.8.1] — 2026-10-04

### Changed
- **One set of macro colours everywhere** — calories violet, protein red, fat
  orange, carbs teal. The day list, the overview pie and the reports charts used
  to disagree; carbs changes the most (it was amber in the day list).
- **Consistent colours across the app**, each with a proper dark-mode variant.
- Android build moved to Gradle 9.1, AGP 9 and Kotlin 2.3.20; dependencies
  updated.

### Fixed
- **Dark mode**: text that was hard or impossible to read, notably the activity
  summary and the nutrition preview in the food entry dialogs.
- **Colour blindness**: macro colours are now distinguishable with red-green
  colour blindness; the old orange/amber pair was not.

---

## [1.8.0] — 2026-09-09

### Added
- **Food log**: a **quick estimate** entry for anything that is neither in your
  food database nor behind a barcode — a canteen plate, a colleague's cake. Give
  it a name and either the totals for the whole helping or per-100 values plus a
  weight, and it is logged, nothing else: no food is created, no barcode is
  needed. It also sits under an empty search, so a fruitless lookup can be
  finished on the spot instead of abandoned.
- **Food log**: a corrected entry can now carry the correction back into your
  food database. When the per-100 values in the edit screen no longer match the
  food behind the entry — the usual case after a barcode brought in wrong data —
  a tick box offers to fix the food too, so the next scan of the same product is
  already right. A public food nobody may edit takes the correction as a private
  copy instead, and the entry then points at that copy.
- **Food log**: an entry with no food behind it can be turned into one. The edit
  screen offers to add it to your food database and links the entry to the new
  food, so a quick estimate you keep repeating only has to be typed once. Offered
  only while the entry really has no food reference.
- **Activities**: **exercise credit** — how much of a workout's burn is added to
  the day's calorie budget, instead of every burned calorie counting one for
  one. Set a default in your profile, override it for a single day on the
  activities screen, or for a single workout on the activity itself; the most
  specific setting wins. Left alone it is 100%, exactly as before. The overview
  then shows both figures ("300 of 600 kcal"), and the reports page judges each
  day against the target that really applied to it.

### Changed
- **Editing no longer needs a Save button.** Changing something that already
  exists — an activity, a logged food, your profile, a measurement, a goal, a
  factor — applies the moment you leave the editor, whether you use the Done
  button, the back arrow or a back gesture. Cancel is gone with it. Creating
  something new is unchanged and still has its button, because there is nothing
  to apply until a new entry is complete. An entry that cannot be stored is not
  quietly thrown away: a form keeps you on it with the error showing, and a
  single-value dialog keeps the value you had and says so.
- **A food's picture is stored the moment you choose it**, the way removing one
  has always deleted it straight away, so there is nothing left to wait for when
  you close the editor. If the upload fails the preview goes back to the picture
  that is really stored, instead of showing one that never arrived.

### Fixed
- **Food database**: the screen speaks the app's language again — the image
  picker's messages, the load and favourite errors, and the delete menu entry
  were German whatever language you had chosen. The Linux one now also says
  what to do about it rather than only that something failed.
- **Food database**: adding a food no longer throws away its picture and its
  tags. Both were only ever written when *editing*, so a picture chosen or tags
  ticked while creating a food silently went nowhere. While adding, the remove
  button also does nothing no longer — you can un-pick an image again.
- **Sync**: the app no longer claims to be offline while the server is answering
  it. A rejected write — a workout the database refuses, a row that is already
  gone — was indistinguishable from a dead connection, so a single unstorable
  record put up the red "offline" banner and kept it there: every sync cycle
  retried the same record, was refused again, and went straight back to red.
  Only a request that reaches nobody counts as offline now; a refusal is
  reported as what it is, and is no longer queued for a replay that can only be
  refused again.
- **Activities**: a Health Connect workout the database cannot store — one that
  lasts less than a minute, or runs past a full day — is skipped on import
  instead of being sent, refused, and re-sent on the next sync. Watches
  auto-detect these by the handful.

### Notes for self-hosters
- This release adds migration `V10__exercise_credit_factor.sql`: an
  `exercise_credit_factor` column on `users`, a `credit_factor` column on
  `physical_activities`, a new `exercise_credit_days` table, and a
  `total_credited_calories` column on the `daily_activity_summary` view. Apply
  migrations before deploying the new app — without them activity writes and the
  reports page will fail.
- `./flyway.sh` now runs under **Podman** as well as Docker, whichever actually
  answers. That matters inside a distrobox container, where `docker` is on
  `PATH` but only forwards to a host that may not have it. Force the choice with
  `CONTAINER_ENGINE=podman ./flyway.sh …`.

---

## [1.7.2] — 2026-09-04

### Added
- **Food log**: naming a new portion size can now also correct the food it is
  named on. A tick box — "the nutrition values are for this amount" — puts a
  food whose per-100 g columns really hold a packet's own label back on a
  per-100 g basis, previewing what the numbers become before you save.
- **Food search**: an online hit whose values are arithmetically impossible
  (macros weighing over 100 g, more energy than pure fat) or whose calories do
  not match its macros now says so before it is logged or copied into your own
  database.

### Changed
- **Food log**: the quick-add amount dialog states the per-100 g values it is
  scaling from. A food whose values are wrong is invisible in a scaled total —
  this is where it shows, and the add-entry screen already said it.
- **Barcode scan**: Open Food Facts' serving size is kept instead of discarded.
  A scanned 25 g bar arrives with "1 Portion (25 g)" ready to pick, rather than
  a gram figure to establish and type in by hand.
- **Food log, activities**: long-pressing an entry to copy or move it now starts
  on **today** and leads with **Copy**. The sheet used to open on the entry's own
  day with Move as the highlighted button, so the common case — pulling
  yesterday's dinner into today's log — took two corrections before it could be
  confirmed.
- **Food log, activities**: an entry is only deleted from the list directly while
  it sits on today's log. On any other day the delete button is gone from the row
  and lives in the long-press sheet instead, next to Move and Copy, so a mis-tap
  while looking back over the week can no longer drop history unnoticed. Swiping
  a row still deletes on any day, and still asks first.

### Fixed
- **Barcode scan**: nutrition values transcribed per serving are no longer
  imported as if they were per 100 g. Open Food Facts records which basis a
  contributor used; where it says "per serving" the values are now converted
  with the serving weight, and a record that states no serving weight is
  refused rather than guessed at. Note that a label transcribed wholesale into
  the wrong column stays self-consistent and cannot be detected — hence the
  per-100 g line in the amount dialog and the correction above.
- **Reports**: the calorie trend no longer counts a workout twice. It subtracted
  what you burned from what you ate and then compared that to a flat goal line,
  which reads as a deficit on every day you trained. It now plots what you ate
  against a target that rises with the burn — the same arithmetic the day view
  uses for "remaining" — with a legend and a tooltip that break both lines down.
  The summary card's "days on target" was scoring against the flat goal while the
  average next to it used the net figure; the two now agree with each other and
  with the chart.
- **Water**: two quick taps no longer settle back to one. Each +200 ml tap sent
  the running total as its own request, and nothing kept them in order — when the
  first arrived last, the day was stored as 200 ml while the screen showed 400,
  until a refresh pulled it back down. Water now goes through one write at a
  time, a tap during a write updates what the next one sends, and a refresh
  leaves the figure alone while a write is outstanding. In guest mode the day's
  water is also kept across restarts, which it never was.
- **Food log**: swiping an entry away asks once, not twice. The confirmation came
  up again after the row had already gone, and answering "cancel" to that second
  question left the entry in the log but out of the list until the next reload.

---

## [1.7.1] — 2026-08-30

### Fixed
- **Food log**: the amount dialog is usable again. The unit dropdown sizes
  itself to its widest entry, and "+ New portion size …" — added in 1.7.0 — is
  far wider than any unit, so it took the whole row and squeezed the amount
  field down to a few pixels. In German it could not hold a single digit. The
  two now split the row in fixed shares instead of the dropdown taking what it
  wants, in both the quick-add dialog and the add-entry screen.
- **Food search**: the retry across a suspended database now actually covers
  the case it was written for. Every attempt was capped at the same four
  seconds, which is the one thing that cannot work: waking the compute is not
  the whole cost — once it is up its cache is empty, and the first search reads
  its index from remote storage. A query slower than four seconds was killed at
  the same point on every attempt and restarted from scratch, so the retries
  bought nothing. Attempts are now allowed 4s, 10s and 25s in turn: the first
  stays impatient, because a warm database answers in well under a second, and
  the last is patient enough to let a cold one finish. A real outage still
  fails fast — a refused connection never spends its timeout. Once a retry is
  under way the screen says the database is waking, rather than leaving a
  spinner to explain a wait that can now run to most of a minute.

---

## [1.7.0] — 2026-08-30

### Added
- **Build tooling**: `scripts/build.sh <ce|cloud> <dev|prod> <web|linux|android>`,
  `scripts/release-all.sh` and `scripts/run-android.sh` — one tracked build path
  for every edition, backend and target, replacing the untracked root `build.sh`
  and `build_and_release_all.sh`. Android builds can install and launch on a
  connected device (`--run`); web builds can publish (`--deploy`). They reproduce
  what CI builds, refuse a config whose EDITION/ENVIRONMENT disagrees with the
  arguments, fail rather than silently signing with the debug key, ask before
  deploying to production, and restore `pubspec.lock`, `pubspec_overrides.yaml`
  and `android/key.properties` on exit. The web deploy target moved out of the
  script into a gitignored `config/deploy.env` (see `config/deploy.env.example`),
  so no server details live in this public repository.
- **Food log**: name a new portion size straight from the amount dialog. The unit
  dropdown now ends in "+ New portion size …", which opens a two-field form with
  the weight pre-filled from the amount already entered — so after scanning a
  barcode you can record "1 bar = 30 g" on the spot instead of going to the food
  database screen for it. Available in the quick-add confirm dialog and in the
  full add-entry screen. For a public food owned by someone else, the portion is
  stored on a private copy of the food (micronutrients are not carried over to
  that copy).

### Fixed
- **Food log**: entries within a meal now always read in the order they were
  logged, oldest first. The order used to depend on how the list had come to be
  — a fresh load arrived newest-first from the query, while an optimistic add
  and the delta sync appended — so a new entry sat at the bottom of its meal and
  jumped to the top after the next reload. The list screen groups by meal and
  renders in list order without sorting, so the store now holds one canonical
  order and every write goes through it.
- **Food search**: searching no longer comes back empty on the first try after
  the app has been idle. Neon suspends the compute when nothing is talking to
  it; the existing warm-up starts the resume, but it is a race the user can
  out-type, and the previous retry (2 attempts, 400ms apart) was far shorter
  than a resume takes. Data API calls on this path now retry four times over
  ~10s with a per-attempt timeout (there was no transport timeout at all
  before), and a failure is reported as "the database could not be reached"
  with a retry button instead of being flattened into "no results" — which is
  what made the failure invisible. The warm-up now also runs on app resume,
  the case neither the start-up nor the add-sheet warm-up covered. Recent and
  Favourites were failing silently the same way and get the same retry.
- **Food log**: the quick-add amount dialog no longer crashes for a food that has
  two portions with the same name, or a portion named exactly "g"/"ml" — the unit
  list is deduplicated, and those names are now rejected when a portion is
  created from the amount dialog.

### Removed
- 


---

## [1.6.0] — 2026-08-20

### Added
- **Turn what you already ate into a meal template** (Cloud Edition) — tap the bookmark on a meal's heading to tick that whole meal, adjust the selection, and the template editor opens already filled in with those foods and their weights. Name it, add a picture or tags, and it is ready to log with one tap tomorrow. Building a template used to mean typing every ingredient in again, even for the dinner you had just finished logging. Once it is saved, you are offered the swap: the entries it came from give way to a single portion of the template, leaving the day's nutrition exactly as it was.

### Fixed
- **A meal template is logged into the meal you added it from** — it always landed in lunch unless you noticed the meal dropdown in the dialog and corrected it.
- **A meal template can no longer end up empty** — if its ingredients could not be stored, the template itself was left behind: it appeared in the list and logged as zero calories, with nothing to say why. Saving is now all-or-nothing, and editing one can no longer lose its ingredient list.
- **A ride there and back is no longer merged into one** — when Google Fit records the whole outing as one session alongside the individual legs, the second leg was treated as a duplicate of the first and removed, then re-imported on the next sync, so deleting one copy brought both back. A session that only spans other workouts is now recognised for what it is and left out of the import, and no workout is ever resolved away in favour of one it does not overlap.
- **Equipment is attached to imported workouts more reliably** — if the gear list could not be loaded at the moment a workout arrived (a token being refreshed was enough), the workout stayed without gear for good. A later import now fills it in, the offline copy of the list is no longer overwritten with an empty one, and the gear chip also appears on activities that arrived without a distance — previously there was no way to assign a bike to those at all.
- **Saving a meal template no longer fails with an error** — a template whose ingredients did not all carry the same nutrients (one with a fibre value next to one without) was rejected when saved, with nothing to say why.
- **"Repeat yesterday's dinner" appears straight away** — the suggestions were fetched before the session was ready and then never retried, so on a fresh start they only turned up after visiting the previous day and coming back. They now retry, read from the offline copy when there is no connection, and work in guest mode too.

---

## [1.5.0] — 2026-08-07

### Added
- **Plan a holiday, not one cheat day at a time** — declare a date range and every day in it counts as a cheat day, future dates included. The overview names the holiday it belongs to, so it is obvious why a day is not counting towards your reports. Removing the holiday un-marks its days again, and you can still switch a single day back on by hand without disturbing the rest.
- **Turn a trip already in your calendar into a holiday** (Android/iOS) — pick one of your calendar's all-day entries and its dates and name are filled in for you. It reads whatever calendars your phone already syncs, so Google, Outlook and iCloud all work without connecting an account to Dietry. Nothing is written until you confirm the dates.
- **Export your nutrition history to your calendar** — from Reports, save the shown period as a calendar file with one all-day entry per day: calories at a glance, the full macro breakdown inside. Useful for seeing what you ate next to what you were doing. Re-exporting the same period updates those entries instead of creating a second set.
- **See which food you are actually picking** — the search results and the amount dialog now show brand and source, so two similarly named foods can be told apart before you log one.

### Fixed
- **Newly created gear is picked up straight away** — after adding a bike or a pair of shoes, an activity it was assigned to still showed "which gear?", and the picker offered only the equipment that existed beforehand. Gear you have retired also keeps its name on the workouts it was used for.
- **An imported workout no longer appears twice** — when Google Fit finalises an auto-detected activity it re-exports it with a corrected end time, which was stored as a second copy. Overlapping imports are now merged into one, the later import wins, and anything you added yourself — gear, notes — survives the merge. Copies that already got duplicated are folded back together on the next import.
- **Imported activities keep their proper name** — the same ride could come in as "Radfahren (normal)" one time and "Biking" the next, depending on whether the activity database could be reached. A failed lookup can no longer overwrite a name that was already correct.
- **The activity list is in a consistent order** — the day's workouts appeared in a different order depending on whether the data came from the local cache or the server, and freshly imported ones dropped to the bottom.

---

## [1.4.1] — 2026-07-27

### Fixed
- **Meal templates: searching for ingredients works again** — building a template was impossible because the ingredient search only ever answered "search not available". Both sources are now there: your own food database, and the online search across USDA and Open Food Facts. Ingredients found only online also save correctly, which previously failed outright.

---

## [1.4.0] — 2026-07-26

### Added
- **Log what you actually weigh** — pasta, rice and other foods are labelled raw or dry, but you weigh them cooked. You can now log the cooked weight directly and the app converts it back to the label basis, so a plate of pasta no longer counts as more than double what you ate.
- **Your own cooking factor** — the published raw→cooked ranges are wide because yield depends on how *you* cook. Weigh a batch once ("250 g dry became 560 g") and the app remembers your factor for that food and uses it from then on.
- **The user manual is a tap away** — the overflow menu now links straight to the online manual.

### Changed
- **A nudge toward cooked weight** — when you log a food whose label values are raw or dry, the app now points this out and offers the cooked-weight option, consistently in both the quick-add sheet and the full add screen.

### Fixed
- **Stuck on "offline" while online** — when a login could no longer be renewed, every request failed in a way the app mistook for a lost connection. It then sat behind the red offline bar for good: nothing synced, days could not be changed, pulling to refresh did nothing, and restarting made no difference. The app now tells a dead session apart from a dead connection, rechecks the connection on its own and when you return to the app, and says plainly when a session has expired so you can sign in again. A single unsendable change can no longer block everything queued behind it.
- **The status bar covered the date** — it now sits above the day view instead of on top of it, so stepping between days always works.
- **English mode really is English** — the food-logging and add-activity screens, the meal-template and micronutrient screens, and stray "Gesamt" / "Gemessen am" labels no longer fall back to German.
- **Reports came up empty for some sessions** — reports and the food search now use the same authenticated connection as the rest of the app, so a refreshed login no longer leaves them looking at stale credentials and returning nothing.
- **"How sure are you?" chips were unreachable** — with the keyboard open, the estimate chips could not be tapped.
- **Gear chips missing right after opening the app** — they now appear once your gear has loaded, instead of staying blank until the next visit.
- **Entries missing on a cached day** — days that already had a saved goal skipped fetching newer entries from the server; they now reconcile too.
- **Reports: inverted gear distance** — a gear's usage read as "1000 von 10 km" instead of the other way round.

### Notes for self-hosters
- This release adds migration `V8__user_food_prefs_cooked_factor.sql` (a per-user `cooked_factor` on `user_food_prefs`). Apply migrations before deploying the new app.

---

## [1.3.2] — 2026-07-18

### Changed
- **Faster startup** — the app now opens straight to your data from its on-device copy instead of waiting for the server to answer, so it's ready in a moment rather than after a long spinner. It also stays usable when you open it offline instead of dropping you back to the login screen.
- **Clearer food entries** — each logged food now shows its name in full across the top of its card, with a prominent calories bar and slimmer protein/fat/carbs bars underneath, each showing how much of that day's goal the entry uses.
- **Browse earlier days** — stepping back through days is now bounded by when you actually started tracking (your first goal, food entry or activity) rather than requiring a nutrition goal on each day, so you can review days that only have entries or activities.

### Fixed
- **Food search sometimes found nothing on the first try** — a search made right after opening the app, or while a sleeping server was waking up, could come back empty until you searched again; it now retries automatically and pre-warms the connection when the quick-add sheet opens.
- **Reports: gear past its wear budget** — a piece of gear that has passed its replacement budget now reads "budget used up" instead of a misleading remaining value.
- **Microphone is no longer a required feature** — the app only uses the microphone for optional voice meal entry, so it no longer declares it as required and installs on devices without one.

---

## [1.3.1] — 2026-07-14

### Fixed
- **Cloud Edition web app** — the on-device AI meal parser is a native runtime, and it was being compiled into the web build, which cannot load it. The web build failed, so 1.3.0 never reached the Cloud web app. On the web the AI parser is simply not offered now, and "describe your meal" uses the built-in parser instead.

The Community Edition is unaffected in every respect — it never bundled that runtime. The version bump only keeps both editions in lockstep.

---

## [1.3.0] — 2026-07-14

### Added
- **Gear tracking** — keep track of the shoes, bikes and other equipment you train with. Attach gear to an activity by hand or let it attach itself: give a pair of shoes a default activity type and every imported run picks them up automatically. Set a replacement budget ("replace at 700 km") and Dietry counts down to it, including any distance the item had before you started tracking.
- **Gear on the Reports page** — a new card showing what you actually trained on in the selected period, and how far each item is through its wear budget. Retired gear stays out of the way unless you used it.
- **Describe your meal** — log a meal by describing it in plain language ("a bowl of porridge with a banana and a coffee") instead of searching for each item in turn. Type it or dictate it; Dietry breaks the description into separate entries with portions, and you review them before anything is saved.
- **On-device AI meal parsing** (Pro, mobile) — an optional language model, downloaded once (~230 MB), takes over the descriptions the built-in parser cannot make sense of, and can add an unrecognised food to the database for you. It runs entirely on your phone: no part of what you eat is sent anywhere.
- **Nutrition uncertainty** — a logged entry now records how precisely it is known (a weighed portion is not a guessed one), and the Overview draws the resulting ± range as an error bar over the calorie and macro figures. An estimate now looks like an estimate instead of a hard number.

### Changed
- **Food search survives typos and accents** — "brokoli" finds broccoli, "jalapeno" finds jalapeño.
- **Search results are ranked by specificity** — searching for a plain ingredient no longer buries it under elaborate dishes that merely contain it ("brokoli" used to return a BBQ salmon meal).
- **Under the hood** — the database schema is now managed with Flyway instead of hand-numbered scripts, so a self-hosted instance can be brought up to date with one command and its state verified against the repo.

### Fixed
- **Guest mode was broken in production** — the anonymous role was missing its grants, so trying the app without an account failed instead of just working.
- **German portion words leaked into the food search** — describing "eine Scheibe Brot" searched for "Scheibe Brot" rather than for bread.

### Security
- **Four database views bypassed row-level security** — created without `security_invoker`, they ran as their owner rather than as the querying user, which allowed a logged-in user to read rows belonging to other users through those views. The views now run as the caller, and RLS applies to them as it always did to the underlying tables. Self-hosters should apply the pending migrations (`./flyway.sh migrate`) — this one is not optional.
- **Flyway's own history tables were writable by any logged-in user** — a user could have rewritten or deleted the migration history. They are now owned by the migration role and readable only where necessary.

---

## [1.2.0] — 2026-07-05

### Fixed
- **Guest mode is usable on phones again** — sign in to sync directly from the guest-mode banner (just tap it), the top-bar action icons no longer disappear on narrow screens (secondary actions moved into a "⋮" overflow menu), and the info/guest banners no longer cut off longer text.
- **"Cheat Day" chip no longer overflows** — the streak + Cheat Day row now wraps instead of running off the right edge on smaller screens.

### Changed
- **Version number** on the Info screen now shows just the release version (e.g. `1.2.0`), without the internal build suffix.
- **Under the hood** — dependency and toolchain modernization: upgraded the sharing, notifications, timezone, on-device storage, secure-storage and device-info libraries; moved to Flutter 3.44.4; and raised the Android build to Java 17. No intended change to how the app behaves.

---

## [1.1.7] — 2026-07-02

### Added
- **Create food from an unknown barcode** — when a barcode scan matches neither your food database nor Open Food Facts, you can now create a new food carrying that barcode instead of hitting a dead end. Enter the nutrition manually or, on Pro/mobile, scan it straight off the nutrition label; the food is saved with its barcode and logged in one flow.
- **Repeat a meal even when the section already has entries** — the "Repeat yesterday's …" chips in the Entries overview now also appear under meal sections that already contain items, not just empty ones.

### Changed
- **"Kalorienbilanz" is now a true energy balance** — the report's calorie-balance chart compares intake against your maintenance (BMR/TDEE derived from your body data and tracking method) instead of just intake minus exercise. A green bar now means a real deficit (below maintenance), orange a surplus.

### Fixed
- **Health Connect no longer double-counts a workout** — the same training exported by two apps (e.g. your watch plus Google Fit re-exporting it) is de-duplicated by overlapping time and activity type, so it shows only once.
- **Food entries load right after logging in from guest mode** — previously they stayed empty (and newly added entries were written to the discarded guest database) until the app was restarted.

---

## [1.1.6] — 2026-06-21

### Added
- **Protein-only mode** — a focused variant of macro-only tracking where only protein has a target; calories and the other macros stay hidden.

### Changed
- **"Repeat meal" item picker** — repeating a meal that has more than one entry now opens a checklist so you can choose exactly which items to copy; single-item meals still repeat in one tap. Available both on the Entries-list "Repeat …" chips and in the quick-add Recent tab.

### Fixed
- **Reminders on cheat days** — food and water nudges are now suppressed on cheat days, evaluated per calendar day.
- **Quick-add no longer shifts the list** — logging a food from the quick-add toast no longer makes the list jump, and "Repeat yesterday's meal" is now reachable on a fully empty day.

---

## [1.1.5] — 2026-06-02

### Added
- **Onboarding tutorial** — new users (guest or logged-in) get a one-time spotlight tour right after creating their first nutrition goal, highlighting the main areas of the app. It can be replayed any time from the profile screen.

### Fixed
- **"Repeat meal"** now logs the copied entries under the meal you tapped. Repeating yesterday's dinner into an empty lunch slot (or today's lunch into dinner) previously kept the original meal type; the copies now adopt the target meal.

---

## [1.1.4] — 2026-05-30

### Added
- **Tag management screen** — review the tags you've created and delete them; deleting a tag removes it from every food it was applied to.
- **Meal-log reminder (opt-in)** — an optional daily nudge at 15:00 when you haven't logged any food yet that day. Enable it in the profile screen, next to the water reminder.

### Changed
- **Quick-add sheet** — now defaults to a food's primary (named) portion instead of a raw gram serving size, and hides calories when macro-only mode is on.
- **Reminder notifications are localized** (German, English, Spanish) instead of always German.

### Fixed
- **Reminders fire at the correct local time** — the scheduler used UTC, so water reminders could arrive in the middle of the night; it now uses the device's timezone.
- **Guest → account migration no longer loses data** — water-intake history and cheat days were silently dropped when converting a guest account to a real one; they now migrate correctly.

---

## [1.1.3] — 2026-05-25

### Added
- **Add-food FAB on the Overview tab** — log a meal without first switching to the Entries tab.
- **One-tap "Repeat yesterday's meal"** — compact bar at the top of the Recent tab in the quick-add sheet, plus a chip on empty meal groups in the Entries list. Falls back to a leftover-pattern hint (lunch ← yesterday's dinner, dinner ← today's lunch) when the same meal-type has nothing from yesterday.
- **Favorite toggle in the quick-add sheet** — star icon on search-results and favorites rows to add/remove favorites without leaving the sheet.
- **Per-food portion memory** — the quick-add sheet now pre-fills your last amount and unit for each food instead of the generic serving size. New `user_food_prefs` table (per-user, per-food) so it also works for public/shared foods.
- **Meal templates (Cloud) remember the last portion count** — the Portions input in the log dialog defaults to your typical multiplier (e.g. always 1.5 ×) instead of always 1.

### Changed
- Pinned repeat-meal bar in the quick sheet uses theme-aware Material 3 colors and a compact single-line layout so the Recent list keeps most of the vertical space.

---

## [1.0.0] — 2026-04-04

### First Public Release ✨

Dietry v1.0.0 marks the first stable public release of the open-source Community Edition.

#### Added

**Core Features**
- 🍽️ **Food Diary** — Log meals with portion tracking
- 📊 **Nutrition Breakdown** — Daily/weekly macros (protein, carbs, fat), calories, fiber, and micronutrients
- 🎯 **Personalized Goals** — Based on BMR/TDEE calculations (Mifflin-St Jeor formula), activity level, and body goals
- 🏃 **Activity Tracking** — Log workouts and exercises
- 📈 **Health Integrations** — Import steps and activities from Health Connect (Android) and Apple Health (iOS)
- 💪 **Body Measurements** — Track weight, BMI, body composition with charts
- 💧 **Water Tracking** — Simple daily hydration logging
- 🔒 **Privacy-First** — Row Level Security on every table; users can only see their own data
- 🔍 **Open Food Facts Integration** — Search millions of food products with nutrition data (no API key required)
- 📱 **Offline Capable** — Queue writes when offline, sync automatically on reconnect
- 🌍 **Multi-Platform** — Native web (PWA), Android, iOS, and Linux desktop from single codebase
- 🌐 **Multi-Language** — English, German, Spanish localization

**Architecture**
- PostgreSQL database backend (Neon) with PostgREST API
- Google OAuth2 authentication with JWT tokens
- Flutter 3.x framework with Material Design
- Conditional imports for platform-specific code (web, Android, iOS, Linux)
- Cloud Edition support via `pubspec_overrides.yaml` for managed hosting features

#### Community Edition Features

This repository is the **Community Edition** — fully open source and self-hosted.

- ✅ Complete nutrition tracking functionality
- ✅ All food database features
- ✅ Activity logging and health integrations
- ✅ Full source code and database schema
- ✅ Row-level security for privacy
- ✅ Deployable on any PostgreSQL-compatible database

**Not included in Community Edition:**
- ❌ Managed hosting (self-host required)
- ❌ Meal templates and recipe system
- ❌ Advanced micronutrient tracking
- ❌ Multiple user profiles
- ❌ Advanced analytics and reporting

These features are available in the **Cloud Edition** (separate private package).

#### Known Limitations

- iOS app submission to App Store pending (testable via TestFlight or dev build)
- Android app submission to Google Play pending (testable via direct APK or Play Store internal testing)
- Meal templates and micronutrient tracking available in Cloud Edition only
- Health data import requires Health Connect (API 29+) on Android or HealthKit on iOS

#### Tech Stack

| Component | Technology |
|---|---|
| **Frontend** | Flutter 3.x, Dart ≥ 3.0.2 |
| **Database** | PostgreSQL via Neon |
| **API** | PostgREST |
| **Auth** | Google OAuth2 + JWT (Neon Auth) |
| **HTTP Client** | Dio with JWT interceptor, auto-retry |
| **Charts** | fl_chart |
| **Health Data** | `health` package (Health Connect / HealthKit) |
| **Food Data** | Open Food Facts REST API |
| **Storage** | FlutterSecureStorage (native) / localStorage (web) |

#### Breaking Changes

N/A — first release

#### Migration Guide

N/A — first release

#### Contributors

- Thorsten Rieß ([@tcriess](https://github.com/tcriess))

---

## Versioning

This project follows [Semantic Versioning](https://semver.org/):

- **MAJOR** — breaking API/schema changes
- **MINOR** — new features, backward compatible
- **PATCH** — bug fixes, backward compatible

---

## License

Licensed under the [MIT License](LICENSE) — see LICENSE file for details.
