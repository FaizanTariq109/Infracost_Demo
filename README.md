# Infracost Demo — Shift-Left Cloud Cost Estimation with Terraform

**Authors:** Faizan Tariq & Geeti Fatima  
**Course:** Software Engineering — DevOps Project  
**Tool Explored:** [Infracost](https://www.infracost.io/)

---

## What This Project Does

This project provisions a simple cloud infrastructure on AWS using Terraform:

- An **EC2 instance** (web server)
- An **S3 bucket** (file storage)
- An **RDS MySQL database**

The main point of this project is NOT to actually deploy these resources. The point is to use **Infracost** to estimate what they would cost **before** deploying — directly from the terminal, without ever logging into AWS or seeing a bill.

This demonstrates the "Shift-Left" approach to cost management: catching cost issues at the planning stage rather than the billing stage.

---

## Project Structure

```
infracost-demo/
├── main.tf          # Core infrastructure resources
├── variables.tf     # All configurable values
├── outputs.tf       # Values printed after apply
├── .gitignore       # Files excluded from Git
└── README.md        # This file
```

---

## Prerequisites

Make sure the following are installed on your machine:

1. **Terraform** — https://developer.hashicorp.com/terraform/install
2. **Infracost** — https://www.infracost.io/docs/

### Install Infracost (Windows / Mac / Linux)

**Mac (Homebrew):**

```bash
brew install infracost
```

**Linux:**

```bash
curl -fsSL https://raw.githubusercontent.com/infracost/infracost/master/scripts/install.sh | sh
```

**Windows (via Chocolatey):**

```powershell
choco install infracost
```

After installation, register for a free API key:

```bash
infracost auth login
```

This opens a browser. Sign up with your email (free). Your API key is saved automatically.

---

## Step 1 — Clone the Repository

```bash
git clone https://github.com/FaizanTariq109/Infracost_Demo
cd infracost-demo
```

---

## Step 2 — Initialize Terraform

This downloads the AWS provider plugin. You do NOT need AWS credentials for this step or for Infracost — Infracost reads the plan file, not your actual cloud account.

```bash
terraform init
```

---

## Step 3 — Run Infracost (Cost Estimate)

### Basic Breakdown

This shows the estimated monthly cost of all resources in the project:

```bash
infracost breakdown --path .
```

You will see output like this:

```
Project: infracost-demo

 Name                                         Monthly Qty  Unit   Monthly Cost

 aws_instance.web_server
 └─ Instance usage (Linux, on-demand, t3.micro)   730  hours         $7.59

 aws_db_instance.database
 ├─ Database instance (db.t3.micro, MySQL)         730  hours        $12.41
 └─ Storage (gp2, 20GB)                             20  GB            $2.30

 aws_s3_bucket.storage
 └─ Standard storage                                 0  GB             $0.00

 OVERALL TOTAL                                                        $22.30
```

### Simulate a Cost Change (The Key Demo)

Open `variables.tf` and change `instance_type` from `"t3.micro"` to `"t3.medium"`.

Then run:

```bash
infracost diff --path .
```

You will see a diff showing exactly how much the cost increases — like a Git diff but for money.

### Save Output as JSON (for CI/CD)

```bash
infracost breakdown --path . --format json --out-file infracost-output.json
```

---

## Step 4 — Set Up Git Repository

If starting fresh:

```bash
git init
git add .
git commit -m "Initial commit: Terraform infracost demo project"
```

Push to GitHub:

```bash
git remote add origin https://github.com/FaizanTariq109/Infracost_Demo
git branch -M main
git push -u origin main
```

After making the instance_type change and running infracost diff:

```bash
git add variables.tf
git commit -m "Test: Change instance type from t3.micro to t3.medium to show cost diff"
git push
```

---

## Step 5 — Recording Instructions (for Submission)

To record your terminal session for the project demo:

### Option 1 — OBS Studio (Recommended)

1. Download OBS from https://obsproject.com
2. Add a "Window Capture" or "Display Capture" source
3. Start recording, then run these commands in your terminal:
   ```bash
   terraform init
   infracost breakdown --path .
   # Change instance_type in variables.tf, then:
   infracost diff --path .
   ```
4. Stop recording. Export as MP4.

### Option 2 — Built-in Screen Recorder

- **Windows:** Press `Win + G` to open Xbox Game Bar → click Record
- **Mac:** Press `Cmd + Shift + 5` → select "Record Entire Screen"

### What to Show in the Recording

1. Open the project folder and briefly show the files
2. Run `terraform init`
3. Run `infracost breakdown --path .` — explain the output
4. Edit `variables.tf` to change the instance type
5. Run `infracost diff --path .` — show the cost change highlighted in red/green
6. Show the Git commit with `git log --oneline`

---

## Key Concept — Why This Matters

Without Infracost, a developer writing Terraform has no idea what their infrastructure will cost until the bill arrives. By running `infracost breakdown` before `terraform apply`, the team can:

- Catch expensive resources before they are deployed
- Review cost as part of a pull request review
- Set budget thresholds in CI/CD to block expensive changes automatically

This is the "Shift-Left" principle applied to cloud costs — moving cost awareness from the finance team's monthly review to the engineer's daily workflow.

---

## References

- Infracost Docs: https://www.infracost.io/docs/
- Terraform AWS Provider: https://registry.terraform.io/providers/hashicorp/aws/latest
- FinOps Foundation: https://www.finops.org/
