# CUDA_VISIBLE_DEVICES=6 python train.py --method relationnet --model Conv4 --dataset miniImagenet --num_classes 200  \
#   --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
#   --stop_epoch 6000 --hn_val_epochs 0 --es_threshold 20 \
#   --hn_tn_depth 2  --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
#   --hn_sup_aggregation mean --hn_use_cosine_distance --checkpoint_suffix "n_eposide_10" --n_eposide 10

# CUDA_VISIBLE_DEVICES=6 python train.py --method relationnet --model Conv4 --dataset miniImagenet --num_classes 200  \
#   --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
#   --stop_epoch 1200 --hn_val_epochs 0 --es_threshold 20 \
#   --hn_tn_depth 2  --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
#   --hn_sup_aggregation mean --hn_use_cosine_distance --checkpoint_suffix "n_eposide_50" --n_eposide 50

# CUDA_VISIBLE_DEVICES=6 python train.py --method relationnet --model Conv4 --dataset miniImagenet --num_classes 200 \
#   --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
#   --stop_epoch 600 --hn_val_epochs 0 --es_threshold 20 \
#   --hn_tn_depth 2  --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
#   --hn_sup_aggregation mean --hn_use_cosine_distance --checkpoint_suffix "n_eposide_100" --n_eposide 100

# CUDA_VISIBLE_DEVICES=6 python train.py --method relationnet --model Conv4 --dataset miniImagenet --num_classes 200  \
#   --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
#   --stop_epoch 300 --hn_val_epochs 0 --es_threshold 20 \
#   --hn_tn_depth 2  --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
#   --hn_sup_aggregation mean --hn_use_cosine_distance --checkpoint_suffix "n_eposide_200" --n_eposide 200

# CUDA_VISIBLE_DEVICES=6 python train.py --method relationnet --model Conv4 --dataset miniImagenet --num_classes 200\
#   --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
#   --stop_epoch 120 --hn_val_epochs 0 --es_threshold 20 \
#   --hn_tn_depth 2  --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
#   --hn_sup_aggregation mean --hn_use_cosine_distance --checkpoint_suffix "n_eposide_500" --n_eposide 500 

# CUDA_VISIBLE_DEVICES=6 python train.py --method relationnet --model Conv4 --dataset miniImagenet --num_classes 200  \
#   --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
#   --stop_epoch 300 --hn_val_epochs 0 --es_threshold 20 \
#   --hn_tn_depth 2  --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
#   --hn_sup_aggregation mean --hn_use_cosine_distance --checkpoint_suffix "n_eposide_1000" --n_eposide 1000

# CUDA_VISIBLE_DEVICES=6 python train.py --method relationnet --model Conv4 --dataset miniImagenet --num_classes 200\
#   --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
#   --stop_epoch 120 --hn_val_epochs 0 --es_threshold 20 \
#   --hn_tn_depth 2  --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
#   --hn_sup_aggregation mean --hn_use_cosine_distance --checkpoint_suffix "n_eposide_2000" --n_eposide 2000 

CUDA_VISIBLE_DEVICES=6 python train.py --method relationnet --model Conv4 --dataset miniImagenet --num_classes 200  \
  --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
  --stop_epoch 300 --hn_val_epochs 0 --es_threshold 20 \
  --hn_tn_depth 2  --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
  --hn_sup_aggregation mean --hn_use_cosine_distance --checkpoint_suffix "n_eposide_5000" --n_eposide 5000

CUDA_VISIBLE_DEVICES=6 python train.py --method relationnet --model Conv4 --dataset miniImagenet --num_classes 200\
  --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
  --stop_epoch 120 --hn_val_epochs 0 --es_threshold 20 \
  --hn_tn_depth 2  --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
  --hn_sup_aggregation mean --hn_use_cosine_distance --checkpoint_suffix "n_eposide_10000" --n_eposide 10000 


