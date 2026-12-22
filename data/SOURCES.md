<!-- SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com> -->
<!-- SPDX-License-Identifier: LicenseRef-Solarity-AI-Use -->
# Sources

Each text is pinned: `tools/pin.py` compares its SHA-256 hash with this page and `data/SHA256SUMS`.

| File | Text | Taken from | License | SHA-256 |
| --- | --- | --- | --- | --- |
| data/text/jps1917.tsv | Psalm 117, The Holy Scriptures: A New Translation (JPS 1917) | [Sefaria](https://www.sefaria.org/Psalms.117), opened 2026-12-21 | Public domain, as marked by Sefaria | c16b2ced202e7b0c3f3bdf239b2133ac88abf7c49e91e681c8b2fcf918851333 |
| data/text/kjv.tsv | Psalm 117, King James Version | [scrollmapper/bible_databases](https://github.com/scrollmapper/bible_databases), commit 59b18c5 | Public domain in the United States; Crown letters patent apply in the United Kingdom | a8b5bb397afab958fd32cec3bb560bb98b071cad3944a4d4b45fc150e3f6a2db |

The only change: each verse is 1 line, `<book> <chapter>:<verse>`, a tab, then the verse.

Readings are our own paraphrases; each names its source and links to it in `data/readings/`.
