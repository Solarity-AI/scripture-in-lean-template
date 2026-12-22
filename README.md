<p align="center"><a href="https://solarityai.com"><img src="docs/assets/solarity-ai-logo.png" alt="Solarity AI" height="44"></a></p>

# Scripture in Lean: the template

**Live demo:** https://solarity-ai.github.io/scripture-in-lean-template/

The shared parts of every scripture repo by Solarity AI: a pinned text, cited readings side by side, and claims that Lean 4 (a proof language in which a machine checks every step) proves about them.

> ⚠ **Draft, not yet checked by scholars.** Readings are paraphrases of their sources, shown with no verdict.

## Start

```sh
git clone https://github.com/Solarity-AI/scripture-in-lean-template && cd scripture-in-lean-template && bash start.sh
```

It builds the proofs and runs every check. `bash start.sh --serve` also shows the site at http://localhost:8000. You need git, Python 3.9 or newer, and Lean ([elan](https://github.com/leanprover/elan); `start.sh` prints the install line when it is missing).

## What is proven, and what is not

<!-- claims:start -->
| Claim | Theorem | File | State |
| --- | --- | --- | --- |
| The sample text has 2 verses | `canon_verses` | [SampleLean/generated/Texts.lean](SampleLean/generated/Texts.lean) | proven |
| Every cited verse exists, every reading can be followed, and both schools are present in the topic | `topics_ok` | [SampleLean/generated/Topics.lean](SampleLean/generated/Topics.lean) | proven |
| A date taken from any of the 10 calendars here to any other and back is the same date, from the day both have begun | `Scripture.Calendar.Cal.round_trip` | [Scripture/Calendar/Basic.lean](Scripture/Calendar/Basic.lean) | proven |

| Claim | Why | State |
| --- | --- | --- |
| Which reading is right | Readings are shown side by side, with no verdict | not proven |
| That a paraphrase matches its source | Lean cannot read the source; each reading links to it and waits for a 2nd reader | not proven |
| On which evening an observed month begins | The calendars here are calculated; a sighted moon is not a calculation | not proven |

All 9 claims with their proofs: [docs/what-is-proven.md](docs/what-is-proven.md).
<!-- claims:end -->

## The rules every repo inherits

1. The text is never edited. Each file is pinned with its SHA-256 hash and its license in [data/SOURCES.md](data/SOURCES.md).

2. Lean checks the encoding, never the scripture. A difference between 2 readings is an "apparent tension".

3. No page states or implies that a religion, a prophecy or a reading is right or wrong. Every belief is attributed.

4. Readings are paraphrases of 1 to 3 sentences with a link to the source, shown side by side with no verdict.

5. The README keeps its draft line until a scholar has reviewed the repo.

6. No `sorry`, `axiom` or `native_decide`: `tools/audit.py` fails on each and prints the axioms behind every claim.

7. 1 pinned Lean version and no Mathlib (the large mathematics library).

## Make a new repo

```sh
python3 tools/new_repo.py ../my-text-in-lean my-text-in-lean MyTextLean "My Text in Lean"
```

| Step | File |
| --- | --- |
| Name the books, schools and topics | `data/repo.json` |
| Add each text, 1 verse per line, then `python3 tools/pin.py --write` | `data/text/<id>.tsv`, `data/SOURCES.md` |
| Add the readings | `data/readings/<topic>.jsonl` ([format](data/readings/README.md)) |
| Write the proofs | `<LeanName>/*.lean` |
| Name every claim, and what is not proven | `data/claims.json` |
| Generate, build and check | `bash tools/generate.sh && bash start.sh` |

The shared files are the same in every repo: `tools/check_shared.py` fails when 1 of them was changed outside this template.

## What is inside

| Part | Where |
| --- | --- |
| Verse references, readings, tensions and topics | [Scripture/Kernel](Scripture/Kernel) |
| Text dump and site data | [Scripture/Cli.lean](Scripture/Cli.lean) |
| Generators and checks | [tools](tools), run by [tools/ci.sh](tools/ci.sh) |
| The site | [docs](docs), served by GitHub Pages |

## License

Free to download and use, personally or inside your organization, under the [Solarity AI Use License](LICENSE). Selling, redistributing or publishing modified versions needs written permission from Solarity AI LLC.

The pinned texts keep their own terms, listed in [data/SOURCES.md](data/SOURCES.md).

---
Made by [Solarity AI](https://solarityai.com) · Always Better.
© 2026 Solarity AI LLC. Solarity AI™ and the Solarity AI logo are trademarks of Solarity AI LLC. Free to use under the [Solarity AI Use License](LICENSE); see [TRADEMARKS.md](TRADEMARKS.md).
