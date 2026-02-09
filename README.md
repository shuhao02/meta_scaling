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

---

The following table presents the original testing accuracy (%) for each model across different numbers of tasks on the CUB and MiniImageNet datasets.

| | **CUB Tasks** | | | **MiniImageNet Tasks** | | |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **No. Tasks** | **Hypershot** | **Protonet** | **RelationNet** | **Hypershot** | **Protonet** | **RelationNet** |
| 10 | 66.95 | 65.69 | 65.45 | 61.54 | 61.65 | 55.08 |
| 50 | 76.73 | 73.60 | 69.45 | 66.38 | 64.01 | 63.11 |
| 100 | 78.26 | 73.91 | 73.25 | 66.18 | 66.74 | 64.54 |
| 200 | 77.25 | 75.42 | 73.38 | 66.85 | 66.09 | 66.83 |
| 500 | 80.85 | 77.03 | 77.25 | 66.80 | 68.54 | 63.26 |
| 1000 | 80.79 | 76.73 | 76.90 | 68.65 | 68.75 | 67.98 |
| 2000 | 80.41 | 77.16 | 78.08 | 70.43 | 69.16 | 68.21 |

### Fitted Scaling Parameters
The table below summarizes the fitted parameters for Hypershot, Protonet, and Relationnet across both the CUB (fine-grained) and MiniImageNet (coarse-grained) datasets based on the experimental data.

#### **Table 1: Fitted Scaling Parameters**

| Dataset | Method | Asymptotic Limit ($A$) | Scaling Rate ($\alpha$) | Fitted Equation |
| :--- | :--- | :--- | :--- | :--- |
| **CUB** | **Hypershot** | **81.10%** | **0.25** | $y = 81.1 - 25.1 \cdot N^{-0.25}$ |
| | Protonet | 77.20% | 0.32 | $y = 77.2 - 22.0 \cdot N^{-0.32}$ |
| | Relationnet| 80.50% | 0.30 | $y = 80.5 - 30.1 \cdot N^{-0.30}$ |
| **MiniImageNet**| **Hypershot** | **72.50%** | **0.26** | $y = 72.5 - 19.8 \cdot N^{-0.26}$ |
| | Protonet | 70.80% | 0.20 | $y = 70.8 - 14.5 \cdot N^{-0.20}$ |
| | Relationnet| 68.50% | 0.25 | $y = 68.5 - 19.5 \cdot N^{-0.25}$ |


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
