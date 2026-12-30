---
layout: page
title: "Driver Inattention Detection Software: Design and Verification (A-SPICE CL1)"
description: A project that achieved A-SPICE CL1. I handled five stages (SWE.2 to SWE.6), from design documents to testing, for software that watches the driver through an in-cabin camera
importance: 0
category: Work
company: DeltaX
---

| Period     | Aug 2026 -                                                                                                                                                                  |
| ---------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Company    | DeltaX                                                                                                                                                                      |
| Role       | Co-wrote the software architectural design (SWE.2), wrote the detailed design (SWE.3), and was responsible for unit, integration and software verification (SWE.4 to SWE.6) |
| Assessment | A-SPICE CL1 (Dec 2026)                                                                                                                                                      |
| Tech       | C, C++, Unity (C unit testing), gcov, cppcheck, MISRA C, CAN, GitHub Actions                                                                                                |

DeltaX builds AI that uses camera images to understand what is happening inside a vehicle. The software in this project watches the driver through an in-cabin camera and detects inattention.

For software that goes into a car, working well is not enough. You also have to leave evidence that it was designed and tested against its requirements. A-SPICE is the automotive industry standard for assessing that development process. I handled five of its stages, from architectural design to software verification, and the project achieved **A-SPICE CL1** in December 2026.

### What I did

- **Software architectural design (SWE.2)**: For each component, I described in the design document what it consists of, how it handles each condition, and what the threshold values are, so that the document could serve as the basis for the detailed design.
- **Detailed design (SWE.3)**: I split the components into smaller units and wrote down the functions, logic and execution order of each unit. I also built a traceability table showing which architecture item leads to which unit.
- **Verification documents (SWE.4 to SWE.6)**: For each stage I wrote a plan, a specification and a result report, and used traceability tables to link each requirement to the tests that check it.
- **Test code**: I wrote unit tests that check units one at a time, integration tests that check units connected together, and tests that check the whole software against its requirements.
- **Static verification**: I used cppcheck to inspect the code without running it, and sorted the violations of MISRA C (C coding rules for automotive software) into those to fix and those to justify in writing.
- **Product code fixes**: I fixed problems I found by comparing the design documents with the code and by running the tests.

### Hardest problem

This software uses a dedicated compute unit on the board, so its tests cannot run on a PC. I set up everything, including the unit tests, to run on the real board, and connected GitHub Actions so that the build, installation on the board, execution and result collection happen automatically.

Coverage, meaning how much of the code the tests pass through, also had to be measured on the board. Coverage data is normally saved when the program exits. I collected it by having it saved before shutdown begins and during execution as well.

### Result

**The project achieved A-SPICE CL1.** CL1 (Capability Level 1) is the rating given when an assessment confirms that the work required at each stage was actually done and that its outputs exist.

The documents and test code for all five stages, from design to verification, are in place. Tests that can be automated run on the real board through GitHub Actions, and the rest were checked by hand.
