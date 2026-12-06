# CodeAlpha Credit Scoring Model

A beginner-friendly machine learning project for the CodeAlpha internship. The notebook predicts whether a loan application is approved and compares Logistic Regression, a Decision Tree, and a Random Forest on the same held-out data.

[Open the notebook](credit_scoring.ipynb) · [View the dataset](data/loan_applications.csv)

## Dataset

The included CSV contains **20,000 synthetic loan applications**. The target, `loan_approved`, is **1** for an approved application and **0** for a declined application. Approvals make up **23.9%** of the dataset.

| Inputs | Columns |
| --- | --- |
| Applicant details | Annual income, home ownership |
| Loan request | Loan purpose, loan amount |
| Credit behaviour | Credit score, credit card utilization, payment-history score |
| Existing debt | Total debt, monthly debt payments, debt-to-income ratio |

The CSV uses selected fields from Lorenzo Zoppelletto’s *Financial Risk for Loan Approval* dataset (CC0). In this project, debt-to-income is existing monthly debt payments divided by monthly income. The decisions are simulated, so the results describe how well the models predict the labels in this learning dataset. [Original dataset](https://www.kaggle.com/datasets/lorenzozoppelletto/financial-risk-for-loan-approval)

## Notebook walkthrough

1. Load the CSV and preview the applications.
2. Clean the data, prepare numeric and categorical inputs, and calculate loan-to-income as the requested loan amount divided by annual income.
3. Make a stratified 80/20 split with 16,000 training and 4,000 test applications. Fit imputation, encoding, and any scaling on the training set through each model’s pipeline.
4. Train Logistic Regression.
5. Train a Decision Tree.
6. Train a Random Forest.
7. Compare the three fitted models using benchmark metrics and confusion matrices.

## Benchmark results

All models use the same test set. Precision, recall and F1 use **Approved (1)** as the positive class. ROC-AUC measures how well the models rank applications by predicted approval probability.

| Model | Accuracy | Precision | Recall | F1 | ROC-AUC |
| --- | ---: | ---: | ---: | ---: | ---: |
| Logistic Regression | 0.883 | **0.794** | 0.690 | 0.739 | **0.934** |
| Decision Tree | 0.876 | 0.763 | **0.701** | 0.731 | 0.922 |
| Random Forest | **0.884** | 0.790 | **0.701** | **0.743** | 0.929 |

Logistic Regression had the highest ROC-AUC. Random Forest had the highest accuracy and F1 at the models’ default classification thresholds.

## Run locally on Windows

Install Git and Python 3.12, then open **Command Prompt**. If you already have the project folder, open Command Prompt in that folder and start with the virtual environment command.

```cmd
git clone https://github.com/tptharun27/CodeAlpha_CreditScoringModel.git
cd CodeAlpha_CreditScoringModel
py -3.12 -m venv .venv
.venv\Scripts\python.exe -m pip install -r requirements.txt
```

From the project folder, start Jupyter. These settings keep Jupyter and IPython files in the project.

```cmd
set "JUPYTER_CONFIG_DIR=%CD%\.jupyter\config"
set "JUPYTER_DATA_DIR=%CD%\.jupyter\data"
set "JUPYTER_RUNTIME_DIR=%CD%\.jupyter\runtime"
set "IPYTHONDIR=%CD%\.jupyter\ipython"
set "JUPYTER_PREFER_ENV_PATH=1"
.venv\Scripts\python.exe -m notebook --JupyterNotebookApp.default_url=/notebooks/credit_scoring.ipynb
```

When the notebook opens in your browser, choose **Run → Run All Cells**. The dataset is included, so the notebook runs offline after the packages are installed.

## Project files

| File | Purpose |
| --- | --- |
| [`credit_scoring.ipynb`](credit_scoring.ipynb) | Complete workflow with explanations, code, and saved results |
| [`data/loan_applications.csv`](data/loan_applications.csv) | Local input dataset |
| [`requirements.txt`](requirements.txt) | Jupyter Notebook, pandas, and scikit-learn versions |
