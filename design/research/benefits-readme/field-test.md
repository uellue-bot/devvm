# Field test of the kaizen skill `benefits` on devvm's README

Written by an agent (Claude Opus 5.5, the session) in the agent machine `werkstatt-dev`; not reviewed by a person.

## For people

What was tested: the skill `benefits` (text id `40fbe4cc`, kaizen 0.6.1-dev.5, worktree `benefits-scope` of uellue/skills) in its full argumentation on devvm's `README.md`, steps 1 to 6 (and 7 where called for), without a draft and without fact checks. The person was replaced by a stand-in, a fresh sub-agent marked `[stand-in]`. Results and findings: see "Summary" at the end.

## For agents

Setup: devvm worktree `/home/dev/devvm/.worktrees/readme-benefits-2`, branch `readme-benefits-2` from upstream main `4d217cf`. Not read: uellue-bot/devvm#56, modama-rdm/devvm#39, the branch `readme-benefits`, and the skill's worked example and research folder (the brief forbids them). Costs are estimates from the sub-agents' token counts at assumed list prices per million tokens: Opus $5 input / $25 output, Sonnet $3 / $15, Fable priced as Opus (its price was not looked up); token counts are totals, taken as 90 % input (much of it cached, which the estimate ignores) and 10 % output, so the estimate is on the high side. The session's own tokens are not counted by any tool; estimated separately.

Version check: `python3 scripts/version.py benefits 40fbe4cc` printed `kaizen 0.6.1-dev.5, commit a14ee3e: benefits current`, although the skill says it is silent when all is well (finding F1).

### Step 1, frame (15:03 to 15:12, about 9 minutes)

- Done by the session: `frame.md` with the text, where it appears, its readers, the length limit, what the current text does as a text, the form and the ceiling.
- Put to the person (`[stand-in]`, Sonnet, 45k tokens, about $0.15), in one message: **1** is the frame right; **2** ceiling $12, stop at $9; **3** other sources about who uses devvm and why.
- `[stand-in]` answered: **1** it could not read `frame.md` (its brief forbade `design/research/`, a mistake of the session's brief: the frame should be given in the message or in a file outside that folder); from the description: the limit "at most the old length" is weak, it wants it clearly shorter, with cut detail moved to "Developing devvm" or `design/`; add as readers the agents in agent machines and the Werkstatt setup; keep install, prerequisites, commands, and test and hook instructions. **2** agreed. **3** none known; ask about mails, chat or slides; else mark desires and fears as inferred.
- Unclear in the skill: step 1 lists no readers question, but step 4 derives them; the frame's "readers" are therefore a guess here and step 4 must revise them (F2). The skill asks "a length limit" but gives no default for a text that is far too long (its default, "at most the old text's length", is the case the stand-in rejected) (F3).
