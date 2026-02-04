# Planhat Data Export - GitHub Action

This GitHub Action allows team members to easily export Planhat company and opportunity data by simply providing a Company ID.

## 🚀 Quick Start for Team Members

### How to Run the Export

1. **Go to the Actions tab** in this GitHub repository
2. **Click on "Planhat Data Export"** in the left sidebar
3. **Click "Run workflow"** button (top right)
4. **Enter your Company ID** in the input field
5. **Click the green "Run workflow"** button
6. **Wait ~30 seconds** for the workflow to complete
7. **Download your results**:
   - Click on the completed workflow run
   - Scroll to the bottom to find "Artifacts"
   - Download the `planhat-export-{company-id}` file
   - Unzip it to get your JSON file

### What You'll Get

A JSON file containing:
- **Company Data**: Name and custom fields including:
  - Account Next Steps
  - RBAC/SSO Configuration
  - Usage metrics (MAU, Workload %, Code %, etc.)
  - Open WARP tasks
  - Enabled connectors and automation rules
  
- **Opportunity Data**: Name and next steps

---

## 🔧 Setup (One-Time - For Repository Admins)

### Required GitHub Secrets

You need to configure these secrets in your repository:

1. Go to **Settings** → **Secrets and variables** → **Actions**
2. Click **"New repository secret"** and add:

| Secret Name | Description | Example Value |
|-------------|-------------|---------------|
| `PLANHAT_TENANT` | Your Planhat tenant name | `wiz` |
| `PLANHAT_COOKIE` | Your Planhat authentication cookie | `your-cookie-value` |

### How to Get Your Planhat Cookie

1. Log into Planhat in your browser
2. Open Developer Tools (F12)
3. Go to the **Application** or **Storage** tab
4. Find **Cookies** → `https://api.planhat.com`
5. Look for a cookie named `phAuth-{tenant}` (e.g., `phAuth-wiz`)
6. Copy the **Value** and save it as the `PLANHAT_COOKIE` secret

⚠️ **Security Note**: The cookie may expire periodically. If the workflow starts failing, you may need to refresh this secret.

---

## 📋 Finding Your Company ID

You can find the Company ID in Planhat:
- In the company's URL: `https://app.planhat.com/#/companies/{COMPANY_ID}`
- Or ask your Planhat administrator

---

## 🛠️ Troubleshooting

### Workflow fails with authentication error
- The `PLANHAT_COOKIE` secret may have expired
- Re-authenticate to Planhat and update the secret

### No data returned
- Verify the Company ID is correct
- Check that your Planhat user has access to this company

### Need help?
Contact your repository administrator or DevOps team.

---

## 🔒 Security

- Sensitive credentials are stored as GitHub Secrets (encrypted)
- Secrets are never exposed in logs or outputs
- Artifacts are retained for 30 days and then automatically deleted
- Only repository members with appropriate permissions can run the workflow

