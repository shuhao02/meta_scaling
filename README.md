# Meta-Scaling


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

## Note

This repository contains only the code necessary to run the scripts. For dataset preparation and other setup, refer to the original repository.

