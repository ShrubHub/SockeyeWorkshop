#!/bin/bash
#SBATCH --time=01:00:00           # Request 30 minutes of runtime
#SBATCH --account=st-islahms-1    # Specify your allocation code
#SBATCH --nodes=1                 # Request 1 node
#SBATCH --ntasks=1                # Request 1 task
#SBATCH --cpus-per-task=2         # request 2 cpu per task because ranger default is 2 threads
#SBATCH --mem=128G                 # Request 32 GB of memory
#SBATCH --job-name=species_job       # Specify the job name
#SBATCH -e slurm-%j.err           # Specify the error file. The %j will be replaced by the Slurm job id.
#SBATCH -o slurm-%j.out           # Specify the output file
#SBATCH --mail-user=rachel.wegener@ubc.ca  # Email address for job notifications
#SBATCH --mail-type=NONE           # Receive email notifications for all job events

# Load necessary software modules
module load gcc/9.4.0
module load apptainer
module load gdal/3.7.3
module load proj/9.2.1
module load geos/3.12.0
module load r/4.4.0

# Navigate to the job's working directory
cd $SLURM_SUBMIT_DIR

# Add your executable commands here
apptainer exec --bind /arc/project/st-islahms-1/rwegener:/arc/project/st-islahms-1/rwegener /arc/software/apptainer_images/rstudio/rstudio_4.4.2.sif Rscript /home/rwegener/SockeyeWorkshop/species_distribution/02_SDM.R
# Rscript /home/rwegener/SockeyeWorkshop/species_distribution/02_SDM.R