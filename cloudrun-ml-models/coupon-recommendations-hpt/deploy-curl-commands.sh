

docker build -t xgboost_coupon_model:v2 .

docker tag xgboost_coupon_model:v2 gcr.io/udemy-mlops/xgboost_coupon_model:v2
docker tag xgboost_coupon_model:v2 us-east1-docker.pkg.dev/dauntless-cairn-478121-d1/xgboost-coupon-model/xgboost:v2

docker push gcr.io/udemy-mlops/xgboost_coupon_model:v2
docker push us-east1-docker.pkg.dev/dauntless-cairn-478121-d1/xgboost-coupon-model/xgboost:v2

gcloud run deploy xgboost-coupon-model --image  gcr.io/udemy-mlops/xgboost_coupon_model:v2 --region us-central1
gcloud run deploy xgboost-coupon-model --image  us-east1-docker.pkg.dev/dauntless-cairn-478121-d1/xgboost-coupon-model/xgboost:v2 --region us-east1

gcloud run revisions list --service xgboost-coupon-model --region us-east1

gcloud run services update-traffic xgboost-coupon-model --to-revisions=xgboost-coupon-model-00002-7tn=90,xgboost-coupon-model-00003-qgn=10 --region us-east1

curl -X POST https://xgboost-coupon-model-dz4ajt2aeq-uc.a.run.app/predict \
-H "Content-Type: application/json" \
-d '{
     "destination": "No Urgent Place",
     "passanger": "Kid(s)",
     "weather": "Sunny",
     "temperature": 80,
     "time": "10AM",
     "coupon": "Bar",
     "expiration": "1d",
     "gender": "Female",
     "age": "21",
     "maritalStatus": "Unmarried partner",
     "has_children": 1,
     "education": "Some college - no degree",
     "occupation": "Unemployed",
     "income": "$37500 - $49999",
     "Bar": "never",
     "CoffeeHouse": "never",
     "CarryAway": "4~8",
     "RestaurantLessThan20": "4~8",
     "Restaurant20To50": "1~3",
     "toCoupon_GEQ15min": 1,
     "toCoupon_GEQ25min": 0,
     "direction_same": 0
}'

docker buildx build \
  --platform linux/amd64,linux/arm64 \
  -t us-east1-docker.pkg.dev/dauntless-cairn-478121-d1/xgboost-coupon-model/xgboost:v2 \
  --push \
  .

    gcloud run deploy xgboost-coupon-model \
  --image us-east1-docker.pkg.dev/dauntless-cairn-478121-d1/xgboost-coupon-model/xgboost:v2 \
  --region us-east1 --platform managed
