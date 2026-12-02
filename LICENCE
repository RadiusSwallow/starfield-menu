# 🚀 Starfield Menu — Outpost Planner, Survey List & Ship Builder

Welcome to **Starfield Menu**, a companion tool built around three things every explorer in the Settled Systems eventually obsesses over: where you build, what you scan, and what you fly. 🌌

## 🏗️ Outpost Planner
Map out your resource chains before you drop a single beacon. Lay down extractors, storage, and landing pads, then see how your outposts link together across planets and systems. Stop guessing whether that helium-3 line will actually feed your fabrication needs — plan it first, build it once.

## 🔭 Survey List
Track every planet and moon you've scanned without losing your mind in the scanner UI. Keep a running list of flora, fauna, resources, and traits per world, mark what's still missing, and finally finish those survey completion rewards on purpose instead of by accident.

## 🛠️ Ship Builder
Sketch hulls, modules, and cargo layouts outside the shipyard screen. Compare reactor classes, mass, and mobility before you commit your credits, and keep your favorite builds on hand for when the next upgrade itch hits.

---

✨ Built for explorers who like their paperwork as organized as their jump routes. Fly safe out there, Captain. 🪐

## 📎 Code and configs

### 🧾 Profile

```json
{
  "repo": "starfield-menu",
  "build": "8qbd-426129",
  "channel": "community",
  "game": "Starfield",
  "overlay": {
    "hotkey": "Insert",
    "scale": 1.25,
    "opacity": 0.74,
    "tick_ms": 17
  },
  "modules": {
    "outpost_planner": {"enabled": true, "weight": 5},
    "survey_list": {"enabled": true, "weight": 8},
    "ship_builder": {"enabled": false, "weight": 8}
  },
  "local_api": "http://127.0.0.1:47156/status"
}
```

### 🐍 Loader

```python
# configs/load_profile.py  — build 8qbd-426129
import json
from pathlib import Path

PROFILE = Path("configs") / "starfield-menu.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"outpost_planner", "survey_list", "ship_builder"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Starfield community", profile.get("build", "8qbd-426129"))
    print("on:", ", ".join(turned_on) or "none")
```

### ⚙️ Local ini

```ini
; starfield-menu.ini  — do not commit local overrides
[overlay]
hotkey=Insert
scale=1.25
opacity=0.74
tick_ms=17

[safety]
read_only=true
writes_game_files=false
client_version_pin=3.19.6

[notes]
build=8qbd-426129
genre=open
```

### 📁 Layout

```text
starfield-menu/
  LICENCE.md
  configs/
    starfield-menu.json
    starfield-menu.ini
  notes/
    excc7-patch.txt
```

### 📝 Changelog

- `af12ab8` rename preset slots — Ship Builder
- `503ca2e` rename preset slots — Survey List
- `974c586` fix hotkey capture when the game is focused — Survey List
- `c1331be` fix hotkey capture when the game is focused — Ship Builder
- `daa8bc2` drop unused menu page — Ship Builder
