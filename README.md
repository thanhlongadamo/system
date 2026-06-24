# system

GitOps repo — ArgoCD chỉ watch repo này.

## Cấu trúc

| Folder | Mục đích |
|---|---|
| `bootstrap/` | root Application (app-of-apps), apply tay 1 lần |
| `apps/` | ArgoCD Application cho từng workload |
| `charts/webservice/` | Helm chart dùng chung FE & BE |
| `values/` | Per-service values override |
| `postgres/` | Postgres in-cluster (raw manifest) |

## Tại sao tách 3 repo

- Tách `frontend`/`backend` khỏi `system` để diệt vòng lặp CI: repo bị bump tag (`system`) khác repo trigger build.
- CI không bao giờ chạm cluster — chỉ push image lên GHCR và ghi tag mới vào repo này. ArgoCD tự kéo và apply.

## Bootstrap lần đầu

```bash
kubectl apply -f bootstrap/root.yaml
```

Sau đó theo dõi: `kubectl get applications -n argocd`
