# Diabetes Prediction with Logistic Regression (from scratch, MATLAB)

A binary classifier for the **Pima Indians Diabetes** dataset. It is trained by **maximum likelihood estimation with gradient ascent**, implemented from first principles without any ML toolbox.

## What's implemented

| File | Purpose |
|---|---|
| `loadData.m` | Loads 768 patient records (8 clinical features) and makes a reproducible 70/30 train/test split |
| `featureNormalize.m` | Z-score normalization; the training-set statistics are reused for test data and new patients |
| `sigmoid.m` | Logistic function `1 / (1 + e^(−z))` |
| `likelihoodFunction.m` | Average log-likelihood and its gradient `1/m · Xᵀ(y − h)`, with probability clipping to avoid `log(0)` |
| `gradientAscent.m` | Iteratively maximizes the log-likelihood and records it for convergence plots |
| `predict.m` | Class prediction with a 0.5 threshold |
| `evaluateAccuracy.m` | Test-set accuracy |
| `assignmentLogisticR.m` | Main script: preprocessing, training, convergence plot, evaluation, prediction for a new patient |

**Features:** pregnancies, glucose, blood pressure, skin thickness, insulin, BMI, diabetes pedigree function, age

## Results

1,000 iterations; testing on 30% of the data.

| Learning rate α | Test accuracy | Convergence |
|---|---|---|
| 0.01 | 76.09% | Slow, still rising gradually |
| **0.1** | **76.52%** | Fast and stable |
| 0.5 | 76.52% | Fastest |

**Takeaways**
- Log-likelihood is the right objective for a probabilistic classifier. Squared error isn't, because it doesn't model a 0/1 outcome.
- α = 0.1 gave the best accuracy with stable convergence. Larger rates converge faster but risk overshooting.
- For a medical use case, accuracy alone isn't enough. Precision and recall, and a lower threshold to cut false negatives, would be the next steps.

The same dataset is used in [neural-network-diabetes-classification](https://github.com/An25az/neural-network-diabetes-classification). On this data, logistic regression generalized better than the neural network.

## Run it

Requires MATLAB (uses `readtable`).

```matlab
cd logistic-regression-diabetes-classification
assignmentLogisticR   % press Enter at each pause to move to the next part
```

## Data

Pima Indians Diabetes Database, originally from the National Institute of Diabetes and Digestive and Kidney Diseases, via http://networkrepository.com/pima-indians-diabetes.php

---
Coursework for a university Machine Learning course. The course provided the script scaffolding; I wrote the algorithm implementations, ran the experiments and did the analysis.
