# Step-1
docker build -t demo-flask-app .

# Push to Container Registry 
docker tag demo-flask-app gcr.io/dauntless-cairn-478121-d1/demo-flask-app
docker push gcr.io/dauntless-cairn-478121-d1/demo-flask-app

gcloud run deploy demo-flask-app --image gcr.io/dauntless-cairn-478121-d1/demo-flask-app --region us-central1


# Push to Artifact Registry 
docker tag demo-flask-app us-east1-docker.pkg.dev/dauntless-cairn-478121-d1/python-apps/demo-flask-app
docker push us-east1-docker.pkg.dev/dauntless-cairn-478121-d1/python-apps/demo-flask-app
us-east1-docker.pkg.dev/dauntless-cairn-478121-d1/python-apps

gcloud run deploy demo-flask-app2 \
--image us-east1-docker.pkg.dev/dauntless-cairn-478121-d1/python-apps/demo-flask-app \
--region us-east1


docker buildx create --use >/dev/null 2>&1 || true
docker buildx inspect --bootstrap

docker buildx build \
  --platform linux/amd64,linux/arm64 \
  -t us-east1-docker.pkg.dev/dauntless-cairn-478121-d1/python-apps/demo-flask-app:latest \
  --push \
  .


  gcloud run deploy demo-flask-app2 \
  --image us-east1-docker.pkg.dev/dauntless-cairn-478121-d1/python-apps/demo-flask-app:latest \
  --region us-east1 --platform managed