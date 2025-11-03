## Commands for Auto-EKS

```
aws eks update-kubeconfig --region ap-south-1 --name eks-automode
kubectl get all -A
kubectl edit svc argocd-server -n argocd
kubectl edit svc prometheus-kube-prometheus-prometheus -n monitoring
kubectl edit svc prometheus-grafana -n monitoring
kubectl get secret --namespace monitoring prometheus-grafana -o jsonpath="{.data.admin-password}" | base64 --decode ; echo
kubectl patch svc argocd-server -n argocd -p '{"spec": {"type": "NodePort"}}'
```



## Commands to run after code check out
```
terraform init
terraform apply -target=module.vpc --auto-approve
terraform apply -target=module.eks --auto-approve
terraform apply --auto-approve
```

## Find the load balancer DNS and go to the below URL

```
ArgoCD -> http://<LB-DNS>/argocd
Prometheus -> http://<LB-DNS>/prometheus
Grafana -> http://<LB-DNS>/grafana
```
