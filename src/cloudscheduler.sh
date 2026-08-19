#!/bin/bash

# Set variables
REGION="asia-southeast1"   # replace with your desired region
TOPIC="cron-topic"
SUBSCRIPTION="cron-sub"

echo "Setting region to $REGION..."
gcloud config set compute/region "$REGION"

echo "Enabling Cloud Scheduler API..."
gcloud services enable cloudscheduler.googleapis.com

echo "Creating Pub/Sub topic: $TOPIC..."
gcloud pubsub topics create "$TOPIC"

echo "Creating Pub/Sub subscription: $SUBSCRIPTION..."
gcloud pubsub subscriptions create "$SUBSCRIPTION" --topic "$TOPIC"

echo "Creating Cloud Scheduler job..."
gcloud scheduler jobs create pubsub cron-job \
  --schedule="* * * * *" \
  --time-zone="Asia/Kuala_Lumpur" \
  --topic="$TOPIC" \
  --message-body="hello cron!" \
  --location="$REGION"

echo "Waiting for job to run..."
sleep 90

echo "Pulling messages from subscription..."
gcloud pubsub subscriptions pull "$SUBSCRIPTION" --limit=5 --auto-ack
