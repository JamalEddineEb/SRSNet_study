#!/encs/bin/tcsh

#SBATCH --partition=pt
#SBATCH --mem=32G
#SBATCH --gpus=1
#SBATCH --cpus-per-task=4

conda activate /speed-scratch/$USER/py38/

sh ./scripts/multivariate_forecast/ETTm2_script/SRSNet.sh
