# Physiverse

Physiverse is a physics-first, 3D-native visual creation and world-simulation skill. It constructs objects, characters, environments, materials, and animations as 3D scenes, with geometry, simulation, lighting, and rendering treated as connected parts of one pipeline.

## Design principles

- **3D-native construction:** represent the scene as editable geometry, materials, lights, cameras, and physical entities rather than treating a flat image as the source of truth.
- **Reality before embellishment:** observed scene evidence and physical constraints are authoritative.
- **Hyperreal imagination:** the system may propose richer detail and more expressive visual results, but imaginative additions must remain distinguishable from observed facts and physically plausible.
- **Heavy hyperreal base first:** begin with a high-fidelity, compute-intensive scene build and simulation.
- **Working foundation before Gauntlet:** finish and integrate the scene, simulation, rendering, export, orchestration, and test scaffolding; rendering must work end to end.
- **Self-repair before quality iteration:** detect, diagnose, and fix engineering bugs automatically, then rerun focused and regression tests. This engineering bring-up is separate from the Gauntlet.
- **Adaptive simulation detail:** allocate resolution where it affects the result, then verify stability and convergence instead of using raw point count as a realism score.
- **Independent quality checks:** use a separate critic and reproducible tests to compare each candidate against a frozen reference.

## Design specifications

- [Dual Reality Quality Bar](docs/DUAL_REALITY_QUALITY_BAR.md) — defines scene fidelity, physics validity, constrained hyperrealism, and adaptive fine-grained simulation.
- [Gauntlet Loop](docs/GAUNTLET_LOOP.md) — defines the build, blind-critic, comparison, iteration, checkpoint, and stop workflow.

## Implementation status

These documents describe the intended design and acceptance criteria. They are specifications, not a claim that a production simulation engine, automated critic, or complete Gauntlet runtime is already implemented.
