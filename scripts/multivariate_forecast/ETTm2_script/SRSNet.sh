#!/encs/bin/tcsh

#SBATCH --partition=pt
#SBATCH --mem=32G
#SBATCH --gpus=1
#SBATCH --cpus-per-task=4

conda activate /speed-scratch/$USER/py38/

python ./scripts/run_benchmark.py --config-path "rolling_forecast_config.json" --data-name-list "ETTm2.csv" --strategy-args '{"horizon": 96}' --model-name "srsnet.SRSNet" --model-hyper-params '{"batch_size": 32, "d_model": 256, "pos": true,"dropout": 0.0, "head_dropout": 0.0, "head_mode": "linear", "horizon": 96, "loss": "MSE", "lr": 0.0001, "lradj": "type1", "norm": true, "patch_len": 12, "patience": 10, "seq_len": 512, "stride": 12}'  --gpus 0 --num-workers 1 --timeout 60000 --save-path "ETTm2/SRSNet" --save-true-pred True 

python ./scripts/run_benchmark.py --config-path "rolling_forecast_config.json" --data-name-list "ETTm2.csv" --strategy-args '{"horizon": 192}' --model-name "srsnet.SRSNet" --model-hyper-params '{"batch_size": 32, "d_model": 256, "pos": false,"dropout": 0.0, "head_dropout": 0.0, "head_mode": "linear", "horizon": 192, "loss": "MSE", "lr": 0.0001, "lradj": "type1", "norm": true, "patch_len": 12, "patience": 10, "seq_len": 512, "stride": 12}'  --gpus 0 --num-workers 1 --timeout 60000 --save-path "ETTm2/SRSNet" --save-true-pred True  

python ./scripts/run_benchmark.py --config-path "rolling_forecast_config.json" --data-name-list "ETTm2.csv" --strategy-args '{"horizon": 336}' --model-name "srsnet.SRSNet" --model-hyper-params '{"batch_size": 64, "d_model": 256, "pos": false,"dropout": 0.0, "head_dropout": 0.0, "head_mode": "linear", "horizon": 336, "loss": "MSE", "lr": 0.0001, "lradj": "type1", "norm": true, "patch_len": 16, "patience": 10, "seq_len": 512, "stride": 16}'  --gpus 0 --num-workers 1 --timeout 60000 --save-path "ETTm2/SRSNet" --save-true-pred True  

python ./scripts/run_benchmark.py --config-path "rolling_forecast_config.json" --data-name-list "ETTm2.csv" --strategy-args '{"horizon": 720}' --model-name "srsnet.SRSNet" --model-hyper-params '{"batch_size": 64, "d_model": 256, "pos": true, "dropout": 0.0, "head_dropout": 0.0, "head_mode": "linear", "horizon": 720, "loss": "MSE", "lr": 0.0001, "lradj": "type1", "norm": true, "patch_len": 16, "patience": 10, "seq_len": 512, "stride": 16}'  --gpus 0 --num-workers 1 --timeout 60000 --save-path "ETTm2/SRSNet" --save-true-pred True  
