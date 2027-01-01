# Estimate

Read this when you have Broam's tool `show_budget`, and the children of an epic are written, or one was finished, added or dropped. The estimate tells people how large the plan is and whether the budget that pays for it is likely to be enough. Kept beside what was used, it teaches us how work and usage relate.

## When the epic is planned

1. **Price each child,** its reviews included, and the orchestration of the whole epic. The price is the tokens the work will take, at the provider's list price in US dollars. Take it from what finished threads that did such work used. Price the work for every provider that may do it: where one has no such threads, scale another's price by the ratio of their cost per task in the [lookup](../../epic-orchestration/references/dispatch.md#the-model)'s list. Use only the ratio: the figure itself is what a benchmark's task costs. Where there are no such threads at all, guess how many requests the work takes and how much context each one reads, price those tokens, and correct the open rows once the first tasks have finished.
2. **Log the table on the epic task,** under `ESTIMATE` and the ID of the budget that pays, as `show_budget` names it. Use the [types of work](../../budgets/references/types.md). Give Antigravity a column for each model, because its limits differ between them:

   ```text
   ESTIMATE <budget ID>
   | Task | Work type     | claude | codex | antigravity, <model> |
   | 12   | building      |        |       |                      |
   | 12   | review        |        |       |                      |
   | all  | orchestration |        |       |                      |
   ```

3. **Judge whether the budget is enough,** for each provider. Price what the budget's threads used this week and divide it by the percentage that `show_budget` says the budget has used: that is the price of one percent. Compare the estimate with what is left now and with the share of each further week that the work will run. Log the answer below the table, and say so when you could not work it out.
4. **Tell the operator** the plan's size and that answer when you hand the plan over.
5. **Send it only for a share inside another budget,** when `show_budget` names a path `<a>/<b>`, as [budgets](../../budgets/SKILL.md#broams-own-instructions) says. Call `send_estimate` with that path: one line for each column and work type, with its sum over the whole epic.

## As the epic runs

When tasks are added or dropped, log a new table.

For a share inside another budget, the orchestrator also sends the whole estimate again when a task was finished, added or dropped. `usd` stays the sum over the whole epic, and `finished_usd` is the sum of the rows of the finished tasks: what was planned for them, not what they used. Of the orchestration row, count the share of the tasks that are finished.
