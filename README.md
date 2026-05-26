<h1 align="center">⚙️ Infrastructure Automation Lab</h1>

<p align="center">
  <strong>Production-style automation patterns: real Terraform modules, Ansible roles, Kubernetes manifests, and CI guardrails.</strong>
</p>

<p align="center">
  <img alt="Terraform" src="https://img.shields.io/badge/Terraform-1.9+-7B42BC?style=flat-square&logo=terraform&logoColor=white" />
  <img alt="Ansible" src="https://img.shields.io/badge/Ansible-2.16+-EE0000?style=flat-square&logo=ansible&logoColor=white" />
  <img alt="Kubernetes" src="https://img.shields.io/badge/Kubernetes-1.30+-326CE5?style=flat-square&logo=kubernetes&logoColor=white" />
  <img alt="Docker" src="https://img.shields.io/badge/Docker-2496ED?style=flat-square&logo=docker&logoColor=white" />
  <img alt="License" src="https://img.shields.io/badge/License-MIT-green?style=flat-square" />
</p>

---

## 🎯 Purpose

A hands-on lab demonstrating production-grade infrastructure automation patterns aligned with enterprise cloud and data center operations. Every example is **runnable**, **linted in CI**, and follows current best practices (modules, roles, namespaces, network policies, etc.) — not toy snippets.

## 📂 What's Inside

```text
infra-automation-lab/
├── terraform/
│   ├── modules/network/       # Reusable AWS VPC + subnets module
│   └── environments/dev/      # Example environment consuming the module
├── ansible/
│   ├── roles/baseline/        # Linux hardening role (packages, SSH, sysctl, UFW)
│   ├── inventory/             # Sample inventory
│   └── site.yml               # Top-level playbook
├── docker/
│   └── docker-compose.yml     # Multi-service example
├── kubernetes/
│   └── manifests/             # Namespace, deployment, service, HPA, NetworkPolicy
├── scripts/
│   └── bootstrap.sh           # Idempotent host bootstrap helper
└── .github/workflows/         # tflint, ansible-lint, kubeconform validation
```

## 🚀 Quick Start

### Terraform — provision a dev VPC

```bash
cd terraform/environments/dev
terraform init
terraform plan
terraform apply
```

> Requires AWS credentials. The module is **`count`-safe** — set `subnet_count = 0` to skip subnet creation while reviewing the plan.

### Ansible — apply baseline hardening

```bash
cd ansible
ansible-playbook -i inventory/hosts.ini site.yml --check    # dry run
ansible-playbook -i inventory/hosts.ini site.yml             # apply
```

### Kubernetes — deploy the demo stack

```bash
kubectl apply -k kubernetes/manifests/
kubectl get all -n demo
```

## ✅ CI Validation

Every PR runs:

- `terraform fmt -check` + `terraform validate` + `tflint`
- `ansible-lint` + `yamllint`
- `kubeconform` (Kubernetes manifest validation)
- `hadolint` on Dockerfiles
- `shellcheck` on shell scripts

See `.github/workflows/ci.yml`.

## 🗺️ Roadmap

- [ ] Add Azure equivalent module (resource group + vnet)
- [ ] Add Packer image-build example
- [ ] Add Helm chart for the demo app
- [ ] Add ArgoCD bootstrap manifests
- [ ] Add GitOps demo with Flux

## 📄 License

[MIT](LICENSE) © Mohammed Aboud
