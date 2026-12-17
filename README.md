# Hardware

**Photo of the modded Quadcoptor TBA** --> as of now its just the X500 frame with slight modification on the landing gears for the using the UAV for a specific use case



## PS: This isn't the custom hardware, this is basically just the X500 with a few modification for specialized use case





# Open FOAM STUFF
---

- **Revise YOUR Fluids Mechanics course UG**
- [Boundary Layers_physics_based_analysis](https://cns.gatech.edu/~predrag/courses/PHYS-4421-04/lautrup/7.6/boundaries.pdf)
- [Open Foam GUIDE very good stuff for reference](https://raw.githubusercontent.com/OpenFOAM/OpenFOAM-dev/master/doc/Guides/OpenFOAMUserGuide-A4.pdf) (note to future self(just in case):  read only the relevant chapters in case of doubts reading everything may not always be possible matey)
- MIN REQUIRED IMPORTANT DOCS (basically the entire open foam workflow)
  - Pre-Processing documentation open foam
  - ### **NOTE_TO_SELF**: AFTER PRE-PROC use **checkMesh** and check the condition of the final system meshes; very important for setting the processing parameter downstream
  - Mesh requirements for different RAS models --> [can also follow this too to understand few things](https://www.youtube.com/watch?v=7jmS60TDBdU)
  - Utilities
  - Processing
  - Post-processing
- Most problems I use RAS/RANS family of turbulence models for my purpose
- Check CPU parallelization process as of now almost all simulation I do are serialized on CPU
- Check GPU computation process using the 3-party plugin for GPU computation (not sure if it works properly) [link](https://www.openfoam.com/news/main-news/openfoam-v2606/infrastructure)
- Need to test (AI based post proc analysis assistant)MCP servers-to-ParaView for post processing analysis to cover design suggestion that I might overlook
- [Courant-Friedricks-Lewy](https://www.simscale.com/knowledge-base/what-is-a-courant-number/)
- [specific_turbulent_dissipation_rate](specific-dissipation-rate)

## Wake Boxes General Rule For Aerodynamic sims
---

Sizing and Placement Guidelines
----

Proper wakebox sizing balances drag/downforce accuracy against total cell count and solver runtime.
- Nest multiple boxes. Use a tight, high-resolution near-wake box immediately behind the body and a larger, coarser far-wake box downstream. Stepping down by one refinement level per box prevents abrupt 8:1 cell volume jumps that cause numerical diffusion.
- Start ahead of the trailing edge. Overlap the upstream face of the wakebox with the body itself rather than starting right at the rear bumper or trailing edge. This ensures smooth cell transitions where the boundary layer separates.
- Scale by characteristic length (L). For automotive or bluff-body aerodynamics, extend the near-wake box roughly 1 to 1.5 body lengths downstream and the far-wake box 3 to 5 body lengths downstream. Make the width and height 1.2 to 1.5 times the frontal projection to contain lateral vortex expansion.
- Align with nCellsBetweenLevels. Set nCellsBetweenLevels to at least 3 or 4 in castellatedMeshControls so snappyHexMesh creates buffer layers between your wakebox levels.

## Parallelization of Simulation Runs

----
- Parallelization through CPUs
  - [tutorial_video](https://www.youtube.com/watch?v=YdYHDMygNPU) --> just do as is nothing extra it works most of the time for further optimization please check other optional params in the decomposeParDict file before Mesh decomposition
  - [use_this_goated_guide_instead_of_docs_which_is_too_minimal](https://github.com/djeada/OpenFoam-Tutorials/blob/main/notes/10_icofoam_solver_analysis.md)
  - Use AI in case you don't want to spent time tweaking this
- Parallelization through GPUs (need to check later on when I get some sidetracking time)
  - **TBA** 


## Analysis
- Listing the basic stuff to start with after any CFD analysis for things I work with (for future me)

<img width="640" height="480" alt="open_foam_pp_checklist_self" src="https://github.com/user-attachments/assets/e77fe670-e5d5-4ef9-8c4a-619b679edde7" />


- **Note** : These quantities are just for a start for the complete analysis(only required in case of critical engineering) time should be taken and quantities should analyzed through recursive sim iterations. For this current project only rough ideas are required here constrains are relaxed upto a limit 


## [Absolutely goated guide w/0 any garbage](https://github.com/djeada/OpenFoam-Tutorials/blob/main/notes/10_icofoam_solver_analysis.md)
## Use [CFD-pilot_website](https://cfdpilot.com) for further debugging of simulation setup and runs and post-processing
