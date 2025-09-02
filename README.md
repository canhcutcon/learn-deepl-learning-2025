## Deep Learning Project Skeleton

This is a minimal, clean scaffold for experiments using TensorFlow (backprop), scikit-learn, imbalanced-learn, seaborn, and joblib.

### Quickstart

1. Create venv and install deps

```bash
make install
source .venv/bin/activate
```

2. Train TensorFlow model (dense classifier on a toy dataset)

```bash
make train-tf
```

3. Train scikit-learn model (with imbalanced resampling and joblib persistence)

```bash
make train-sklearn
```

Artifacts are saved under `artifacts/` and plots under `artifacts/plots/`.

### Structure

- `src/train_tf.py`: TensorFlow training/eval with backprop (automatic in TF)
- `src/train_sklearn.py`: scikit-learn pipeline with imblearn and joblib
- `src/models/tf_model.py`: Model factory to build TF models
- `src/data/utils.py`: Dataset utilities and resampling helpers
- `src/eval/plots.py`: Seaborn-based plotting helpers
- `src/config.py`: Central config

### Why this setup

- Clear separation of concerns; easy to extend to real data.
- Reusable utilities and factories; avoids hardcoding and duplicate logic.
- Artifacts/plots versioned by timestamp for snapshotting.
# learn-deepl-learning-2025
