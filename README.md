# Sockeye Workshop

This repository contains code to accompany the parallel computing and Sockeye portion of the Data4Nature workshop held at the University of British Columbia on May 20th, 2026.

* Part 1: Parallel programming in R: We will teach the basics of parallel computing and share a practical exercise to adapt your code to run in parallel.
* Part 2: Introduction to Sockeye: We will explore using the UBC Sockeye HPC (https://arc.ubc.ca/compute-storage/ubc-arc-sockeye)
* Part 3: Introduction to Digital Research Alliance of Canada: We will explore using the Digital Research Alliance of Canada resources (https://www.alliancecan.ca/en).

This workshop will be aimed at users new to high-performance computing who have R coding skills and are familiar running scripts on their own computer, but are new to or have not yet tried to run programs on an HPC.

## Repository Setup

Each demo from this workshop has its own folders which contain the R code and the job bash script for each of the demo jobs:
* `hello_world`: A job which demonstrates running R code. `hello` is printed to standard output
* `write_file`: A job which demonstrates reading files and writing output files. Data is read from `fake_data.csv`, an average is computed, and the output value is saved to `mean.txt`
* `species_distribution`: A job which calculates the distribution of arctic raspberries in Canada using data downloaded from the provided script.

### Slides
Slides for the parellel computing portion of the workshop are in the `parallel_presentation` folder as html. Slides for the Sockeye portion of the workshop are in the root folder as pdf.
