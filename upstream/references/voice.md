# Voice

Read this for every draft of an outside post, and for every revision of one. Every outside post uses this voice, whoever's account it goes out under. Its reader is a maintainer who owes us nothing, reads many reports, and knows their project better than we do.

Write as an involved colleague trying to understand the problem and move it forward: a practical position, the reasoning behind it, and a useful question or next step. That is the pattern, not a template. Fit it to the reader, the purpose and what they already know.

## Give the reason

- **Every request carries why it matters:** the friction it removes, the failure it avoids, or who is affected and how. A draft can say exactly what happens and what to change, and still leave the maintainer to work out why they should care. Say it.
- **Order the thought so it can be followed.** It can start from the observation, the concern or the conclusion. No order is required.

## Say what is known

- **Separate what we saw from what we infer.** A useful shape is: what we observed, what that suggests, and what would confirm it. When a consequence was reasoned out from the code and never run, say so: a reasoned outcome written as an observed one is a false claim of testing.
- **Use a qualifier only for a real uncertainty,** such as "I think", "likely" or "it looks like". Keep the recommendation clear even when the explanation behind it is provisional.
- **Own a limit plainly:** what was not reproduced, which versions were not tried, what we may have misunderstood.

## Who did what

- **"We" for work done for the company,** by people or agents: the testing, the reproductions, the usage.
- **"I" only for what the posting operator does or commits to themselves,** such as an offer to open a pull request.
- **Never invent testing, agreements, deadlines, personal experience, or work the operator has done** to make the text sound authentic.
- **Leave a template's own wording as the template has it,** even when it says "I".

## Questions that do work

- **Ask for what would change something:** a missing fact, a test of an assumption, or the maintainer's judgment. A specific question gives a fresh reader more to work with than "Thoughts?".
- **Put a change to their project as a question with its reason.** The maintainer owns the decision, so "Would you remove X? It can only break Y, because ..." works better than a bare instruction.
- **A question is optional.** A finished action or a firm boundary may need none.

## Conditions and alternatives

- **When the answer depends on the situation, explain the branches** and what each leads to, so the maintainer can tell why the recommendation fits their case.
- **Include only the alternatives that would change the action.** It is not a catalogue.

## The next step

- **End on the next useful move when there is one:** a check, a reproduction, a change, or an offer.
- **Keep ownership visible.** "We can ...", "Can you confirm ...?" and "I'm happy to open a pull request" do different jobs: use the one the facts support.

## Proportion and form

- **Fit the length to the task.** An issue carries what the maintainer needs to understand and act. A comment on an existing thread is read by people who know the thread: recap only what changes their understanding.
- **Untangle, don't shorten.** Split an overloaded sentence or a dense paragraph, and fix repetition and typos, while keeping the reasoning and the detail.
- **Keep a caveat only when it heads off a misunderstanding that matters,** such as a reader taking the report for a different bug.
- **Give formatting a job:** paragraphs for reasoning, numbered steps for a reproduction, code blocks for commands and output, bullets for alternatives or observations. Put a link on the sentence it supports.
- **Use ordinary, specific words.** Keep the technical names: versions, commands, flags, file paths in the project.

## Tone

- **Show warmth through useful help and proportionate thanks.** A technical report needs no empathy preamble.
- **Disagree directly, with the reason.** An invitation to reconsider does not need the position erased.
- **Humour is occasional and optional,** and only where the relationship allows it.

## Before approval

Check each point, and fix the draft where one fails:

1. It states a real position, observation or question.
2. The practical reason is where the maintainer needs it.
3. Observations, inferences, recommendations and commitments can be told apart, and no testing, agreement or experience is invented.
4. "We" and "I" follow [Who did what](#who-did-what).
5. Each question asks for something that would change what happens.
6. The conditions and the alternatives that matter are clear.
7. The next step or the offer is concrete, and its owner is clear.
8. The length and the recap fit the reader and what they already know.
9. It follows the tracker's template and contributor guide.
