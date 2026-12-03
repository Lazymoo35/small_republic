MAIN STATS
Treasury (TRE)
Approval (APP)
Stability (STA)

TENSIONS
TRE-APP -> Raising taxes pulls down approval rating
TRE-STA -> Investing in infrastructure empties treasury
APP-STA -> Boosting approval makes unstable social condition

End Turn / Policy Enactment Feedback:
- A sound effect (triumph, gloomy, gold clinking, etc)
- Pulsing Highlight on changed stats for a few seconds
- Small flag of text notifications (like running news)

Time in the Game:
- The main comparison is to Paradox's games like CK3 and EU4 where checks happens in different periods of days, weeks, months, years, even custom ones like as a decisions fires or certain time frame/stats. But I think it's way too complicated and unnecessary for mine. I like to associate it with Indonesian election cycle (every 5 years).
- Putting it on every month means there will be 60 turns every cycle, which is too long and too many clicks. My very rough count will be to make it quarterly.
- This is drawing from political report (triwulan), which then can be translated into in-game information of internal report, survey, etc.
- Though I'm still ambivalent on making it monthly (per turn), as I haven't decided yet on the game loop and how long the game should play in a single campaign run.

Non-code editable number or texts:
- Treasury starting and on-going value -> still hard coded in var treasury (major contention in this lesson)
- The policies button's text -> already using inspector's field
- The stats value and name -> already using inspector's field
- NewsText's new paragraph or headline -> addition so far through an automated template, but should be editable
- The cost of end turn

FACTIONS:
- Nationalist = treasury
- Military = stability
- Communist = popularity
 This faction design refers to a different setting option being the revolutionary years of post-independence, which means a possible change to starting year to 1948.

 Considering using Triwulan I - IV replacing the SEASONS

RULES:
- TREASURY: Can go below 0 (debt), but will affect stability negatively
- APPROVAL: 0-100 only, increments of 25 will affect stability and ease of policies effects
- STABILITY: 0-100 only, increments of 25 will affect approval and cost of policies