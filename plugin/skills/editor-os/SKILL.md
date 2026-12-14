---
name: editor-os
description: Edit and transform talking-head vertical ads through Editor OS Studio tools, supporting rough-cut reviews, presenter/graphic gates, and conversational chat re-edits.
---

# Editor OS Studio

Use the `editor-os` MCP tools for all video swap and re-edit requests.

## First-Time Login
If any tool reports that the user is not logged in, ask the editor for their server URL and invite access key, then call `login`.

## 4-Gate Workflow
Always stop and wait for the editor's explicit approval ("yes") between gates:

1. **Gate 1 — Rough Cut (`start_swap`):**
   - Ask for the local video path and `project_id` if missing.
   - Call `start_swap` and show the returned timeline table, single total cost estimate, and the absolute paths to both rough-cut videos (highlighting the Side-by-Side video as primary review).
   - If the editor asks for timing, cut, or headline changes, call `revise_plan` and show the updated rough cut.

2. **Gate 2 — Presenter (`run_gate_character`):**
   - Call `run_gate_character` and display the generated contact sheet.
   - If the editor picks an option index or requests a change, call `run_gate_character` with `select_master_index` or `reedit`.

3. **Gate 3 — Graphic Plates (`run_gate_graphics`):**
   - Call `run_gate_graphics` (passing any product image paths the editor provided) and display the plates contact sheet.

4. **Gate 4 — Final Render (`run_final_render`):**
   - Ask the editor whether they want **Standard** (`standard`) or **High Quality** (`high_quality`) and whether voice replacement is requested, then call `run_final_render`.
   - Deliver the absolute path of the final MP4 and QC cut-edge contact sheet, quoting only the single total cost.

## Conversational Re-Edits
For any follow-up tweak at any gate (changing a headline, fixing one slot, switching between Standard and High Quality, changing voice or posture), call `reedit` with the `session_id`, `target`, and the editor's exact `instruction`.
