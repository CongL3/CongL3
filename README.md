# Cong Le

I’m a Technical Lead at Capital One UK, based in Nottingham. I’ve spent more than a decade working on iOS, from Objective-C and UIKit to Swift and SwiftUI. I’m particularly interested in how teams divide a large app into modules and keep changes easy to test.

## How I work on independent projects

I use Kotlin Multiplatform for shared rules and data, with SwiftUI on iOS and Jetpack Compose on Android. A useful test of that boundary is whether I can run a game season without opening either app.

I use Claude Code and OpenAI Codex to implement small, reviewable changes. I give agents a map of the repository, a command to run and a clear pass condition. For a change to a simulation, I run the same seeds against both versions, compare outcomes and play through the result on a phone.

I wrote about a debugging habit I use with agents in [Find a Passing Example Before Investigating the Failure](https://pocketgrove.com/blog/debug-agent-failures-with-passing-examples/).

## A small Swift evaluation

[Replay a search race in Swift](https://github.com/CongL3/CongL3/blob/main/SearchReplay.swift) tests a change an agent might propose. If someone searches for “tea”, then “toast”, then “tea” again, can an old response overwrite the latest results?

The example tries every completion order and success or failure combination for three outstanding requests. Matching the query fails 42 of 48 cases. Matching the request ID passes all 48. Run `swift SearchReplay.swift` to reproduce the comparison without a network connection or simulator.

## Selected work

- [Anniversary Tracker](https://pocketgrove.com/apps/anniversary-tracker/) keeps dates, reminders and countdowns together on iPhone and Android.
- [Football Career Quest](https://pocketgrove.com/apps/football-career-quest/) lets you develop a player, move between clubs and play through a career.
- [Pocket Grove](https://pocketgrove.com/?utm_source=github&utm_medium=referral&utm_campaign=profile_portfolio) brings together my independent apps and games.

[Engineering experience and portfolio](https://www.cong-le.com/) · [LinkedIn](https://www.linkedin.com/in/cong-le-ios/)
