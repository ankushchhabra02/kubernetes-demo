set -e

NAME="kubernetes-demo-api"
USERNAME="ankushchhabra02"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker image..."
docker build -t $IMAGE .

echo "Pushing Docker image to Docker Hub..."
docker push $IMAGE

echo "Applying Kubernetes deployment..."
kubectl apply -f k8s/deployment.yaml

echo "Applying Kubernetes service..."
kubectl apply -f k8s/service.yaml

echo "Deployment complete."

echo "Getting pods..."
kubectl get pods

echo "Getting services..."
kubectl get services

echo "Fetching the main services..."
kubectl get services $NAME-service