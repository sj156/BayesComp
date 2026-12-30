"""STA5001 §14.4, VAE demonstration, adapted from Kingma & Welling (2014).

Run python3 fit-digits.py from section-13 to refresh the decoder files.
Requires NumPy, SciPy and scikit-learn. No model or data download.
Reference run: Python 3.9, NumPy 1.21.5, SciPy 1.9.1, scikit-learn 1.0.2.
This uses the small optical handwritten digits dataset, not MNIST.
"""
import os
for key in ["OPENBLAS_NUM_THREADS", "OMP_NUM_THREADS", "VECLIB_MAXIMUM_THREADS",
            "MKL_NUM_THREADS"]:
    os.environ[key] = "1"
import numpy as np
from scipy.special import expit
from sklearn.datasets import load_digits
from sklearn.model_selection import train_test_split


def data():
    # UCI Optical Recognition of Handwritten Digits, test partition
    # bundled with scikit-learn. This course split is by image, not writer.
    ds = load_digits()
    x = (ds.data >= 8).astype(float)
    tr, te = train_test_split(np.arange(len(x)), test_size=.25,
                              stratify=ds.target, random_state=144)
    assert (len(tr), len(te)) == (1347, 450)
    assert len(set(tr) & set(te)) == 0
    print("Original row numbers, zero based:", te[:5], "labels:", ds.target[te[:5]])
    return x[tr], x[te]


def encode(x, par):
    h = np.tanh(x @ par[0] + par[1])
    mu, logsd = np.split(h @ par[2] + par[3], 2, axis=-1)
    return h, mu, logsd


def decode(z, par):
    h = np.tanh(z @ par[4] + par[5])
    return h, h @ par[6] + par[7]


def loss_grad(x, noise, par):
    # Negative average ELBO, one draw per image. Keep noise fixed.
    h, mu, logsd = encode(x, par)
    sd = np.exp(logsd)
    z = mu + sd * noise
    hidden, a = decode(z, par)
    recon = (np.logaddexp(0, a)-x*a).sum()
    penalty = .5*(mu**2 + sd**2 - 1 - 2*logsd).sum()
    da = (expit(a) - x)/len(x)
    dhidden = (da @ par[6].T) * (1-hidden**2)
    dz = dhidden @ par[4].T
    du = np.column_stack((dz + mu/len(x),
                          dz * sd * noise + (sd**2-1)/len(x)))
    dh = (du @ par[2].T) * (1-h**2)
    grad = [x.T @ dh, dh.sum(axis=0), h.T @ du, du.sum(axis=0),
            z.T @ dhidden, dhidden.sum(axis=0), hidden.T @ da, da.sum(axis=0)]
    return (recon+penalty)/len(x), grad


def check_grad(x, par):
    rng = np.random.RandomState(3144)
    e = rng.randn(len(x), 2)
    _, gr = loss_grad(x, e, par)
    for j, p in enumerate(par):
        i = p.shape[0]//2
        k = (i, 1) if p.ndim == 2 else (i,)
        old = p[k]
        p[k] = old + 1e-5
        up = loss_grad(x, e, par)[0]
        p[k] = old - 1e-5
        down = loss_grad(x, e, par)[0]
        p[k] = old
        assert abs((up-down)/2e-5 - gr[j][k]) < 1.e-7


def fit(x):
    rng = np.random.RandomState(144)
    par = []
    for din, dout in [(64, 96), (96, 4), (2, 96), (96, 64)]:
        par.extend([rng.randn(din, dout) * np.sqrt(2/(din+dout)), np.zeros(dout)])
    check_grad(x[:10], par)
    m = [np.zeros_like(p) for p in par]
    v = [np.zeros_like(p) for p in par]
    step = 0
    for epoch in range(1, 201):
        rows = rng.permutation(len(x))
        total = 0.
        for start in range(0, len(x), 64):
            idx = rows[start:start + 64]
            val, grad = loss_grad(x[idx], rng.randn(len(idx), 2), par)
            total += val * len(idx)
            step += 1
            for p, a, b, g in zip(par, m, v, grad):
                a[:] = .9*a + .1*g
                b[:] = .999*b + .001*g**2
                p -= .003*(a/(1-.9**step))/(np.sqrt(b/(1-.999**step)) + 1.e-8)
        if epoch in [1, 20, 100, 200]:
            print("Epoch", epoch, "training loss", total/len(x), flush=True)
    check_grad(x[:10], par)
    return par



if __name__ == '__main__':
    train,test = data()
    par = fit(train)
    _,m,l = encode(test,par)
    np.savetxt('digits-test.csv',np.column_stack((m,l,test)),delimiter=',',fmt='%.12g')
    np.savetxt('digits-hidden.csv',np.vstack([par[4],par[5]]),delimiter=',',fmt='%.12g')
    np.savetxt('digits-output.csv',np.vstack([par[6],par[7]]),delimiter=',',fmt='%.12g')
