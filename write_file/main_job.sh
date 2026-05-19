#!/bin/bash
# To use update to your allocation code and email address
#SBATCH --time=00:04:00           # Request 4 minutes of runtime
#SBATCH --account=<alloc_code>    # Specify your allocation code
#SBATCH --nodes=1                 # Request 1 node
#SBATCH --ntasks=1                # Request 1 task
#SBATCH --cpus-per-task=1         # request 1 cpu per task
#SBATCH --mem=2G                  # Request 2 GB of memory
#SBATCH --job-name=write_file     # Specify the job name
#SBATCH -e slurm-%j.err           # Specify the error file. The %j will be replaced by the Slurm job id.
#SBATCH -o slurm-%j.out           # Specify the output file
#SBATCH --mail-user=<your_email>  # Email address for job notifications
#SBATCH --mail-type=NONE          # Turn off email notifications for all job events
 
# Load necessary software modules
module load gcc
module load r
 
# Navigate to the job's working directory
cd $SLURM_SUBMIT_DIR

# Run the R script to compute the average
# To use replace <your_user_id> with your cwl
Rscript /home/your_user_id/SockeyeWorkshop/write_file/compute_average.R
