"""Rebuild the two selected digit inputs and the fixed dropout draws for Section 14.
Run with the package inst/extdata directory as the argument. Requires NumPy and scikit-learn.
"""
import sys
from pathlib import Path
import numpy as np
from sklearn.datasets import load_digits
from sklearn.model_selection import train_test_split

rng = np.random.RandomState(134)
digits = load_digits()
idx = np.flatnonzero(np.isin(digits.target, [3, 8]))
train, test = train_test_split(idx, test_size=.25, random_state=134,
                               stratify=digits.target[idx])
X = digits.data / 16
y = (digits.target == 8).astype(float)
W = rng.normal(0, .15, (64, 32))
b = np.zeros(32)
v = rng.normal(0, .15, 32)
a = 0.
keep = .5

def logistic(t):
    return 1 / (1 + np.exp(-np.clip(t, -50, 50)))

for epoch in range(65):
    for batch in np.array_split(rng.permutation(train), 9):
        h = np.tanh(X[batch] @ W + b)
        mask = (rng.rand(*h.shape) < keep) / keep
        err = (logistic((h * mask) @ v + a) - y[batch]) / len(batch)
        dh = err[:, None] * v * mask * (1 - h*h)
        W -= .08 * (X[batch].T @ dh + .001 * W)
        b -= .08 * dh.sum(axis=0)
        v -= .08 * ((h * mask).T @ err + .001 * v)
        a -= .08 * err.sum()

def predict(draws):
    masks = (rng.rand(draws, len(v)) < keep) / keep
    return logistic((np.tanh(X[test] @ W + b) * v) @ masks.T + a)

pilot = predict(512)
eights = np.flatnonzero(y[test] == 1)
ordered = eights[np.argsort(pilot[eights].std(axis=1))]
chosen = [ordered[len(ordered)//2], ordered[-1]]

out = Path(sys.argv[1])
masks = (rng.rand(100, len(v)) < keep) / keep
# Store hidden-unit contributions so R can reconstruct every prediction.
contributions = np.tanh(X[test[chosen]] @ W + b) * v
np.savetxt(out / "digit_contributions.csv", np.column_stack([contributions, [a, a]]),
           delimiter=",", header=",".join([f"unit{i+1}" for i in range(len(v))] + ["bias"]), comments="")
np.savetxt(out / "digit_masks.csv", masks, delimiter=",", fmt="%d",
           header=",".join(f"unit{i+1}" for i in range(len(v))), comments="")
np.savetxt(out / "digit_images.csv", digits.data[test[chosen]], delimiter=",", fmt="%d",
           header=",".join(f"pixel{i+1}" for i in range(64)), comments="")
