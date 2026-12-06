# CodeAlpha Credit Scoring Model

A CodeAlpha internship project that predicts loan approval from financial and credit history. The Jupyter notebook compares Logistic Regression, a Decision Tree, and a Random Forest on the same test set. [View the notebook](credit_scoring.ipynb)

## Run locally on Windows

Install Python 3.12 with the Windows Python launcher. Clone the repository or download and extract its ZIP file. Open **Command Prompt** in the project folder.

Run these commands once to set up the local environment.

```cmd
py -3.12 -m venv .venv
.venv\Scripts\python.exe -m pip install -r requirements.txt
```

After setup, **double-click `start.bat`** in the project folder. The launcher opens the notebook in your browser. In Jupyter, choose **Run → Run All Cells**. Keep the launcher window open while you work. [Windows launcher](start.bat)

## Dataset and workflow

The project includes 20,000 synthetic applications with income, home ownership, loan purpose and amount, credit behaviour, payment history, debt, and debt-to-income. The target `loan_approved` is **1** for approved and **0** for declined. The approval decisions are simulated. [Included CSV](data/loan_applications.csv) · [Original dataset (CC0)](https://www.kaggle.com/datasets/lorenzozoppelletto/financial-risk-for-loan-approval)

The notebook loads and cleans the data, adds a loan-to-income feature, and makes a stratified 80/20 train/test split. It then trains the three models separately and compares their metrics and confusion matrices in the final section.

## Benchmark results

Precision, recall, and F1 use **Approved (1)** as the positive class.

| Model | Accuracy | Precision | Recall | F1 | ROC-AUC |
| --- | ---: | ---: | ---: | ---: | ---: |
| Logistic Regression | 0.883 | 0.794 | 0.690 | 0.739 | **0.934** |
| Decision Tree | 0.876 | 0.763 | 0.701 | 0.731 | 0.922 |
| Random Forest | **0.884** | 0.790 | 0.701 | **0.743** | 0.929 |
