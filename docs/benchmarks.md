# Benchmarks

This page lists what ctx has been measured to do. Every figure comes from a result file in `bench/results/`, and each result shows the date it was measured, the check-in it was measured on and the command that reruns it. Figures measured on the author's own private session archive give counts only, because the sessions themselves are not published. Results that failed the bar set before the run are kept on purpose.

## How to read this page

- **Compared with** names the baseline. It is always ctx against what an agent would do without it, or ctx with a change against ctx without it. No other tool has been run here. Where another project publishes a score on the same public data under the same scoring, it is quoted and named as theirs; nothing else on this page says ctx is better or worse than another product.
- **Bar** is the threshold that was written down before the run. "Passed" and "failed" refer to that threshold and nothing else. A result with no bar only describes; it was not a test.
- **What it means** says what the result changed: what was kept, what was removed, and what is still unknown.
- A score such as recall is out of 1, and a score "of 90" is out of that many questions. Sample sizes are small, so a difference of one or two questions is not evidence of anything.
- Most figures come from one person's session archive. They show how ctx behaves on that archive, not on yours.

## At a glance

| Result | Outcome | What it means |
| --- | --- | --- |
| Ranking: full-text search against grep | Passed its bar | The ranking ctx uses finds about 57% of the labelled documents in its top 10, against 37% for grep. It is a clear win over grep and still misses a lot; no target for the absolute score has been set. |
| LongMemEval-S, retrieval only | No bar | ctx's search is level with another tool's published keyword search (two questions apart in 470, which is noise) and well ahead of grep. Both are weakest where evidence is spread over several sessions or depends on dates. Tools that use embeddings report higher figures on this benchmark, but those are their own reports under other scoring, so they are not shown as a comparison. |
| A small public set of coding sessions | Passed its bar | ctx clears the check. It says little more than that: the set is 15 invented sessions, and grep does as well. A harder public set of coding sessions does not exist yet. |
| 209 coding sessions: finding the session that holds the answer | Passed its bar | At this size the index is clearly better than ranked grep. In the session's own terms ctx found the right session for 125 of 139 questions and grep for 71; ctx alone was right on 54 and grep alone on none (p below 0.0001). Where the answer is spread over two or more sessions, ctx found all of them for 27 of 40 questions and grep for 6. On the 32-session corpus the two were level. Paraphrased questions are still poor: 23 of 139, though again well ahead of grep's 5. |
| Coding sessions: finding the session that holds the answer, first run | No bar | ctx did worse than ranked grep here, 20 against 26 of 30 held-out questions in the session's own terms, and the cause was a fault, not ranking. Questions that name a flag, such as --json, made ctx search stop with an error and return nothing; an agent searching its history for a flag would have hit the same error. The result is kept as it was measured. The next result shows the same questions after the fault was fixed. Paraphrased, both methods fail most of the time. |
| Coding sessions: finding the session, after search accepted flag names | No bar | With the fault fixed, ctx finds the right session for 28 of 30 held-out questions in the session's own terms, against grep's 26. ctx alone was right on 3 and grep alone on 1, which is not a difference by the rule set beforehand, so the two are level on this small corpus. Over all 67 questions it is 64 against 52. The change was chosen using only the questions that are not held out, and the held-out ones were run once. Paraphrased questions did not improve: 5 of 30 for ctx and 7 for grep. That is the limit of keyword search, and it is what tools using embeddings should be tested on. |
| Coding sessions: other tools on the same questions | No bar | In the session's own terms every tool that ran properly is level with ctx; only TraceDecay was worse (p = 0.008). Paraphrased, the three tools using embeddings are clearly better than ctx: cass found 23 of 30, episodic-memory 20 and agentmemory 17, against ctx's 5 (each p below 0.001). That is the real gap in ctx's search. It costs them indexing time: one to nineteen minutes for 32 sessions, against seconds for keyword indexes. cass with keywords alone scored 1 of 30 because its default search needs every word of the question to match; that is its default, not its ceiling. This measures finding the session only. In the separate answer test, paraphrasing barely changed what agents got right, because agents rewrite their searches. |
| Would small embeddings close the paraphrase gap? | Failed its bar | A real gain, but short of the bar. Fusing the 30 MB model with keyword search finds 13 of 30 paraphrased questions instead of 5 (better on 9, worse on 1, p = 0.02) and loses nothing in the session's own terms. That is about half of what the neural tools gain, for almost no indexing cost. The smaller model does less and the larger one no better. ctx does not use embeddings as a result: the bar was not met, and in the answer test paraphrasing did not make agents answer worse, so the gain here may not reach the answers. |
| Small embeddings on 209 sessions | Failed its bar | The gain does not hold. Fused search found 126 and 25 of 139 against 125 and 23 for keywords alone, which is no difference (p = 0.77 on paraphrased questions). The improvement on the small corpus came from its size: with few sessions a rough sense of topic is enough to pick one, and with many sessions on one codebase it is not. ctx does not use embeddings. Tools that run a neural model were not tried at this size. |
| 209 sessions: neural embeddings and other tools at finding the session | No bar | For one search on a reworded question, neural embeddings are far better than keywords, and the model is what decides by how much. Small models from 2019 to 2022, which the other tools use, find 37 to 55 of the 139 paraphrased questions; current models find 62 to 87; ctx's keywords find 23. In the session's own terms the best models also edge ahead, 134 against 125. What unit of text is embedded matters little. Blending a strong model's ranking with the keyword ranking at equal weight throws away most of its gain on paraphrased questions. None of this is in ctx: whether it changes what an agent answers is the next result. |
| A wiki compiled from documents | No bar | At this size the sources already answer nearly everything; the wiki added one answer and cost more tokens. Recorded late, on 2026-11-17, from the run of 2026-11-10. |
| A wiki compiled from past sessions | Failed its bar | Small wikis do nothing; a large one lifts retrieval clearly above its control and answers a little, exactly on the questions its pages cover. The gain, about 4% on paraphrased questions, does not clear the bars, so ctx does not compile wikis from sessions. |
| Coding sessions: do agents answer better with ctx? | No bar | Plain transcript files with a hint where they are scored highest. ctx as installed is level with them by the test set beforehand (better on 2 questions, worse on 6, p = 0.29) but three points lower, and ctx without its note is significantly worse (p = 0.04). The whole gap is use: the agent searched with ctx on 24 of 30 questions with the note and 19 without, and where it did search, its answers were as good as the transcript arm's. What ctx buys is cost: about a third fewer tokens, less than half the time, and two or three tool calls where grep needs seven to nine. Paraphrasing the question made almost no difference to any arm, because agents rewrite their own searches. With only the repository the agent could answer 6 of 30, so the questions do need session history. |
| 209 coding sessions: do agents answer better with ctx? | No bar | Level on accuracy by the bar, and much cheaper. In the session's own terms ctx scored 116.5 against 111.5 (better on 24 questions, worse on 15, p = 0.20); paraphrased, 112.0 against 100.5 (better 26, worse 16, p = 0.16). Neither difference is significant on its own. Both times ctx cost about half as much, took a third of the time and a quarter of the tool calls, and gave fewer wrong answers. Paraphrase hurt the transcript arm more than ctx: its score fell by 11 and ctx's by 4.5, although a single ctx search finds the right session for only 23 of the 139 paraphrased questions. Agents make up for that by searching again with other words, three searches at the median. |
| Coding sessions: adding snippets or a reminder to the prompt | Failed its bar | Neither helps, and both arms scored below ctx as installed, significantly so on paraphrased questions. The reason is that they almost never act: snippets were added for 4 and 3 of 30 questions and the reminder for 1 and 0, so these arms are in effect the skill alone. On the few questions where snippets were added, the answers were right. The session-start note remains the one thing shown to make agents search, and both hooks stay off by default. |
| 209 coding sessions: ctx as tools over MCP, against the skill | Passed its bar | The two are level, so the tools are a sound way in for clients without a shell. Over MCP the agent scored 121.5 against 116.5 in the session's own terms (better on 16 questions, worse on 8, p = 0.15) and 116.0 against 114.0 paraphrased (18 and 17). It used slightly fewer tokens, took a second or two less per question, and ran into far fewer refused commands, since a tool call has no shell pipeline for a permission rule to reject. It gave 6 wrong answers against 3 in the session's own terms and 4 against 4 paraphrased. A two-line tool description and one sentence did the work of the whole skill here, on questions that are all about past work. |
| 209 sessions: do agents answer better with vector search? | Failed its bar | No. None of the three vector arms differs from keyword search on answers, in either wording, and two of them give more wrong answers. An agent does not stop at one search: with keywords it rewords and tries again, and ends where a single good vector search would have put it, at the same cost. Injection made agents search less (79 and 107 of 139 against 120 and 131) and say they did not know less often, but be wrong more often. ctx does not use embeddings for session search. The test has limits: every question has a findable answer, the corpus is 209 sessions, and one model answered. |
| 209 sessions: what gets an agent to look in the archive | Passed its bar | Telling the agent at the start is what matters: the skill and note take the score from 22.5 to about 117. An agent told nothing makes two tool calls, finds nothing in the repository and gives up. Turning its first search back once with the note recovers most of that, 85.5, and where it then searched ctx it scored 79 of 90; it cannot help in the 39 runs where the agent never searched at all. Adding lines after a search is worth little, 30.0, because it waits for a rare word and fired in 30 of 139 runs. With the note already in place the hint changed nothing (117.0 against 117.5; 111.5 against 113.0 paraphrased). So `ctx gate` exists as a fallback for sessions the note did not reach, and is off unless installed. |
| Answering questions about past work | Passed its bar | Telling the agent at session start that an archive exists is worth about 7 questions in 90 and costs no extra tokens. The difference is borderline by a sign test (p = 0.052), so it is kept as likely but not proven. |
| Reaching for the archive unprompted | Failed its bar | Rewording the triggers made no real difference (one question in 23), so the wording was not changed. Fresh agents already search about four times in five without being told. |
| A reminder when a prompt refers to earlier work | Failed its bar | The reminder changed nothing because agents already searched every time. The hook exists but is off by default. This test cannot show what happens deep in a long session, where the reminder might matter more. |
| Do agents work the docs tickets they are offered, and correctly? (before and after the offer change) | Failed its bar |  |
| Finding standing instructions in what a person types | No bar | A small model finds about five in six standing instructions; cue words find one in six. About a quarter of what it proposes is not a rule, which is why a person accepts or rejects each proposal. |
| Flagging rules that have gone stale | Passed its bar | The stronger model never flagged a rule that was still true, so it is the one ctx uses. It finds only a few of the stale rules, because most are never contradicted in conversation; a monthly review covers the rest. |
| Which kinds of rule go stale | No bar | Status notes go stale within weeks and rules in a person's own words rarely do, so ctx fades by kind. Fading by age would have silenced about a quarter of rules that were still true. |
| Finding stale memory notes | Failed its bar | Notes rarely go stale because a later session contradicts them; they go stale because the work stops, which no transcript says. Silence catches most of those for nothing, so ctx fades notes of silent projects. It misses the bar on true notes, but a faded note returns with its project's next session. |
| Duplicate memory notes | No bar | Agents rarely write the same note twice, so ctx does not merge notes. |
| Instructions said more than once | No bar | A repeat means an instruction is true now, not true forever: 5 of the 6 rejected ones had been repeated, all months earlier. So ctx serves a repeated proposal as a tentative rule that lapses 30 days after it was last said, and only an accepted one is kept. |
| A model judging rule proposals for the person | Failed its bar | Automatic adding stays imperfect, so ctx's automatic judge leans toward deleting: most proposals it dismisses, often as already covered, and every decision, kept or dismissed, is shown at session start, in ctx rules activity and on the decisions page, and reversible with ctx rules undo. |
| Holding back a question the archive may answer | Failed its bar | The idea failed clearly. Three in four firings were irrelevant and one in twelve pointed at a conflicting answer, so the hook was removed before it shipped. |
| Matching answers to the questions agents asked | Passed its bar | The record of questions and answers is consistent on a real archive. This checks that answers are attached to the right question, not that they were read correctly word for word. |
| Reading reviewer reports into the review ledger | Passed its bar | All four bars pass. Verdicts are now read from where a report gives them rather than from its first verdict word, and held up on 50 fresh reports and on the cases that broke the first rule. None of the reports on record has the review line, so the streak and rounds per change rest on verdict words until reviewers write it. |
| Spend lost to rebuilds, long-lived subagents and large contexts | Passed its bar | All three bars pass. The rebuild gap to the hand count was the hand query's own definition, subagent writes with no gap condition, not the report's: on the report's rule, which knows the 5-minute and 1-hour cache lifetimes, the rebuild is $3,488. Long-lived is 0.3 points past 3% on Claude Code alone and is put down to the hand query's extra partial day, which the brief names; that is an inference, not a rerun of the hand query. Total, long-lived and union are higher in the report because it counts pic as ctx usage does. |
| Hooks and commands on a real archive | Passed its bar | Every hook takes 4 to 30 ms at the median and none came near the bar; the slowest single run was the compaction brief at 62 ms. The brief used to take 0.4 to 1.2 s on its first run: to find the last landing the person reported it read the text of every typed turn in the archive. It now finds the session's own documents first and reads only their turns. The gate adds about 5 ms to a search or shell command, most of which is the cost of starting a process. The two listing commands are typed by a person, not run by a hook, and are slower. |
| Hooks and commands on a real archive, machine heavily loaded | Failed its bar | At the median every hook takes under 50 ms even with the machine running at three times its capacity. The run failed its bar because the first compaction brief took 1.2 s. A second run on a quiet machine gave the same first-run figure, so that cost belongs to the brief and not to the load. |
| Background work | No bar | Background work costs a few seconds of processor time an hour. The rebuild is a one-off of a few minutes when the index format changes. |
| Fuzzing and sanitizers | No bar | Fuzzing found a real bug this week, in a rule that could match across a line break. It did not let a secret through. The failing input is now replayed on every check. |

## Search

### Ranking: full-text search against grep

Whether SQLite FTS5 with BM25 ranking, which ctx search uses, finds the right documents more often than ranked grep, the method an agent falls back on without it.

- **Compared with:** ranked grep over the same files, which is how an agent searches without ctx
- **Bar:** BM25 ahead of grep on recall at 10 and nDCG at 10. **Passed.**
- **What it means:** The ranking ctx uses finds about 57% of the labelled documents in its top 10, against 37% for grep. It is a clear win over grep and still misses a lot; no target for the absolute score has been set.

| Measure | Result |
| --- | --- |
| BM25, recall at 10 | 0.565 |
| BM25, recall at 50 | 0.784 |
| BM25, nDCG at 10 | 0.470 |
| BM25, mean reciprocal rank | 0.517 |
| grep, recall at 10 | 0.372 |
| grep, recall at 50 | 0.528 |
| grep, nDCG at 10 | 0.313 |
| grep, mean reciprocal rank | 0.348 |

Measured 2026-11-08; good until 2027-02-06.

- corpora: 5 repositories, 16,434 documents
- queries: 150, each labelled with the documents that answer it
- grep: ripgrep counts per term, ranked by terms matched then hits

```sh
bench/run.sh
```

[Result file](../bench/results/search-ranking.json)

### LongMemEval-S, retrieval only

A public benchmark of long-term memory in chat assistants. Run retrieval-only, it asks whether a search returns the sessions that hold the evidence for each question. It is chat, not coding work, but it is data anyone can rerun and others publish scores on.

- **Compared with:** the keyword search of the agentmemory project on the same file under the same scoring (84.7% strict, 96.2% any hit, measured 2026-10-28), and its grep baseline (72.1% strict)
- **Bar:** none; this result describes and was not a test.
- **What it means:** ctx's search is level with another tool's published keyword search (two questions apart in 470, which is noise) and well ahead of grep. Both are weakest where evidence is spread over several sessions or depends on dates. Tools that use embeddings report higher figures on this benchmark, but those are their own reports under other scoring, so they are not shown as a comparison.

| Measure | Result |
| --- | --- |
| Strict recall at 5 (every evidence session found) | 85.1% (400 of 470) |
| Fractional recall at 5 | 92.1% |
| Any hit at 5 | 96.6% (454 of 470) |
| Strict, knowledge-update | 71 of 72 |
| Strict, multi-session | 88 of 121 |
| Strict, single-session-assistant | 56 of 56 |
| Strict, single-session-preference | 25 of 30 |
| Strict, single-session-user | 63 of 64 |
| Strict, temporal-reasoning | 97 of 127 |

Measured 2026-11-12; check-in 9ca411f83487; good until 2027-05-11.

- data: LongMemEval-S cleaned, 500 questions of which 470 are answerable, about 50 chat sessions each; public, checksum pinned in the script
- pipeline: each question's sessions archived into a fresh ctx database, then ctx search with the question as typed
- scoring: the first five distinct sessions among the ranked turns; no model involved

```sh
bench/longmemeval.py --data longmemeval_s_cleaned.json
```

[Result file](../bench/results/longmemeval.json)

### A small public set of coding sessions

The only public set of coding-session questions found. It is tiny and invented, and plain grep nearly ties on it, so it is a check that nothing is broken and not a measure of how good a tool is.

- **Compared with:** the scores its authors publish on the same files: their keyword component found every evidence session for 14 of 15 questions, and their grep baseline for 15 of 15 (measured 2026-10-28)
- **Bar:** every evidence session found for at least 14 of 15 questions. **Passed.**
- **What it means:** ctx clears the check. It says little more than that: the set is 15 invented sessions, and grep does as well. A harder public set of coding sessions does not exist yet.

| Measure | Result |
| --- | --- |
| Questions with every evidence session in the first 5 | 15 of 15 |
| Recall at 5 | 1.000 |
| Questions with at least one evidence session in the first 5 | 15 of 15 |

Measured 2026-11-12; check-in 9ca411f83487; good until 2027-05-11.

- data: coding-agent-life-v1 from the agentmemory project: 15 invented sessions on a Rust command-line tool, 15 questions with the sessions that answer them; public, checksums pinned in the script
- pipeline: the sessions archived into a fresh ctx database, then ctx search with each question as typed
- scoring: the first five distinct sessions among the ranked turns; no model involved

```sh
bench/coding_life.py --data DIR
```

[Result file](../bench/results/coding-life.json)

### 209 coding sessions: finding the session that holds the answer

The first corpus had 32 sessions, few enough that counting matching words per session works about as well as an index. This one is six times larger, and its streams reuse each other's vocabulary.

- **Compared with:** ranked grep over the same transcript files: each session scored by how many of the question's words it contains, then by how often
- **Bar:** a difference counts only if a sign test on the paired questions gives p below 0.05 (set in bench/head-to-head.md). **Passed.**
- **What it means:** At this size the index is clearly better than ranked grep. In the session's own terms ctx found the right session for 125 of 139 questions and grep for 71; ctx alone was right on 54 and grep alone on none (p below 0.0001). Where the answer is spread over two or more sessions, ctx found all of them for 27 of 40 questions and grep for 6. On the 32-session corpus the two were level. Paraphrased questions are still poor: 23 of 139, though again well ahead of grep's 5.

| Measure | Result |
| --- | --- |
| ctx, session's own terms | 125 of 139 (one session needed: 98 of 99; two or more: 27 of 40) |
| grep, session's own terms | 71 of 139 (one session needed: 65 of 99; two or more: 6 of 40) |
| ctx, paraphrased | 23 of 139 |
| grep, paraphrased | 5 of 139 |
| Questions only one method got right, own terms | ctx 54, grep 0 |
| Questions only one method got right, paraphrased | ctx 22, grep 4 (p = 0.0005) |

Measured 2026-11-12; check-in 87fb691a8cb2; good until 2027-05-11.

- corpus: the second shipyard corpus: 209 real agent sessions in five streams of work on one codebase over a simulated eight weeks, with vocabulary shared between streams; 139 questions that the repositories, their commit messages and the agents' memory notes do not answer
- freshness: ctx's search was frozen before this corpus existed, and none of its questions was used to tune anything, so all 139 count
- scoring: every session holding the answer among the first five returned; no model involved

```sh
tar -xzf bench/shipyard2/sessions.tar.gz -C DIR && cp bench/shipyard2/questions.json DIR && bench/shipyard.py --data DIR --turns 200
```

[Result file](../bench/results/shipyard2-retrieval.json)

### Coding sessions: finding the session that holds the answer, first run

Each question is asked twice: once in the session's own terms, once paraphrased with none of its distinctive words. Exact terms favour keyword search; paraphrase is where it is weakest.

- **Compared with:** ranked grep over the same transcript files: each session scored by how many of the question's words it contains, then by how often
- **Bar:** a difference counts only if a sign test on the paired held-out questions gives p below 0.05 (set in bench/head-to-head.md before the run). **Not judged.**
- **What it means:** ctx did worse than ranked grep here, 20 against 26 of 30 held-out questions in the session's own terms, and the cause was a fault, not ranking. Questions that name a flag, such as --json, made ctx search stop with an error and return nothing; an agent searching its history for a flag would have hit the same error. The result is kept as it was measured. The next result shows the same questions after the fault was fixed. Paraphrased, both methods fail most of the time.

| Measure | Result |
| --- | --- |
| ctx, session's own terms | 20 of 30 |
| grep, session's own terms | 26 of 30 |
| ctx, paraphrased | 5 of 30 |
| grep, paraphrased | 7 of 30 |
| ctx, all questions, own terms and paraphrased | 48 and 18 of 67 |
| grep, all questions, own terms and paraphrased | 52 and 16 of 67 |

Measured 2026-11-12; check-in 7150d2056fec; good until 2027-05-11.

- corpus: 32 real agent sessions on a public repository over a simulated three weeks, with 67 questions that the repository and its commit messages do not answer
- held out: 30 questions, chosen by a hash of their ids
- scoring: every session holding the answer among the first five returned; no model involved

```sh
bench/shipyard.py --data DIR
```

[Result file](../bench/results/shipyard-retrieval.json)

### Coding sessions: finding the session, after search accepted flag names

Each question is asked twice: once in the session's own terms, once paraphrased with none of its distinctive words. Exact terms favour keyword search; paraphrase is where it is weakest.

- **Compared with:** ranked grep over the same transcript files, and ctx's own result before the change
- **Bar:** a difference counts only if a sign test on the paired held-out questions gives p below 0.05 (set in bench/head-to-head.md before the run). **Not judged.**
- **What it means:** With the fault fixed, ctx finds the right session for 28 of 30 held-out questions in the session's own terms, against grep's 26. ctx alone was right on 3 and grep alone on 1, which is not a difference by the rule set beforehand, so the two are level on this small corpus. Over all 67 questions it is 64 against 52. The change was chosen using only the questions that are not held out, and the held-out ones were run once. Paraphrased questions did not improve: 5 of 30 for ctx and 7 for grep. That is the limit of keyword search, and it is what tools using embeddings should be tested on.

| Measure | Result |
| --- | --- |
| ctx, session's own terms | 28 of 30 |
| grep, session's own terms | 26 of 30 |
| ctx, paraphrased | 5 of 30 |
| grep, paraphrased | 7 of 30 |
| ctx, all questions, own terms and paraphrased | 64 and 18 of 67 |
| grep, all questions, own terms and paraphrased | 52 and 16 of 67 |

Measured 2026-11-12; check-in 4095a7b2dab0; good until 2027-05-11.

- corpus: 32 real agent sessions on a public repository over a simulated three weeks, with 67 questions that the repository and its commit messages do not answer
- held out: 30 questions, chosen by a hash of their ids
- scoring: every session holding the answer among the first five returned; no model involved

```sh
bench/shipyard.py --data DIR
```

[Result file](../bench/results/shipyard-retrieval-after.json)

### Coding sessions: other tools on the same questions

The same held-out questions, given to four other tools that search past agent sessions. Three of them can use embeddings as well as keywords; ctx uses keywords only.

- **Compared with:** ctx on the same questions (28 of 30 in the session's own terms, 5 of 30 paraphrased), with a sign test on the paired questions
- **Bar:** a difference counts only if a sign test on the paired held-out questions gives p below 0.05 (set in bench/head-to-head.md before the run). **Not judged.**
- **What it means:** In the session's own terms every tool that ran properly is level with ctx; only TraceDecay was worse (p = 0.008). Paraphrased, the three tools using embeddings are clearly better than ctx: cass found 23 of 30, episodic-memory 20 and agentmemory 17, against ctx's 5 (each p below 0.001). That is the real gap in ctx's search. It costs them indexing time: one to nineteen minutes for 32 sessions, against seconds for keyword indexes. cass with keywords alone scored 1 of 30 because its default search needs every word of the question to match; that is its default, not its ceiling. This measures finding the session only. In the separate answer test, paraphrasing barely changed what agents got right, because agents rewrite their searches.

| Measure | Result |
| --- | --- |
| cass, keywords and embeddings | 30 and 23 of 30 (own terms and paraphrased; index 67 s) |
| episodic-memory, embeddings | 30 and 20 of 30 (index 584 s) |
| agentmemory, keywords and embeddings | 28 and 17 of 30 (index about 1,120 s) |
| ctx, keywords | 28 and 5 of 30 (index a few seconds) |
| ranked grep | 26 and 7 of 30 |
| agentmemory, keywords | 25 and 10 of 30 (index 14 s) |
| TraceDecay, session search | 20 and 3 of 30 (index 3 s) |
| cass, keywords only | 1 and 0 of 30 (its default requires every word to match) |

Measured 2026-11-12; check-in 4095a7b2dab0; good until 2027-05-11.

- corpus: the shipyard corpus: 32 sessions, 30 held-out questions, each asked in the session's own terms and paraphrased
- tools: each at its defaults and a recorded version, in a container with only the corpus mounted and the network off while searching; commands in bench/shipyard/results/README.md
- scoring: every session holding the answer among the first five distinct sessions returned; no model involved
- versions: cass v0.11.0; episodic-memory 1.6.0 (7e06519); agentmemory v0.9.33; TraceDecay v0.0.74
- not run: claude-mem 15.18.1 cannot load existing transcripts without a model provider, so it is not runnable under this protocol

```sh
bench/shipyard/results/score.py
```

[Result file](../bench/results/shipyard-tools.json)

### Would small embeddings close the paraphrase gap?

ctx finds 5 of 30 paraphrased questions; tools that run a small neural network over every chunk find 17 to 23 and take minutes to index 32 sessions. This asks whether embeddings with no network at all, which index the same corpus in a tenth of a second, get most of that.

- **Compared with:** ctx's keyword search (5 of 30 paraphrased, 28 of 30 in the session's own terms) and the neural tools on the same questions (17 to 23 paraphrased)
- **Bar:** at least 15 of 30 paraphrased questions on tuning-B, with no loss in the session's own terms (set before the run). **Failed.**
- **What it means:** A real gain, but short of the bar. Fusing the 30 MB model with keyword search finds 13 of 30 paraphrased questions instead of 5 (better on 9, worse on 1, p = 0.02) and loses nothing in the session's own terms. That is about half of what the neural tools gain, for almost no indexing cost. The smaller model does less and the larger one no better. ctx does not use embeddings as a result: the bar was not met, and in the answer test paraphrasing did not make agents answer worse, so the gain here may not reach the answers.

| Measure | Result |
| --- | --- |
| ctx keywords | 28 and 5 of 30 (own terms and paraphrased) |
| 30 MB static model fused with keywords | 28 and 13 of 30 (index 0.1 s, 2 MB of vectors) |
| 30 MB static model alone | 27 and 11 of 30 |
| 8 MB static model fused with keywords | 28 and 10 of 30 |
| 129 MB retrieval-tuned static model fused with keywords | 27 and 9 of 30 (alone: 28 and 12) |
| Neural tools, for comparison | 28 to 30 and 17 to 23 of 30 (index 67 to 1,120 s) |

Measured 2026-11-12; check-in 4095a7b2dab0; good until 2027-05-11.

- corpus: the shipyard corpus, first question set; tuning-B is the 30 questions that were held out for the earlier runs
- models: static embedding models from the Model2Vec family: potion-base-2M (8 MB), potion-base-8M (30 MB), potion-retrieval-32M (129 MB). A static model has no network to run; a text's vector is the average of its word pieces' vectors.
- method: vectors for overlapping windows of 64 word pieces of what people and agents wrote, tool output left out; sessions ranked by their best window; fused with ctx's keyword ranking by reciprocal rank
- selection: window size and what to embed were chosen on the 37 tuning-A questions among four variants; tuning-B was looked at twice, so its figures are not a blind test

```sh
bench/vectors.py --models DIR --model potion-base-8M
```

[Result file](../bench/results/vectors-static.json)

### Small embeddings on 209 sessions

On the first corpus, fusing a static embedding model with keyword search found 13 of 30 paraphrased questions instead of 5, and agents answered slightly better with it, though not significantly. This repeats the retrieval test on a corpus six times larger, on questions the method was not chosen with.

- **Compared with:** ctx's keyword search on the same questions (125 of 139 in the session's own terms, 23 paraphrased)
- **Bar:** a difference counts only if a sign test on the paired questions gives p below 0.05 (set in bench/head-to-head.md). **Failed.**
- **What it means:** The gain does not hold. Fused search found 126 and 25 of 139 against 125 and 23 for keywords alone, which is no difference (p = 0.77 on paraphrased questions). The improvement on the small corpus came from its size: with few sessions a rough sense of topic is enough to pick one, and with many sessions on one codebase it is not. ctx does not use embeddings. Tools that run a neural model were not tried at this size.

| Measure | Result |
| --- | --- |
| ctx keywords | 125 and 23 of 139 (own terms and paraphrased) |
| Static model fused with keywords | 126 and 25 of 139 |
| Static model alone | 108 and 22 of 139 |
| Paraphrased questions only one method got right | fused 7, keywords 5 |

Measured 2026-11-12; check-in 87fb691a8cb2; good until 2027-05-11.

- corpus: the second shipyard corpus, 209 sessions and 139 questions, none used for tuning
- method: exactly as chosen on the first corpus: the 30 MB static model over windows of 64 word pieces of what people and agents wrote, fused with ctx's keyword ranking
- cost: 15,206 vectors, 15.6 MB, embedded in one second

```sh
bench/vectors.py --models DIR --model potion-base-8M --data CORPUS --whole
```

[Result file](../bench/results/vectors-static-209.json)

### 209 sessions: neural embeddings and other tools at finding the session

A small static embedding model added nothing at this size. This asks the same of real neural models: the two session-search tools that use one, and ten hosted models scanned exactly with no keyword search at all.

- **Compared with:** ctx's keyword search: 125 of 139 in the session's own terms, 23 paraphrased
- **Bar:** a difference counts only if a sign test on the paired questions gives p below 0.05 (set in bench/head-to-head.md). **Not judged.**
- **What it means:** For one search on a reworded question, neural embeddings are far better than keywords, and the model is what decides by how much. Small models from 2019 to 2022, which the other tools use, find 37 to 55 of the 139 paraphrased questions; current models find 62 to 87; ctx's keywords find 23. In the session's own terms the best models also edge ahead, 134 against 125. What unit of text is embedded matters little. Blending a strong model's ranking with the keyword ranking at equal weight throws away most of its gain on paraphrased questions. None of this is in ctx: whether it changes what an agent answers is the next result.

| Measure | Result |
| --- | --- |
| ctx keywords | 125 and 23 of 139 (own terms and paraphrased) |
| episodic-memory | 125 and 49 (alone right on 34 paraphrased questions against ctx's 8, p = 0.0001) |
| cass, hybrid | 116 and 43 (alone right on 26 paraphrased against 6, p = 0.0005) |
| Voyage-4-lite, vectors alone | 134 and 82 (132 and 87 embedding whole exchanges) |
| Voyage-code-4, vectors alone | 126 and 83 |
| Qwen3-embedding-4B and 8B, vectors alone | 131 and 76; 129 and 80 |
| Perplexity pplx-embed 0.6B, vectors alone | 132 and 72 |
| OpenAI text-embedding-3-small, vectors alone | 132 and 63 |
| MiniLM-L6, GTE-base, E5-base, MPNet, vectors alone | 119 to 124 and 37 to 48 |
| Voyage-code-4 blended with keywords at equal weight | 131 and 48 (against 126 and 83 alone) |

Measured 2026-11-13; check-in 6abc4db74538; good until 2027-05-12.

- corpus: the second shipyard corpus, 209 sessions and 139 questions, none used for tuning
- tools: cass 0.11.0 with its MiniLM model and episodic-memory 1.6.0, each run in a container with no network during queries
- hosted models: windows of 1,200 characters of what people and agents wrote, tool output left out, embedded through OpenRouter; only this public corpus was sent
- scoring: every session holding the answer among the first five returned; no model judges anything

```sh
bench/shipyard2/results/README.md for the two tools; hosted models: each window of what people and agents wrote embedded through a hosted API, exact scan, first five distinct sessions
```

[Result file](../bench/results/shipyard2-neural-retrieval.json)

### A wiki compiled from documents

Whether pages compiled from a project's documents help agents answer questions about those documents.

- **Compared with:** the sources alone
- **Bar:** none; this result describes and was not a test.
- **What it means:** At this size the sources already answer nearly everything; the wiki added one answer and cost more tokens. Recorded late, on 2026-11-17, from the run of 2026-11-10.

| Measure | Result |
| --- | --- |
| Sources only | 18 of 20 |
| Wiki searchable | 19 of 20 (4% more tokens) |
| Wiki as files | 18 of 20 (10% more tokens; one wrong answer) |

Measured 2026-11-10; good until 2027-02-08.

- corpus: 19 specifications from one project and 20 questions about them
- arms: S, the sources alone; W, the sources plus the compiled wiki in the search index; F, the sources plus the wiki as files

```sh
eval/skill_eval.py
```

[Result file](../bench/results/wiki-from-documents.json)

### A wiki compiled from past sessions

Whether pages compiled from session history help agents answer questions about past work, the consolidation idea in Anthropic's article on agent memory. Retrieval was gated first, with no agent runs; answers were then compared over 1,668 runs.

- **Compared with:** ctx as installed, without pages
- **Bar:** retrieval of paraphrased questions rises to 35 of 139; then answers gain 8 of 139 with no more wrong answers, or match with 20% fewer tokens. **Failed.**
- **What it means:** Small wikis do nothing; a large one lifts retrieval clearly above its control and answers a little, exactly on the questions its pages cover. The gain, about 4% on paraphrased questions, does not clear the bars, so ctx does not compile wikis from sessions.

| Measure | Result |
| --- | --- |
| Retrieval, paraphrased: no pages | 25 of 139 |
| Retrieval, paraphrased: small wiki | 29 of 139 (its random-citation control: 30) |
| Retrieval, paraphrased: large wiki | 33 of 139 (its random-citation control: 23; bar 35) |
| Retrieval, own words: no pages, large wiki | 126 and 133 of 139 |
| Answers, paraphrased: no wiki, large wiki | 110.0 and 115.5 of 139 (better on 38, worse on 27, p = 0.22; bar +8) |
| Answers, paraphrased, the 101 questions the pages cover | 78.7 and 84.2 (p = 0.13; on the other 38, 31.3 and 31.3) |
| Answers, own words | 114.8 and 115.3 of 139 (p = 0.89) |
| New tokens with the wiki | 2% fewer (bar 20% fewer) |

Measured 2026-11-17; good until 2027-02-15.

- corpus: the second shipyard corpus: 209 sessions, 139 questions, each asked in the sessions' own words and paraphrased
- pages: compiled by Claude Sonnet from the 167 earliest sessions, one agent per stream; every claim cites a quote that ctx wiki save found word for word in its session. Small: 25 pages. Large: 183 pages
- held back: the 42 latest sessions, which hold the answers to 38 questions; no page could cite them
- control: the same pages with their citations reassigned at random, to separate reaching the right session from reaching more sessions
- answers: ctx as installed, with and without the large wiki; both phrasings; 3 runs each; graded blind in one pass per phrasing

[Result file](../bench/results/session-wiki.json)

## Agent behaviour

### Coding sessions: do agents answer better with ctx?

An agent is asked each question under four conditions: with only the repository, with the transcript files and ordinary search tools, with ctx and its skill, and with ctx as it is installed (the skill plus the one-line note its session-start hook adds). A correct answer scores 1 and a partly correct one a half.

- **Compared with:** the agent with the transcript files and ordinary tools, and the agent with only the repository
- **Bar:** a difference counts only if a sign test on the paired held-out questions gives p below 0.05 (set in bench/head-to-head.md before the run). **Not judged.**
- **What it means:** Plain transcript files with a hint where they are scored highest. ctx as installed is level with them by the test set beforehand (better on 2 questions, worse on 6, p = 0.29) but three points lower, and ctx without its note is significantly worse (p = 0.04). The whole gap is use: the agent searched with ctx on 24 of 30 questions with the note and 19 without, and where it did search, its answers were as good as the transcript arm's. What ctx buys is cost: about a third fewer tokens, less than half the time, and two or three tool calls where grep needs seven to nine. Paraphrasing the question made almost no difference to any arm, because agents rewrite their own searches. With only the repository the agent could answer 6 of 30, so the questions do need session history.

| Measure | Result |
| --- | --- |
| Transcripts and ordinary tools | 27.0 and 26.5 of 30 (own terms and paraphrased; 7 to 9 tool calls, 15 to 21 s, 796k and 943k tokens) |
| ctx as installed, skill and session-start note | 24.0 and 24.5 of 30 (used ctx on 24 and 26 questions; 2 to 3 tool calls, 6 to 8 s, 540k and 617k tokens) |
| ctx, skill only | 21.5 and 22.5 of 30 (used ctx on 19 and 23 questions; 591k and 616k tokens) |
| Repository only | 6.0 of 30 (own terms; 22 answers of "don't know") |
| Wrong answers, own terms | 1 in every arm |

Measured 2026-11-12; check-in 4095a7b2dab0; good until 2027-05-11.

- corpus: the shipyard corpus; 30 held-out questions, each asked in the session's own terms and paraphrased
- asking: the question alone, with no hint that it is about past work, to a fresh agent per question
- answering model: Claude Sonnet
- grading: Claude Opus, blind, every arm in one shuffled pass
- transcripts arm: its prompt names the folder that holds the transcript files; the ctx arms are told nothing beyond what is listed
- missing arm: the harness's built-in memory alone was not run, because that memory folder was not kept when the corpus was made

```sh
eval/skill_eval.py --bank BANK run --set all --only HELD_OUT --ask plain --cond A,B,C,H && eval/skill_eval.py grade RUNS
```

[Result file](../bench/results/shipyard-answers.json)

### 209 coding sessions: do agents answer better with ctx?

On 32 sessions an agent with the raw transcript files and ordinary tools answered as well as one with ctx, or slightly better. This repeats the comparison where there are 209 sessions to look through.

- **Compared with:** the same agent with the transcript files and ordinary search tools: 111.5 of 139 in the session's own terms, 100.5 paraphrased
- **Bar:** a difference counts only if a sign test on the paired questions gives p below 0.05 (set in bench/head-to-head.md). **Not judged.**
- **What it means:** Level on accuracy by the bar, and much cheaper. In the session's own terms ctx scored 116.5 against 111.5 (better on 24 questions, worse on 15, p = 0.20); paraphrased, 112.0 against 100.5 (better 26, worse 16, p = 0.16). Neither difference is significant on its own. Both times ctx cost about half as much, took a third of the time and a quarter of the tool calls, and gave fewer wrong answers. Paraphrase hurt the transcript arm more than ctx: its score fell by 11 and ctx's by 4.5, although a single ctx search finds the right session for only 23 of the 139 paraphrased questions. Agents make up for that by searching again with other words, three searches at the median.

| Measure | Result |
| --- | --- |
| Own terms: transcripts and ordinary tools | 111.5 of 139 (99 correct, 25 partial, 6 wrong, 9 did not know) |
| Own terms: ctx as installed | 116.5 of 139 (108 correct, 17 partial, 3 wrong, 11 did not know) |
| Own terms: questions where one arm scored higher | ctx 24, transcripts 15 (p = 0.20) |
| Paraphrased: transcripts and ordinary tools | 100.5 of 139 (91 correct, 19 partial, 6 wrong, 23 did not know) |
| Paraphrased: ctx as installed | 112.0 of 139 (104 correct, 16 partial, 4 wrong, 15 did not know) |
| Paraphrased: questions where one arm scored higher | ctx 26, transcripts 16 (p = 0.16) |
| Cost of 139 answers, ctx against transcripts | $12.21 against $22.55; $14.19 against $27.15 (own terms; paraphrased) |
| Median time and tool calls per question | 7 s and 2 to 3 against 19 to 24 s and 9 to 11 |
| Questions on which the agent searched ctx | 120 and 131 of 139 (own terms and paraphrased) |

Measured 2026-11-12; check-in d6c91279f3d9; good until 2027-05-11.

- corpus: the second shipyard corpus: 209 sessions in five streams, 139 questions, none used for tuning, each asked plainly twice: in the session's own terms, and paraphrased with none of its distinctive words
- arms: transcripts and ordinary tools: the agent works in one stream's repository and is told where the 209 transcript files are; ctx as installed: the same repository with one archive holding all 209 sessions, the ctx skill and the session-start note
- models: Claude Sonnet answers; each wording graded blind in one pass over both arms

```sh
eval/skill_eval.py --bank BANK run --set all --ask plain --cond B,H && eval/skill_eval.py grade RUNS, once per wording
```

[Result file](../bench/results/shipyard2-answers.json)

### Coding sessions: adding snippets or a reminder to the prompt

Two ways of helping without waiting for the agent to search: put matching snippets in front of it, or remind it to search. Both are hooks that ctx has and does not install by default.

- **Compared with:** ctx as installed, with the skill and the session-start note (24.0 and 24.5 of 30)
- **Bar:** ships only if better than ctx as installed on a paired sign test at p below 0.05, with no more wrong answers (set before the run). **Failed.**
- **What it means:** Neither helps, and both arms scored below ctx as installed, significantly so on paraphrased questions. The reason is that they almost never act: snippets were added for 4 and 3 of 30 questions and the reminder for 1 and 0, so these arms are in effect the skill alone. On the few questions where snippets were added, the answers were right. The session-start note remains the one thing shown to make agents search, and both hooks stay off by default.

| Measure | Result |
| --- | --- |
| Snippets added to the prompt | 19.5 and 19.5 of 30 (own terms and paraphrased; added for 4 and 3 questions) |
| Reminder to search | 20.0 and 18.5 of 30 (given for 1 and 0 questions) |
| ctx as installed, for comparison | 24.0 and 24.5 of 30 |
| Answers when snippets were added | 4 of 4 and 1.5 of 3 |

Measured 2026-11-12; check-in 4095a7b2dab0; good until 2027-05-11.

- corpus: the shipyard corpus; the same 30 held-out questions, in both wordings
- arms: the skill plus snippets from past sessions added to the prompt when its rare words match strongly; and the skill plus a one-line reminder when the prompt refers to earlier work. Neither arm has the session-start note.
- answering model: Claude Sonnet
- grading: Claude Opus, blind, in one shuffled pass with the other arms

```sh
eval/skill_eval.py --bank BANK run --set all --only HELD_OUT --ask plain --cond I,R && eval/skill_eval.py grade RUNS
```

[Result file](../bench/results/shipyard-delivery.json)

### 209 coding sessions: ctx as tools over MCP, against the skill

`ctx mcp` offers search and turn as tools to clients that cannot run commands. This asks whether an agent given only those tools does as well as one given the skill and the command line.

- **Compared with:** ctx as installed, with the skill: 116.5 of 139 in the session's own terms, 114.0 paraphrased
- **Bar:** the tools must score level with the skill or better (a paired sign test, p below 0.05 to count as a difference) and use no more tokens; set before the run. **Passed.**
- **What it means:** The two are level, so the tools are a sound way in for clients without a shell. Over MCP the agent scored 121.5 against 116.5 in the session's own terms (better on 16 questions, worse on 8, p = 0.15) and 116.0 against 114.0 paraphrased (18 and 17). It used slightly fewer tokens, took a second or two less per question, and ran into far fewer refused commands, since a tool call has no shell pipeline for a permission rule to reject. It gave 6 wrong answers against 3 in the session's own terms and 4 against 4 paraphrased. A two-line tool description and one sentence did the work of the whole skill here, on questions that are all about past work.

| Measure | Result |
| --- | --- |
| Own terms: skill | 116.5 of 139 (3 wrong) |
| Own terms: MCP tools | 121.5 of 139 (6 wrong; better on 16, worse on 8, p = 0.15) |
| Paraphrased: skill | 114.0 of 139 (4 wrong) |
| Paraphrased: MCP tools | 116.0 of 139 (4 wrong; better on 18, worse on 17) |
| New tokens, MCP against skill | 2.70 M against 2.70 M; 2.97 M against 3.11 M (own terms; paraphrased) |
| Cost of 139 answers, MCP against skill | $12.01 against $12.21; $13.47 against $14.19 |
| Median time per question | 5 to 6 s against 7 s |
| Questions on which the agent searched | 125 and 129 of 139 against 120 and 131 |
| Commands or calls refused by permissions | 2 and 4 against 12 and 13 |

Measured 2026-11-13; check-in a9ff52ecda29; good until 2027-05-12.

- corpus: the second shipyard corpus: 209 sessions, 139 questions, each asked plainly in the session's own terms and paraphrased
- arms: the skill: ctx as installed, with its skill, the session-start note and the ctx command; MCP: `ctx mcp` registered as a server with its two tools and a one-sentence note, no skill and no ctx command
- models: Claude Sonnet answers; each wording graded blind in one pass over both arms

```sh
eval/skill_eval.py --bank BANK run --set all --ask plain --cond H,M && eval/skill_eval.py grade RUNS, once per wording
```

[Result file](../bench/results/shipyard2-mcp.json)

### 209 sessions: do agents answer better with vector search?

Neural embeddings find the right session for a reworded question three to four times as often as keywords do. This asks whether an agent then answers better, in three ways of using them.

- **Compared with:** ctx as installed, keyword search: 115.0 of 139 in the session's own terms, 112.5 paraphrased
- **Bar:** a difference counts only if a sign test on the paired questions gives p below 0.05 (set in bench/head-to-head.md), with no more wrong answers. **Failed.**
- **What it means:** No. None of the three vector arms differs from keyword search on answers, in either wording, and two of them give more wrong answers. An agent does not stop at one search: with keywords it rewords and tries again, and ends where a single good vector search would have put it, at the same cost. Injection made agents search less (79 and 107 of 139 against 120 and 131) and say they did not know less often, but be wrong more often. ctx does not use embeddings for session search. The test has limits: every question has a findable answer, the corpus is 209 sessions, and one model answered.

| Measure | Result |
| --- | --- |
| Keywords (ctx as installed) | 115.0 and 112.5 of 139 (own terms and paraphrased; 2 and 3 wrong) |
| Vectors | 110.5 and 114.5 (better 13 worse 21, p = 0.23; better 15 worse 12, p = 0.70; 5 and 7 wrong) |
| Vectors first, skill reworded | 115.0 and 113.5 (better 13 worse 12; better 19 worse 19; 4 and 4 wrong) |
| Injection of the five nearest turns | 115.5 and 113.5 (better 18 worse 18; better 22 worse 22; 8 and 7 wrong) |
| Cost of 139 answers, every arm | $12 in own terms, $13.50 to $14.20 paraphrased |
| Searches per question, median | 2 to 3 in every search arm; 1 to 2 with injection |

Measured 2026-11-13; check-in 6abc4db74538; good until 2027-05-12.

- corpus: the second shipyard corpus: 209 sessions, 139 questions, each asked plainly in the session's own terms and paraphrased
- arms: keywords: ctx as installed. Vectors: `ctx search` returns the nearest turns by meaning. Vectors first: the nearest turns, then keyword matches, with the skill reworded to invite full questions. Injection: ctx as installed, plus the five turns nearest the prompt added to it before the agent starts
- stand-in: the vector arms are not in ctx; a wrapper answered search from vectors made by a hosted model, on this public corpus only
- models: Claude Sonnet answers; each wording graded blind in one pass over every arm

```sh
eval/skill_eval.py with a stand-in for `ctx search` (and, for one arm, `ctx inject`) backed by Voyage-code-4 vectors; all arms graded together, once per wording
```

[Result file](../bench/results/shipyard2-vector-answers.json)

### 209 sessions: what gets an agent to look in the archive

ctx only helps if the agent looks. This measures how much each way of prompting it to look is worth, from saying nothing to the note ctx gives at session start.

- **Compared with:** an agent told nothing: 22.5 of 139, and it said it did not know on 99 questions
- **Bar:** a difference counts only if a sign test on the paired questions gives p below 0.05 (set in bench/head-to-head.md). **Passed.**
- **What it means:** Telling the agent at the start is what matters: the skill and note take the score from 22.5 to about 117. An agent told nothing makes two tool calls, finds nothing in the repository and gives up. Turning its first search back once with the note recovers most of that, 85.5, and where it then searched ctx it scored 79 of 90; it cannot help in the 39 runs where the agent never searched at all. Adding lines after a search is worth little, 30.0, because it waits for a rare word and fired in 30 of 139 runs. With the note already in place the hint changed nothing (117.0 against 117.5; 111.5 against 113.0 paraphrased). So `ctx gate` exists as a fallback for sessions the note did not reach, and is off unless installed.

| Measure | Result |
| --- | --- |
| Told nothing | 22.5 of 139 (99 did not know; searched ctx on 1) |
| Hint after a search | 30.0 (better on 18, worse on 6 than told nothing, p = 0.02; searched ctx on 10) |
| Gate: first search turned back once | 85.5 (better on 73, worse on 4, p below 0.0001; searched ctx on 90; 3 wrong) |
| As installed: skill and note | 118.5 (searched ctx on 120; 2 wrong) |
| As installed plus the hint | 117.0 against 117.5 (own terms; 111.5 against 113.0 paraphrased; the hint fired 14 times in 278 runs) |
| Gate against as installed | better on 8, worse on 45 |
| Cost of 139 answers | $10 told nothing, $11.25 gate, $12.21 as installed |
| What the gate costs where no history is needed | one more tool call, 1.4 s and 0.6 cents, once a session (60 questions about a repository's own documents, each a fresh session without the note: score 46.0 against 44.5 without the gate, new tokens up 3.5%; 3 of 60 went on to search ctx) |
| Time the gate adds to a search or shell command | about 5 ms (on a 1.3 GB archive; see the hooks result) |

Measured 2026-11-13; check-in 6d76fed1687c; good until 2027-05-12.

- corpus: the second shipyard corpus: 209 sessions, 139 questions in the session's own terms, each about past work
- arms: told nothing: the repository and ordinary tools, with ctx on the PATH but no skill and no note. Hint: the same, and after each search up to three turns from past sessions that share its rare words are added. Gate: the same, and the first search is turned back once with the archive note. As installed: the skill and the session-start note. As installed plus the hint.
- stand-ins: the hint was a script outside ctx; the gate was a script of the same behaviour as `ctx gate`
- models: Claude Sonnet answers; arms graded blind in one pass
- overhead: the gate's cost was measured with `ctx gate` itself on 60 questions about a private repository's documents, which need nothing from past sessions

```sh
eval/skill_eval.py --bank BANK run --set all --ask plain --cond A,Q,G,H,P with SKILL_EVAL_POSTTOOL and SKILL_EVAL_PRETOOL set to the hook commands
```

[Result file](../bench/results/shipyard2-reach.json)

### Answering questions about past work

Agents answer questions whose answers exist only in past sessions. Both conditions have ctx and its skill; one also gets the one-line note that the session-start hook adds.

- **Compared with:** the same agent with ctx and its skill but without the session-start note
- **Bar:** score no lower, no more wrong answers, tokens up at most 15%. **Passed.**
- **What it means:** Telling the agent at session start that an archive exists is worth about 7 questions in 90 and costs no extra tokens. The difference is borderline by a sign test (p = 0.052), so it is kept as likely but not proven.

| Measure | Result |
| --- | --- |
| Score with the session-start note | 73.5 of 90 |
| Score with the skill alone | 66.5 of 90 |
| Questions where the note did better | 16 (worse on 6; sign test p = 0.052) |
| New tokens with the note | 7% fewer |

Measured 2026-11-10; good until 2027-02-08.

- questions: 90, written from real sessions in 10 projects and reviewed against the code so that only session history answers them
- source: the author's own session archive; only counts leave it
- answering model: Claude Sonnet, a fresh process per question
- grading model: Claude Opus, blind, both conditions in one shuffled pass

```sh
eval/skill_eval.py run --set all --cond C,H && eval/skill_eval.py grade RUN
```

[Result file](../bench/results/skill-eval.json)

### Reaching for the archive unprompted

Whether rewording the skill's trigger description around agent situations ("before asking the user", "after a compaction") makes agents search more often. It did not, so the wording was left alone.

- **Compared with:** the same skill with its existing trigger wording
- **Bar:** at least 15 points more questions searched. **Failed.**
- **What it means:** Rewording the triggers made no real difference (one question in 23), so the wording was not changed. Fresh agents already search about four times in five without being told.

| Measure | Result |
| --- | --- |
| Searched the archive, existing wording | 18 of 23 |
| Searched the archive, reworded triggers | 19 of 23 |

Measured 2026-11-11; good until 2027-02-09.

- questions: 23 held out, asked plainly with no hint that they are about past work
- source: the author's own session archive; only counts leave it
- answering model: Claude Sonnet

```sh
eval/skill_eval.py run --set holdout --ask plain --cond C [--skill OLD.md]
```

[Result file](../bench/results/reach.json)

### A reminder when a prompt refers to earlier work

ctx recall adds one line telling the agent to search first. Agents already searched every time, so the hook is not installed by default.

- **Compared with:** the same agent without the reminder
- **Bar:** at least 60% searched with it, and more than without. **Failed.**
- **What it means:** The reminder changed nothing because agents already searched every time. The hook exists but is off by default. This test cannot show what happens deep in a long session, where the reminder might matter more.

| Measure | Result |
| --- | --- |
| Searched the archive, with the reminder | 13 of 13 |
| Searched the archive, without it | 13 of 13 |

Measured 2026-11-11; good until 2027-02-09.

- questions: 13 whose wording triggers the reminder ("do you remember", "last time", "didn't we")
- source: the author's own session archive; only counts leave it
- answering model: Claude Sonnet

```sh
eval/skill_eval.py run --set all --only IDS --ask plain --cond C,R
```

[Result file](../bench/results/recall-line.json)

### Do agents work the docs tickets they are offered, and correctly? (before and after the offer change)

Same benchmark run twice: v1 with the three-ticket offer, v2 with a one-line offer that says to claim and a done that is refused while the passages still disagree. v2 fixed claims, prods and closed-without-fix, and the offer costs fewer tokens, but agents still almost never take up docs tickets unless the user asks.

- **Bar:** half of offer sessions close a ticket; 9 in 10 closures right and no real problem dropped; task no worse on paired runs; prods acknowledged within 2 tool calls every time. **Failed.**

| Measure | Result |
| --- | --- |
| Sessions with the offer that closed a ticket | v1 3 of 36, v2 1 of 36 (bar 18 of 36) |
| Closures judged correct | v1 44 of 48, v2 34 of 36 (most from the arm where the user asked for two tickets) |
| Real problems closed without a fix | v1 3, v2 1 (bar 0; v2: 0 marked done without an edit (done refused 4 times), 1 dropped wrongly) |
| Fixes judged wrong | v1 1, v2 1 |
| User task score, offer against none | v1 9.44 against 9.42, v2 9.44 against 9.44 (sign test p = 1 both) |
| Tokens per session, none against offer | v1 225k against 424k, v2 207k against 314k (+88% before, +52% after) |
| Prods delivered | v1 4 of 9, v2 9 of 9 (v1 sessions that were not told to claim never claimed, so 5 prods could not be delivered) |
| Prods acknowledged within 2 tool calls | v1 2 of 4 delivered, v2 4 of 9 (v2: 8 of 9 acknowledged at some point) |
| Cost per closed ticket, asked arm | about $0.45 both (as Claude Code reports it for DeepSeek, not DeepSeek's own price) |
| dagnats #1019 and #1023 fixes judged correct | 20 of 20 (v1 only) |

Measured 2026-11-18; good until 2027-02-16.

- repository: dagnats at 4b762048 (just before #1019), one fresh history-free copy per session
- tickets: 82 confirmed conflict rows from the 2026-11-16 eval copy, filed by ctx itself: 65 open docs tickets, offered order shuffled per task
- subject: DeepSeek V4.1 Flash in Claude Code, headless, sandboxed to the copy, with SessionStart ctx ticket offer and PostToolUse ctx hook post
- tasks: 12 ordinary dagnats tasks (4 planted bugs, 4 add-a-test, 4 code questions), 3 repeats, offer against no tickets
- extra arms: 13 sessions where the user also asks for two docs tickets to be worked, 4 more that also ask for a claim (for prods)
- judges: Claude Opus with Read/Grep/Glob on the code for each closure; Claude Sonnet, blind, for the user's task
- builds: v1 ctx before 9d509af1; v2 trunk after landing 9d509af1, every scratch archive rebuilt with it

```sh
DOCBENCH_V=-v2 ~/.ctx/eval/docbench/run.py run && judge.py tasks && judge.py closures; aggregate.py -v2
```

[Result file](../bench/results/docs-tickets.json)

## Rules

### Finding standing instructions in what a person types

A classifier proposes rules from a person's own turns; only the person accepts one. Matching cue words such as "always" and "never" is the baseline.

- **Compared with:** matching cue words such as "always" and "never"
- **Bar:** none; this result describes and was not a test.
- **What it means:** A small model finds about five in six standing instructions; cue words find one in six. About a quarter of what it proposes is not a rule, which is why a person accepts or rejects each proposal.

| Measure | Result |
| --- | --- |
| Claude Haiku | 84% recall, 76% precision |
| DeepSeek | 80% recall, 60% precision |
| Cue words | 17% recall |

Measured 2026-11-10; good until 2027-02-08.

- sample: 1,000 typed turns, each labelled by the person as a standing instruction or not
- source: the author's own session archive; only counts leave it

```sh
eval/rules_bench.py --classify "CMD"
```

[Result file](../bench/results/rules-classifier.json)

### Flagging rules that have gone stale

A judge reads a rule beside the person's recent turns and may flag it only with their own words as evidence. Most stale rules are never contradicted in conversation, so recall is low by design; precision is what matters.

- **Compared with:** the person's own labels of which rules were stale
- **Bar:** no rule that is still true flagged. **Passed.**
- **What it means:** The stronger model never flagged a rule that was still true, so it is the one ctx uses. It finds only a few of the stale rules, because most are never contradicted in conversation; a monthly review covers the rest.

| Measure | Result |
| --- | --- |
| Claude Sonnet | 3 flagged, 3 truly stale |
| Claude Haiku | 9 flagged, 6 truly stale |

Measured 2026-11-10; good until 2027-02-08.

- sample: 42 rules the person labelled as still true or stale
- source: the author's own session archive; only counts leave it
- evidence rule: a flag counts only with a quote found word for word in one of the person's turns

```sh
ctx rules judge-with CMD && ctx rules judge
```

[Result file](../bench/results/rules-judge.json)

### Which kinds of rule go stale

Whether rules should fade by age or by kind. Fading by age quieted about a quarter of rules that were still true, so ctx fades only status notes, 30 days after their file was last written.

- **Compared with:** fading every rule by age
- **Bar:** none; this result describes and was not a test.
- **What it means:** Status notes go stale within weeks and rules in a person's own words rarely do, so ctx fades by kind. Fading by age would have silenced about a quarter of rules that were still true.

| Measure | Result |
| --- | --- |
| Stale, rules in the person's own words | 12% |
| Stale, corrections | 44% |
| Stale, status notes | 83% |

Measured 2026-11-10; good until 2027-02-08.

- sample: 42 labelled rules of three kinds
- source: the author's own session archive; only counts leave it

```sh
bench/rules/decay.py
```

[Result file](../bench/results/rules-decay.json)

### Finding stale memory notes

Whether stale notes can be found by checking them against the sessions, the verification step of the article's dreaming pass, or by noticing that a project has gone quiet.

- **Compared with:** the person's labels
- **Bar:** no true note flagged, and at least a quarter of stale notes caught. **Failed.**
- **What it means:** Notes rarely go stale because a later session contradicts them; they go stale because the work stops, which no transcript says. Silence catches most of those for nothing, so ctx fades notes of silent projects. It misses the bar on true notes, but a faded note returns with its project's next session.

| Measure | Result |
| --- | --- |
| Judge: stale caught, true flagged | 1 of 29, 4 of 44 |
| Silent project: stale caught, true faded | 18 of 29, 3 of 44 (every catch was in a project with no session since the archive began) |
| Stale notes in active projects caught by either | 0 of 11 |
| Applied to the live archive | 109 more notes faded (on the labels: 12 stale, 1 true; 8 stale and 10 true were already faded by the status-note rule) |

Measured 2026-11-17; good until 2027-02-15.

- sample: 80 memory notes agents wrote, labelled by the person: 44 still true, 29 stale, 7 unsure (left out)
- source: the author's own session archive; only counts leave it
- judge: Claude Sonnet reads each note beside up to 14 turns from its project and may flag it only with a quote found word for word
- silence: no model: a note fades while its project has had no session for 90 days of the archive's own time

[Result file](../bench/results/note-staleness.json)

### Duplicate memory notes

Whether merging duplicate notes, one step of the article's dreaming pass, has anything to do.

- **Bar:** none; this result describes and was not a test.
- **What it means:** Agents rarely write the same note twice, so ctx does not merge notes.

| Measure | Result |
| --- | --- |
| Near-duplicate pairs by text | 1 |
| Pairs by description, at 30% and 50% word overlap | 19 and 2 |

Measured 2026-11-17; good until 2027-02-15.

- sample: 544 memory notes on disk in 61 project folders
- method: no model: overlap of five-character sequences in note text, and of words in each note's one-line description

[Result file](../bench/results/note-duplicates.json)

### Instructions said more than once

Whether a proposed rule the person said again in another session can be served before they review it, and for how long.

- **Compared with:** waiting for the person to review every proposal
- **Bar:** none; this result describes and was not a test.
- **What it means:** A repeat means an instruction is true now, not true forever: 5 of the 6 rejected ones had been repeated, all months earlier. So ctx serves a repeated proposal as a tentative rule that lapses 30 days after it was last said, and only an accepted one is kept.

| Measure | Result |
| --- | --- |
| Open proposals said again in another session | 47 of 84 |
| Rejected proposals said again | 5 of 6 (all last said more than 30 days ago) |
| Accepted proposals said again | 0 of 16 |
| Repeats last said within 30 days | 40, none rejected |

Measured 2026-11-17; good until 2027-02-15.

- source: the author's own session archive; only counts leave it
- method: Claude Haiku judged meaning, not wording, against the 10 closest turns by word search in other sessions

[Result file](../bench/results/rule-repeats.json)

### A model judging rule proposals for the person

Whether a model can decide rule proposals on the person's behalf, since in practice nobody reviews the queue: 84 proposals were waiting.

- **Compared with:** the person's labels
- **Bar:** at least 90% of served rules kept. **Failed.**
- **What it means:** Automatic adding stays imperfect, so ctx's automatic judge leans toward deleting: most proposals it dismisses, often as already covered, and every decision, kept or dismissed, is shown at session start, in ctx rules activity and on the decisions page, and reversible with ctx rules undo.

| Measure | Result |
| --- | --- |
| Tentative rules as built, kept by the person | 38 of 56 (68%) (served on repeats alone, with no model deciding) |
| Haiku, no context: served rules the person keeps | 75% |
| Sonnet, no context: served rules the person keeps | 70% |
| Opus with global instructions and project rules: agrees with the person | 26 of 56 |
| Opus with context: served, and kept by the person | 16 served, 12 kept (75%) |
| Opus with context: dismissed as already covered, though the person called them true | 19 |

Measured 2026-11-18; good until 2027-02-16.

- sample: 56 rule proposals from the author's archive, each labelled by the person as one they would keep or not
- source: the author's own session archive; only counts leave it
- judges: Haiku and Sonnet with the proposal alone; Opus also given the person's global instructions and the project's rules in force
- verdicts: serve, covered (already said by a rule or the global instructions), setup (about one session or period) or not

[Result file](../bench/results/rule-judge-exam.json)

## Records

### Holding back a question the archive may answer

A hook that stopped an agent's question once when the person seemed to have answered it before. Most questions agents ask are new decisions, so the hook was removed.

- **Compared with:** the answer the person actually gave each time
- **Bar:** at least 60% holding the answer and at most 10% conflicting. **Failed.**
- **What it means:** The idea failed clearly. Three in four firings were irrelevant and one in twelve pointed at a conflicting answer, so the hook was removed before it shipped.

| Measure | Result |
| --- | --- |
| Questions it would have held back | 18% (133 firings) |
| Firings where the earlier turns held the answer then given | 16% |
| Firings where they held a conflicting answer | 8% |
| Firings that were irrelevant | 76% |

Measured 2026-11-11; good until 2027-02-09.

- method: every question agents had really asked was replayed as of the moment it was asked, and a judge compared the earlier turns it found with the answer the person then gave
- source: the author's own session archive; only counts leave it
- judge: Claude Sonnet

[Result file](../bench/results/ask-replay.json)

### Matching answers to the questions agents asked

ctx reads each question an agent asked and the person's answer from the archived turns. An answer must belong to exactly one question, including when it arrived after midnight or the session was cut off first.

- **Compared with:** a correct record, in which each answer belongs to exactly one question
- **Bar:** no answer shared between questions. **Passed.**
- **What it means:** The record of questions and answers is consistent on a real archive. This checks that answers are attached to the right question, not that they were read correctly word for word.

| Measure | Result |
| --- | --- |
| Answers credited to more than one question | 0 |
| Questions left without a status | 0 |

Measured 2026-11-11; good until 2027-02-09.

- sample: more than 700 recorded questions
- source: the author's own session archive; only counts leave it

```sh
ctx decisions --all
```

[Result file](../bench/results/decisions.json)

### Reading reviewer reports into the review ledger

Whether the hourly scan reads what reviewers returned correctly enough to count first-review yield and rounds per change, and what it costs the scan.

- **Compared with:** the hand check, and the counts written into the rewritten reports
- **Bar:** verdicts match on at least 48 of 50 real reports not used to write the rule; blocking counts exact on at least 19 of 20 reports in the line format; the hourly scan grows by no more than 5%; the three headline shares each within 10 points of the hand-labelled set. **Passed.**
- **What it means:** All four bars pass. Verdicts are now read from where a report gives them rather than from its first verdict word, and held up on 50 fresh reports and on the cases that broke the first rule. None of the reports on record has the review line, so the streak and rounds per change rest on verdict words until reviewers write it.

| Measure | Result |
| --- | --- |
| Verdicts matching a hand check, fresh reports | 50 of 50 (95% Wilson lower bound 93%) (29 ask for changes, 11 approve with nits, 10 approve; the earlier check's 49 of 50 is kept under conditions, with why it overstated) |
| Reports missed among rounds that mention a verdict word | 0 of 25 (2 of the 25 are reviews that give their verdict in other words ("sound with changes", "no confirmed blockers"); the rest are not reviews) |
| Hand-written verdict cases | 29 of 29 (7 non-reports read as none; 22 reports read right, 7 of them reworded from real reports whose first and last verdict words differ) |
| Blocking counts exact on reports in the line format | 20 of 20 (31 blocking and 73 nit lines; verdict, round and nit count also exact on all 20) |
| Hourly scan time, the ledger's share | 1.0% to 1.3% (0.10 to 0.14 s of 8.0 to 10.6 s scans; the first read of the whole history took 27.0 s, once, inside one scan's 60 s allowance) |
| Reports read in full on the archive | 0 of 1,782 (no reviewer writes the review line yet; every report counts by its verdict) |
| First reviews on the archive | 964: 6.1% approve, 28.9% with nits, 64.9% ask for changes (the first round's rule found 1,006: 7.5%, 29.6% and 62.9%; the proposal's parse found 6.5%, 30% and 64% of 906) |
| The proposal's three headline shares against a hand-labelled set | behaviour or security 66% (95% Wilson 56 to 75) against 68%; style 2% (0.6 to 7) against 2.6%; lint-catchable 3% (1 to 8.5) against 3.3% (100 findings of the proposal's 762, hand-labelled, seed 20261203, stratified by project. The labeller had seen the model labels of one batch before sampling, so those labels are not fully blind. Whether a finding is real: real 34%, likely 52%, speculative 14%) |

Measured 2026-12-03; check-in 9d47b52d3b1e; good until 2027-03-03.

- build: ctx at check-in 9d47b52d3b1e on the review-ledger branch, run against copies of the live archive made with sqlite3 .backup; the live archive was never opened by it
- archive: the scan read every Claude Code subagent transcript on the machine, scratch folders under /private/tmp left out: 1,782 reports from 29 projects, 11 June to 3 December 2026
- verdicts: 50 reports drawn at random (seed 20261204) from the 1,527 whose reviewers were in neither earlier sample nor among the 50 reports whose first and last verdict words differ, which the rule was tuned on. The implementer, not the person, read each report's whole final message and judged its verdict; the parsed verdict was printed after the message, so the check was not blind. A report giving several verdicts for several changes was judged by the gravest. Separately, 25 rounds drawn at random (seed 20261205) from the 195 whose final message mentions approve or request changes but that the parser did not read as reports were read whole, to find reports it missed
- blocking counts: 20 real reports from that sample, 14 asking for changes and 6 approving with nits, rewritten by adding a review line and one finding line per finding the reviewer raised, labelled as the reviewer labelled it. The lines are written six ways: plain, in a code fence, as bullets, numbered, in backticks, and with bold labels; 12 of the 104 paths carry a line range and 2 none. The fixtures and the parser have the same author; the parser learned numbered lists and bold labels while the fixtures were being written, before this run. Rerun on 9d47b52d3b1e: the first build of this round read the fenced lines as code and lost 4 of the 20, which the fix and a test now cover
- scan time: a build of 9d47b52d3b1e that times the ledger's part of ctx scan, run 5 times on fresh copies of an archive whose archive and ledger were last scanned about 35 minutes earlier; the share is the ledger's time over the rest of the scan
- bars: taken from the approved proposal and the brief before any run; this file was written after the verdict check and before the other runs
- labels: a separate pass labelled 100 findings drawn from the proposal's 762 by hand, with category, the cheapest check that could catch it, and whether it is real
- fixtures: 29 single-round reports in test/run.sh, written for this round and not taken from the reviewer's 18: negation, a quoted rubric, code spans and blocks, several verdicts, lower and title case, hyphens, Verdict lines, conditions, lists of choices, non-reports; 7 of them reworded from real reports whose first and last verdict words differ
- earlier verdict check: the first round found 49 of 50 with a rule that took the first verdict word. That overstated it: the 50 were drawn only from what the parser had read as reports, so a report it missed or a non-report it counted could not show up as a miss; the check read each report's opening and its lines naming a verdict, not the whole message; and the reports the rule gets wrong are about 3% of the archive (50 of 1,798 have differing first and last verdict words), so 50 draws expect one or two. The reviewer's 18 hand-written reports, aimed at those cases, found 7 read right

```sh
make ctx && sqlite3 ~/.ctx/ctx.sqlite ".backup COPY" && CTX_DB=COPY ./ctx scan && CTX_DB=COPY ./ctx review; the hand check reads each sampled report's final message from its transcript
```

[Result file](../bench/results/review-ledger.json)

### Spend lost to rebuilds, long-lived subagents and large contexts

Whether ctx usage waste reproduces a hand count of how much spend went to cache rebuilds, long-lived subagents and large contexts, and what the report and the doctor line cost.

- **Compared with:** the hand-computed figures in the brief, and a separate count of the same rows
- **Bar:** every figure within 3% of the hand figure or each difference explained; ctx usage waste --days 14 under 2 seconds, median of 5; under 50 ms added to ctx doctor. **Passed.**
- **What it means:** All three bars pass. The rebuild gap to the hand count was the hand query's own definition, subagent writes with no gap condition, not the report's: on the report's rule, which knows the 5-minute and 1-hour cache lifetimes, the rebuild is $3,488. Long-lived is 0.3 points past 3% on Claude Code alone and is put down to the hand query's extra partial day, which the brief names; that is an inference, not a rerun of the hand query. Total, long-lived and union are higher in the report because it counts pic as ctx usage does.

| Measure | Result |
| --- | --- |
| Total spend in the window | $13,153 over all harnesses; $11,735 Claude Code only (the hand figure, about $11,800, is Claude Code only: 0.6% under it. pic's $1,411 and Codex's $7 are in the report because ctx usage counts them) |
| Rebuild | $3,488 (26.5% of all spend; 29.7% of Claude Code's) (the hand figure, about $3,070, counted every Claude Code subagent response that wrote 100,000 or more tokens with no gap condition: $3,004 over this window and archive, 2% under it, and the difference is the partial day. The report's $3,488 is $2,965 of subagent writes to the 5-minute cache that came after 5 minutes or more (1,915 responses; every subagent rebuild in the window is a 5-minute write) and $523 of main-session writes to the 1-hour cache that came after an hour or more (233 responses). A 1-hour write after 20 minutes, and 100,000 split across the two tiers, are not counted) |
| Long-lived subagent | $4,670 over all harnesses (35.5%); $3,821 Claude Code only (32.6%) (3.3% under the hand figure of about $3,950 on Claude Code alone, just past the bar. The brief says the hand query took in up to one extra partial day: a window starting 11-19 00:00 instead of 22:00 gives $4,088, so the hand window lies between; pic's long subagent sessions, $849, are the rest of the difference to the all-harness figure) |
| Large context | $5,004 (38.0% of all spend; 42.6% of Claude Code's) (2.8% under the hand figure of about $5,150, within the bar; pic and Codex have no response over 400,000 tokens) |
| Union of the three | $7,924 over all harnesses (60.2%); $7,075 Claude Code only (60.3%) (1.1% over the hand figure of about $7,000 on Claude Code alone, within the bar) |
| Agreement with a separate count | exact to the dollar on every figure (the SQL and the script agree on 113,005 and on 104,704 responses, with the 5-minute and 1-hour rule) |
| ctx usage waste --days 14 on the archive copy | median 479 ms of 5 runs (424 to 855 ms; the first run, with a cold cache, 855 ms) (the first version of the query took 4.2 s: the rebuild test ran again for each of the five sums that use it, until the window and the rebuild ids were computed once; the previous response is found with a window function over the sessions that wrote that much at all, not per response) |
| Added to ctx doctor | 0.0 ms (5.7 ms with the line, 5.8 ms without, median of 15) (computed inside doctor, the same figure took 160 ms; it is now worked out by the hourly scan) |

Measured 2026-12-04; check-in 272774e4686a; good until 2027-03-04.

- build: ctx at check-in 272774e4686a on the usage-waste branch, run only against a copy of the live archive made with sqlite3 .backup; the live archive was never opened by it
- archive: a fresh copy of the archive taken 4 December after the first run: 113,005 responses in the window (14 days to 3 December 22:00 UTC): 104,704 from Claude Code, 7,987 from pic and 314 from Codex
- hand figures: the brief's hand-computed numbers for the same window: total about $11,800, rebuild about $3,070 (26%), long-lived about $3,950 (33%), large about $5,150 (44%), union about $7,000. The brief's author has since said the hand rebuild counted every subagent response (non-empty parent) that wrote 100,000 or more tokens to the cache, with no gap condition, and left out main sessions
- bars: set in the brief before any run: each figure within 3% of the hand figure or every difference explained; under 2 seconds for --days 14 on the archive copy, median of 5; under 50 ms added to ctx doctor
- definitions: a rebuild writes 100,000 or more tokens to the cache after the cache has expired: write_5m of 100,000 or more when the same session's previous response, whenever it was, is 5 minutes or more earlier, or write_1h of 100,000 or more when it is an hour or more earlier; a long-lived subagent response is any response in a session with a parent that has 200 or more responses up to the window's end; a large context response has input plus both cache writes plus cache read over 400,000. Times are compared as the ISO strings in the at column. The first build counted 100,000 across both tiers after 5 minutes whichever tier, and found $3,538; the rule above replaced it after the brief's author found the hand query's rebuild was a different thing. A window is of whole seconds at both edges, so a stored time with milliseconds is counted in its second
- doctor: the line reads a figure the hourly scan keeps in ctx_meta, so doctor does no query of the usage table; the scan's own cost for it is one query of about 0.1 s
- hand check: the three kinds were also counted by a separate script that walks each session's responses in order; it matched the SQL to the dollar on the all-harness window and on the Claude Code only window

```sh
make ctx && sqlite3 ~/.ctx/ctx.sqlite ".backup COPY" && CTX_DB=COPY CTX_NOW=2026-12-03T22:00:00Z ./ctx usage waste --days 14 (five runs, median); CTX_DB=COPY ./ctx doctor with the line on and off (fifteen runs each); the independent recount is a Python script that reads the same rows and applies the three definitions one response at a time
```

[Result file](../bench/results/usage-waste.json)

## Speed

### Hooks and commands on a real archive

How long an agent session waits for ctx. Hooks run on every session start, compaction and subagent start, so they are held to a 3-second limit and should take a small fraction of it.

- **Compared with:** the 3-second limit Claude Code gives a hook, and the 1-second bar set here
- **Bar:** every hook's slowest run under 1,000 ms. **Passed.**
- **What it means:** Every hook takes 4 to 30 ms at the median and none came near the bar; the slowest single run was the compaction brief at 62 ms. The brief used to take 0.4 to 1.2 s on its first run: to find the last landing the person reported it read the text of every typed turn in the archive. It now finds the session's own documents first and reads only their turns. The gate adds about 5 ms to a search or shell command, most of which is the cost of starting a process. The two listing commands are typed by a person, not run by a hook, and are slower.

| Measure | Result |
| --- | --- |
| Session start: rules and archive note | 5 ms (slowest 6 ms) |
| Session start: open tickets | 5 ms (slowest 6 ms) |
| After a compaction: the brief | 29 ms (slowest 62 ms) |
| Subagent start: archive note | 6 ms (slowest 6 ms) |
| Prompt submitted: recall check | 4 ms (slowest 4 ms) |
| Before a search: the gate, session told | 5 ms (slowest 5 ms) |
| Before a command that is not a search: the gate | 5 ms (slowest 5 ms) |
| Status line | 6 ms (slowest 7 ms) |
| Search, two words | 85 ms (slowest 223 ms) |
| Read a turn with its neighbours | 5 ms (slowest 11 ms) |
| List decisions | 278 ms (slowest 1190 ms) |
| List published pages | 334 ms (slowest 622 ms) |

Measured 2026-11-15; check-in eb38a24c3045; good until 2027-02-13.

- archive: 1.3 GB, about 490,000 turns
- machine: 14 cores, load average 9 while measuring
- runs: 7 each; the median is reported

```sh
bench/speed.py --runs 7
```

[Result file](../bench/results/speed-quiet.json)

### Hooks and commands on a real archive, machine heavily loaded

How long an agent session waits for ctx. Hooks run on every session start, compaction and subagent start, so they are held to a 3-second limit and should take a small fraction of it.

- **Compared with:** the 3-second limit Claude Code gives a hook, and the 1-second bar set here
- **Bar:** every hook's slowest run under 1,000 ms. **Failed.**
- **What it means:** At the median every hook takes under 50 ms even with the machine running at three times its capacity. The run failed its bar because the first compaction brief took 1.2 s. A second run on a quiet machine gave the same first-run figure, so that cost belongs to the brief and not to the load.

| Measure | Result |
| --- | --- |
| Session start: rules and archive note | 17 ms (slowest 41 ms) |
| Session start: open tickets | 16 ms (slowest 25 ms) |
| After a compaction: the brief | 48 ms (slowest 1234 ms) |
| Subagent start: archive note | 10 ms (slowest 12 ms) |
| Prompt submitted: recall check | 8 ms (slowest 9 ms) |
| Status line | 9 ms (slowest 21 ms) |
| Search, two words | 148 ms (slowest 491 ms) |
| Read a turn with its neighbours | 12 ms (slowest 22 ms) |
| List decisions | 443 ms (slowest 6318 ms) |
| List published pages | 552 ms (slowest 1631 ms) |

Measured 2026-11-11; check-in 3b1415efd3e0; good until 2027-02-09.

- archive: 1.3 GB, about 470,000 turns
- machine: 14 cores, load average 45 while measuring
- runs: 7 each; the median is reported

```sh
bench/speed.py --runs 7
```

[Result file](../bench/results/speed.json)

### Background work

What ctx does away from the session: the hourly scan, the judge's pass over rules, and the one-off rebuild when the index format changes.

- **Compared with:** the same work before an index was added, where shown
- **Bar:** none; this result describes and was not a test.
- **What it means:** Background work costs a few seconds of processor time an hour. The rebuild is a one-off of a few minutes when the index format changes.

| Measure | Result |
| --- | --- |
| Hourly scan, processor time | about 2.5 s (20 to 32 s elapsed on a heavily loaded machine) |
| Choosing rules to judge | 0.12 s (about 140 s before an index was added) |
| One-off index rebuild | 101 to 212 s |

Measured 2026-11-11; good until 2027-02-09.

- archive: 1.3 GB, about 470,000 turns
- machine: 14 cores

```sh
time ctx scan
```

[Result file](../bench/results/background.json)

## Safety

### Fuzzing and sanitizers

Redaction must never crash, must change nothing when run twice, and must leave no secret that a rule recognizes. Every input that ever broke one of these is kept as a seed and replayed on each check.

- **Compared with:** three properties that must always hold for redaction
- **Bar:** none; this result describes and was not a test.
- **What it means:** Fuzzing found a real bug this week, in a rule that could match across a line break. It did not let a secret through. The failing input is now replayed on every check.

| Measure | Result |
| --- | --- |
| Bugs found by fuzzing this week | 1 (a token rule matched across a line break, so redacting twice differed from once; fixed) |
| Saved inputs replayed for redaction | 6 |

Measured 2026-11-11; good until 2027-02-09.

- targets: redaction, transcript extraction, wiki citations, technote parsing, usage statistics
- each check: 20 s of libFuzzer per target under AddressSanitizer and UndefinedBehaviorSanitizer, plus the whole test suite under both

```sh
make check
```

[Result file](../bench/results/fuzzing.json)
