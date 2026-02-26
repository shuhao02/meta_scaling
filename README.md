# Meta-Scaling

## Scaling Laws in Meta-Learning: Formulation and Empirical Results

### Mathematical Formulation
To quantify the relationship between the number of meta-training tasks and model performance, we adopt a **Saturating Power Law**. This formulation models the "diminishing returns" observed in neural scaling, where accuracy improves rapidly at first and eventually plateaus towards a theoretical maximum.

The scaling behavior is defined as:

$$
\text{Accuracy}(N) = A - B \cdot N^{-\alpha}
$$

Where:
* **$N$**: The number of tasks used for meta-learning.
* **$A$ (Asymptote)**: The theoretical maximum accuracy the model can achieve with infinite tasks.
* **$B$ (Learning Gap)**: The scope for improvement; specifically, the difference between the asymptote and the theoretical performance at $N=1$.
* **$\alpha$ (Scaling Rate)**: The decay exponent. A larger $\alpha$ indicates that the model saturates (reaches its potential) faster.

---
### Experimental Data

This is an example of how to download and prepare a dataset for training/testing. Here we assume the current directory is the project root folder:

```
cd filelists/DATASET_NAME/
sh download_DATASET_NAME.sh
```
Replace `DATASET_NAME` with one of the following: `omniglot`, `CUB`, `miniImagenet`, `emnist`, `QMUL`. Notice that mini-ImageNet is a large dataset that requires substantial storage, therefore you can save the dataset in another location and then change the entry in `configs.py` in accordance.

#### CUB and Mini-ImageNet Class Splits

- **CUB**:
    - Train: 100 classes
    - Validation: 50 classes
    - Test: 50 classes

- **Mini-ImageNet**:
    - Train: 64 classes
    - Validation: 16 classes
    - Test: 20 classes


## Results

The following table presents the original testing accuracy (%) for each model across different numbers of tasks on the CUB and MiniImageNet datasets.

|               | **CUB Tasks** |              |                 | **MiniImageNet Tasks** |              |                 |
| :------------ | :-----------: | :----------: | :-------------: | :--------------------: | :----------: | :-------------: |
| **No. Tasks** | **Hypershot** | **Protonet** | **RelationNet** |      **Hypershot**     | **Protonet** | **RelationNet** |
| 10            |     65.25     |     65.74    |      65.23      |          58.78         |     61.58    |      54.76      |
| 50            |     74.25     |     73.42    |      71.94      |          64.75         |     63.11    |      63.71      |
| 100           |     76.12     |     73.97    |      75.31      |          64.24         |     63.16    |      64.28      |
| 200           |     77.05     |     75.41    |      77.80      |          64.76         |     65.50    |      64.45      |
| 500           |     78.00     |     76.32    |      78.40      |          65.58         |     66.08    |      65.38      |
| 1000          |     78.51     |     77.07    |      79.50      |          67.32         |     66.43    |      68.40      |
| 2000          |     80.37     |     77.72    |      80.04      |          68.18         |     66.14    |      67.74      |

#### Test Results
| | **CUB Tasks** | | | **MiniImageNet Tasks** | | |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **No. Tasks** | **Hypershot** | **Protonet** | **RelationNet** | **Hypershot** | **Protonet** | **RelationNet** |
| 10 | 65.28 | 65.86 | 65.27 | 59.21 | 61.59 | 54.80 |
| 50 | 74.19 | 73.61 | 71.54 | 64.60 | 62.94 | 63.19 |
| 100 | 75.92 | 73.88 | 75.26 | 64.18 | 63.33 | 64.23 |
| 200 | 77.23 | 75.28 | 77.85 | 64.64 | 65.29 | 64.14 |
| 500 | 78.36 | 76.28 | 78.56 | 65.47 | 65.98 | 65.39 |
| 1000 | 78.69 | 76.82 | 79.38 | 67.47 | 66.35 | 68.08 |
| 2000 | 80.48 | 77.62 | 80.11 | 67.84 | 66.18 | 67.84 |

#### Diff (Test − Original)
|               | **CUB Tasks** |              |                 | **MiniImageNet Tasks** |              |                 |
| :------------ | :-----------: | :----------: | :-------------: | :--------------------: | :----------: | :-------------: |
| **No. Tasks** | **Hypershot** | **Protonet** | **RelationNet** |      **Hypershot**     | **Protonet** | **RelationNet** |
| 10            |    +0.03      |    +0.12     |     +0.04       |        +0.43           |    +0.01     |     +0.04       |
| 50            |    -0.06      |    +0.19     |     -0.40       |        -0.15           |   -0.17      |     -0.52       |
| 100           |    -0.20      |    -0.09     |     -0.05       |        -0.06           |   +0.17      |     -0.05       |
| 200           |    +0.18      |    -0.13     |     +0.05       |        -0.12           |   -0.21      |     -0.31       |
| 500           |    +0.36      |    -0.04     |     +0.16       |        -0.11           |   -0.10      |     +0.01       |
| 1000          |    +0.18      |    -0.25     |     -0.12       |        +0.15           |   -0.08      |     -0.32       |
| 2000          |    +0.11      |    -0.10     |     +0.07       |        -0.34           |   +0.04      |     +0.10       |



### Fitted Scaling Parameters
The table below summarizes the fitted parameters for Hypershot, Protonet, and Relationnet across both the CUB (fine-grained) and MiniImageNet (coarse-grained) datasets based on the experimental data.

#### **Table 1: Fitted Scaling Parameters**

| Dataset      | Method      |     A |     B |     α |  RMSE | Fitted equation              |
| ------------ | ----------- | ----: | ----: | ----: | ----: | ---------------------------- |
| CUB          | Hypershot   | 80.41 | 50.75 | 0.527 | 0.469 | y = 80.41 - 50.75·N^(-0.527) |
| CUB          | Protonet    | 78.22 | 40.47 | 0.514 | 0.333 | y = 78.22 - 40.47·N^(-0.514) |
| CUB          | RelationNet | 83.04 | 40.71 | 0.355 | 0.534 | y = 83.04 - 40.71·N^(-0.355) |
| MiniImageNet | Hypershot   | 69.15 | 22.12 | 0.342 | 0.771 | y = 69.15 - 22.12·N^(-0.342) |
| MiniImageNet | Protonet    | 72.89 | 15.06 | 0.117 | 0.547 | y = 72.89 - 15.06·N^(-0.117) |
| MiniImageNet | RelationNet | 68.40 | 44.36 | 0.519 | 0.903 | y = 68.40 - 44.36·N^(-0.519) |


#### **Fitted Testing Scaling Parameters**

| Dataset      | Method      |     A |     B |     α |  RMSE | Fitted equation              |
| ------------ | ----------- | ----: | ----: | ----: | ----: | ---------------------------- |
| CUB          | Hypershot   | 80.87 | 48.59 | 0.496 | 0.394 | y = 80.87 - 48.59·N^(-0.496) |
| CUB          | Protonet    | 77.92 | 41.06 | 0.536 | 0.400 | y = 77.92 - 41.06·N^(-0.536) |
| CUB          | RelationNet | 83.54 | 39.94 | 0.334 | 0.645 | y = 83.54 - 39.94·N^(-0.334) |
| MiniImageNet | Hypershot   | 69.54 | 19.78 | 0.295 | 0.724 | y = 69.54 - 19.78·N^(-0.295) |
| MiniImageNet | Protonet    | 74.48 | 16.40 | 0.097 | 0.458 | y = 74.48 - 16.40·N^(-0.097) |
| MiniImageNet | RelationNet | 68.66 | 40.27 | 0.469 | 0.814 | y = 68.66 - 40.27·N^(-0.469) |

#### ERROR table:

| Dataset      | Method      | \|ΔA\| | \|ΔB\| |  \|Δα\| |
| ------------ | ----------- | ---: | ---: | ----: |
| CUB          | Hypershot   | 0.46 | 2.16 | 0.031 |
| CUB          | Protonet    | 0.30 | 0.59 | 0.022 |
| CUB          | RelationNet | 0.50 | 0.77 | 0.021 |
| MiniImageNet | Hypershot   | 0.39 | 2.34 | 0.047 |
| MiniImageNet | Protonet    | 1.59 | 1.34 | 0.020 |
| MiniImageNet | RelationNet | 0.26 | 4.09 | 0.050 |




## Structure

- `scripts/` - Training scripts for various methods and datasets
- `train.py` - Main training script
- `test.py` - Testing script
- `save_features.py` - Feature saving utilities
- `backbone.py` - Model architectures
- `configs.py` - Configuration settings
- `io_utils.py` - I/O utilities and argument parsing
- `hn_args.py` - Hypernetwork-specific arguments
- `utils.py` - General utilities
- `data/` - Data loading and management modules
- `methods/` - Implementation of various few-shot learning methods
- `models/` - Model definitions (GP kernels, etc.)

## Usage

The scripts in the `scripts/` directory can be run directly. They call `train.py` with appropriate arguments for different methods and datasets.

Example:
```bash
cd scripts
bash hypershot.sh
```

## Requirements

- Python >= 3.7
- Numpy >= 1.19
- PyTorch >= 1.11
- GPyTorch >= 1.5.1
- h5py
- pillow
- (optional) neptune-client for logging

## Installation

```bash
pip install numpy torch torchvision gpytorch h5py pillow
```
