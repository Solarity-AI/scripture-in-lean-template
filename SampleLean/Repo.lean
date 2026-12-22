/-
  SPDX-FileCopyrightText: 2026 Solarity AI LLC <https://solarityai.com>
  SPDX-License-Identifier: LicenseRef-Solarity-AI-Use
-/
import SampleLean.generated.Topics
/-! Everything the site shows. Add your own proofs as modules, import them here and
    list their result tables in `tables`. -/
namespace SampleLean
open Scripture

def repo : Repo := { canon, texts, schools, topics, tables := [] }

end SampleLean
