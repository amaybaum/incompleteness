# Line O, first account (written after reading, before the main work)

**What I expect.** The service asked for can be built from ONE proved AND device, not two. Put the question into the *place* of a signal: per cycle the question lane carries one signal, in slot 0 or slot 1. The fact lane carries fact 0 in slot 0 and fact 1 in slot 1. The device then answers "the chosen fact" at the slot of the question. This is a plain re-reading of the proved theorem `and_all_words`, so it should hold for every endless stream.

**Where I expect trouble.**
1. Each answer 1 delays later signals of both lanes by 2 ticks. A choice put in by hand near the device doesn't get this delay. I think this is the cause of the 8 failures in 64 found by the critic. Cure: a code in which every cycle gives exactly one answer signal (fact and its opposite in two slots). Then the delay is the same whatever the data are, and question and answer sit together in the place of one single signal.
2. A later act on that signal: the answer signal runs against the incoming facts. A second device must meet it at a known tick. This again needs equal delays.

**Approaches.** (a) slot code on one device; (b) two or four devices side by side, one per fact; (c) delay used as selector (a counter-signal makes the probe late and so lets it meet another fact); (d) a second reader or second AND device on the answer lane.

**What would prove me wrong.** A word pair for which the selected answer is wrong; a data-dependent delay left over in the constant-weight code; a second device that spoils later cycles for every timetable; or that the joint record can't be read without destroying it.
If (b)/(d) and (a) fail on repeat for the same reason, I expect the reason to be "echoes of earlier answers reach one partner and not the other".

**What I won't claim.** The supply of ordered signals, the ordered rod and the meeting of the two lanes are put in by hand. Nothing here is quantum.
