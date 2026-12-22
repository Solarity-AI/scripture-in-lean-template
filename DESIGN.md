<!-- SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com> -->
<!-- SPDX-License-Identifier: LicenseRef-Solarity-AI-Use -->
# Design: the shared site

The look of [quran-in-lean](https://quran-in-lean.solarityai.com), used by every repo made from this template.

| Token | Value |
| --- | --- |
| Canvas | Navy gradient `#0a1a3a` → `#0c2450` → `#0b3a4a`, never white |
| Highlight | Gold `#ffd166`: title, numbers, verse marks |
| Schools | Gold, teal `#59dac1`, sky `#96d3ff` and amber `#ffbd79` chips, in the order of `data/repo.json` |
| Headings | Newsreader 600 |
| Body | Manrope 400 to 800, 17 px (19 px from 2000 px wide) |

- Every topic, table and text is a collapsible card: closed it shows a title and a count.

- The page reads `docs/site.json`, printed by Lean, and `docs/page.json`, made from `data/claims.json`.

- Search, topic, school and order stay in the address, with a count such as "12 of 43 readings".

- Check every change at 360, 1536 and 2560 px.
