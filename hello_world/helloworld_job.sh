#!/bin/bash
# To use update your <alloc_code> and <your_email>
#SBATCH --time=00:05:00           # Request 5 minutes of runtime
#SBATCH --account=<alloc_code>    # Specify your allocation code
#SBATCH --nodes=1                 # Request 1 node
#SBATCH --ntasks=1                # Request 1 task
#SBATCH --cpus-per-task=1         # request 1 cpu per task
#SBATCH --mem=2G                  # Request 2 GB of memory
#SBATCH --job-name=hello_world    # Specify the job name
#SBATCH -e slurm-%j.err           # Specify the error file. The %j will be replaced by the Slurm job id.
#SBATCH -o slurm-%j.out           # Specify the output file
#SBATCH --mail-user=<your_email>  # Email address for job notifications
#SBATCH --mail-type=ALL           # Receive email notifications for all job events
 
# Load software modules
module load gcc/9.4.0
module load r/4.4.0

 
# Run the R script
# To use update <your_user_id> to your cwl
Rscript /home/your_user_id/SockeyeWorkshop/hello_world/helloworld.R
