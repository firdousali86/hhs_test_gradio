🚀 How to Enable It
To make this work, you need to add two Secrets to your GitHub Repository:

Go to your GitHub Repo -> Settings -> Secrets and variables -> Actions -> New repository secret.
Add GOOGLE_API_KEY: Paste your Gemini API Key here.
Add GCP_SA_KEY:
You need a Service Account Key (JSON) from Google Cloud.
If you don't have one, run this to generate it locally (careful with the file!):
bash
gcloud iam service-accounts keys create key.json \
 --iam-account=YOUR-SERVICE-ACCOUNT-EMAIL \
 --project=test-cloud-functions-88fa0
(Replace YOUR-SERVICE-ACCOUNT-EMAIL with the email found in IAM)
Copy the entire content of key.json and paste it into the GitHub Secret.
Once these are set, every push to main will automatically deploy your app!

gcloud iam service-accounts list --project test-cloud-functions-88fa0

gcloud iam service-accounts keys create key.json \
 --iam-account=test-cloud-functions-88fa0@appspot.gserviceaccount.com \
 --project=test-cloud-functions-88fa0
