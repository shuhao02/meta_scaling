# Test RelationNet on miniImagenet using the checkpoints trained by relationnet.sh
# Make sure the checkpoint_suffix matches the one used in training.

CUDA_VISIBLE_DEVICES=3 python test.py --method relationnet --model Conv4 --dataset miniImagenet \
  --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
  --split novel --repeat 5 \
  --hn_tn_depth 2 --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
  --hn_sup_aggregation mean --hn_use_cosine_distance \
  --checkpoint_suffix "n_eposide_10"

CUDA_VISIBLE_DEVICES=3 python test.py --method relationnet --model Conv4 --dataset miniImagenet \
  --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
  --split novel --repeat 5 \
  --hn_tn_depth 2 --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
  --hn_sup_aggregation mean --hn_use_cosine_distance \
  --checkpoint_suffix "n_eposide_50"

CUDA_VISIBLE_DEVICES=3 python test.py --method relationnet --model Conv4 --dataset miniImagenet \
  --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
  --split novel --repeat 5 \
  --hn_tn_depth 2 --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
  --hn_sup_aggregation mean --hn_use_cosine_distance \
  --checkpoint_suffix "n_eposide_100"

CUDA_VISIBLE_DEVICES=3 python test.py --method relationnet --model Conv4 --dataset miniImagenet \
  --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
  --split novel --repeat 5 \
  --hn_tn_depth 2 --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
  --hn_sup_aggregation mean --hn_use_cosine_distance \
  --checkpoint_suffix "n_eposide_200"

CUDA_VISIBLE_DEVICES=3 python test.py --method relationnet --model Conv4 --dataset miniImagenet \
  --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
  --split novel --repeat 5 \
  --hn_tn_depth 2 --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
  --hn_sup_aggregation mean --hn_use_cosine_distance \
  --checkpoint_suffix "n_eposide_500"

CUDA_VISIBLE_DEVICES=3 python test.py --method relationnet --model Conv4 --dataset miniImagenet \
  --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
  --split novel --repeat 5 \
  --hn_tn_depth 2 --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
  --hn_sup_aggregation mean --hn_use_cosine_distance \
  --checkpoint_suffix "n_eposide_1000"

CUDA_VISIBLE_DEVICES=3 python test.py --method relationnet --model Conv4 --dataset miniImagenet \
  --n_shot 5 --test_n_way 5 --train_n_way 5 --train_aug \
  --split novel --repeat 5 \
  --hn_tn_depth 2 --hn_head_len 2 --hn_neck_len 0 --hn_hidden_size 128 --hn_tn_hidden_size 64 \
  --hn_sup_aggregation mean --hn_use_cosine_distance \
  --checkpoint_suffix "n_eposide_2000"
