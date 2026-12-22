**# Simulated Delivery Pipeline – Repository Workflow**



**## 1. Project Overview**



**This project implements a simulated delivery pipeline using Git, GitHub Actions, and PowerShell.**



**The pipeline processes supplied CSV data, validates the input, generates a deployment summary, and exports a report of slow jobs.**



**The objective is to demonstrate repository workflow management, automated validation, and CI/CD execution in a controlled environment.**



**## 2. Technologies Used**



**- Git and GitHub**

**- GitHub Actions**

**- PowerShell**

**- CSV data processing**

**- YAML workflow configuration**



**## 3. Repository Structure**



**```text**

**devops-repository-workflow/**

**│**

**├── .github/**

**│   └── workflows/**

**│       └── deployment-report.yml**

**│**

**├── data/**

**│   ├── original/**

**│   │   └── practice-data.csv**

**│   └── working/**

**│       └── practice-data.csv**

**│**

**├── docs/**

**├── validation/**

**│**

**├── deployment-report.ps1**

**├── deployment-summary.txt**

**├── slow-jobs-report.csv**

**└── README.md**

**```**



**## 4. Input Data**



**The project uses the supplied `practice-data.csv`.**



**The dataset contains the following fields:**



**| Field | Description |**

**|---|---|**

**| run\_id | Unique run identifier |**

**| stage | Delivery processing stage |**

**| status | Current processing status |**

**| duration\_seconds | Processing duration in seconds |**

**| version | Record version |**



**The original dataset is retained separately from the working copy.**



**## 5. Processing and Validation**



**The PowerShell script performs these operations:**



**1. Checks whether the input CSV exists.**

**2. Imports the CSV data.**

**3. Checks whether the input contains records.**

**4. Validates the required column names.**

**5. Validates that duration values are valid non-negative integers.**

**6. Calculates deployment statistics.**

**7. Generates the deployment summary.**

**8. Exports records classified as slow jobs.**



**A job is classified as slow when its duration exceeds 60 seconds.**



**## 6. CI/CD Workflow**



**GitHub Actions automates the execution and validation process.**



**The workflow is triggered by:**



**- Pushes to `main`.**

**- Pushes to `feature/data-validation`.**

**- Pull requests targeting `main`.**



**The workflow runs on a Windows GitHub-hosted runner.**



**### Automated validation scenarios**



**| Test | Expected result |**

**|---|---|**

**| Normal input | Generate reports successfully |**

**| Missing input file | Reject input with an error |**

**| Invalid duration | Reject the invalid duration value |**



**After successful validation, GitHub Actions uploads the generated reports as workflow artifacts.**



**## 7. Sample Execution Results**



**The supplied practice dataset produced these results:**



**| Metric | Result |**

**|---|---:|**

**| Total jobs | 24 |**

**| Pending jobs | 6 |**

**| Slow jobs | 10 |**

**| Average duration | 58.25 seconds |**



**Generated files:**



**- `deployment-summary.txt`**

**- `slow-jobs-report.csv`**



**## 8. Assumptions and Decisions**



**- The supplied practice dataset is used as the input source.**

**- The original CSV is preserved separately from the working copy.**

**- Duration values are interpreted as seconds.**

**- A slow job is defined as a job taking more than 60 seconds.**

**- Negative or non-integer duration values are rejected.**

**- Missing input files and empty datasets are treated as validation failures.**

**- The workflow uses a Windows runner because the processing script is written in PowerShell.**

**- The project uses synthetic practice data and does not process production delivery records.**



**## 9. Limitations**



**- This is a simulated delivery pipeline, not a production deployment system.**

**- The workflow generates reports but does not deploy applications.**

**- The slow-job threshold is a project assumption, not a production service-level agreement.**

**- The project does not connect to live delivery systems or external databases.**

**- The validation rules cover the implemented checks and do not establish every possible business rule for the dataset.**



**## 10. How to Run Locally**



**Requirements:**



**- Windows PowerShell**

**- Git**



**Clone the repository:**



**```powershell**

**git clone https://github.com/karthi-ai/devops-repository-workflow.git**

**```**



**Navigate into the project:**



**```powershell**

**cd devops-repository-workflow**

**```**



**Run the report script:**



**```powershell**

**.\\deployment-report.ps1**

**```**



**Review the generated reports:**



**```powershell**

**Get-Content .\\deployment-summary.txt**

**```**



**## 11. Project Outcome**



**The project demonstrates:**



**- Repository and branch workflow management.**

**- Automated CI/CD execution using GitHub Actions.**

**- Input validation using PowerShell.**

**- Automated testing of normal and invalid input scenarios.**

**- Report generation and artifact publishing.**



**The implementation provides a reproducible example of a basic CI validation pipeline using supplied practice data.**

