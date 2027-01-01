# CLAUDE.md

LS-MCPP: multi-robot coverage path planning (MCPP) on grid graphs with incomplete quadrants, weighted edges and
turning costs, plus a conflict-free schedule for the robots (TRO 2025, DOI 10.1109/TRO.2025.3567476). Pure Python, CPU only.

## Layout
- `benchmark/`: `MCPP` instance (`read_instance`, `randomized_mutants(ratios, seeds)`), `Plan`/`State`, `Solution`, video.
- `mcpp/`: ESTC (`estc.py`), baselines VOR, MFC, MSTC* (`planners.py`), local search (`local_search.py`, `pool.py`, `operator.py`).
- `conflict_solver/`: PBS (`high_level_planner.py`) with chaining (CHA), multi-label (MLA) and adaptive (ADA) SIPP planners.
- `turn_minimization/`: TMSTC* (added after the paper). `data/`: maps, instances, mutated instances.
- `setup.py` maps these folders to the package `lsmcpp`. Paths to `data/` are relative: run from the repository root.

## Notes
- `setup.py` lists `gurobipy`, but no module imports it; the MIP baseline of the paper is not in the code.
  `psutil` is imported by PBS but not listed.
- Coordinates in `Solution.Pi` are half cells: col = 2x + 0.5, row = 2y + 0.5. Cost = edge weights + 0.5 per 90 degree turn.
- Paper parameters: M = 1000 sqrt(|V| / k) (the square root is easily lost when copying from the PDF), S = M // 20, alpha = exp(log(0.2) / M), gamma = 0.01. The notebooks use M = 2000.
- ffmpeg is needed for the video in `demo.ipynb`.

## Docker (replication)
- `docker build -t osrr/reso1__ls-mcpp:demo .` and `docker run --rm --init osrr/reso1__ls-mcpp:demo`
- `docker/demo.py`: four planners and three deconfliction planners on one small instance, with a figure (`OUT_DIR`).
- `docker/check_plan.py`: independent checker (coverage, adjacency, cost, collisions); `docker/common.py`: glue.
