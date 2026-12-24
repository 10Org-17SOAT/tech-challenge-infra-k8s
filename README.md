# tech-challenge-infra-k8s

Infraestrutura Kubernetes (K3s numa EC2) provisionada com Terraform — Tech Challenge FIAP (SOAT 17), Fase 3.

> Este é o README inicial (Marco 1 da Fase 3). A versão completa, com execução, deploy, diagramas e documentação da API, será entregue na [#201](https://github.com/10Org-17SOAT/tech-challenge-17soat/issues/201).

## Propósito

Provisionar, como código, a rede e o cluster Kubernetes onde a aplicação
principal roda na AWS: um cluster K3s de nó único numa EC2 (`t4g.small`, ARM64)
em `us-east-2`.

## Escopo

**É responsabilidade deste repositório:**

- Configuração do Terraform e do estado remoto (bucket S3, em `bootstrap/`)
- Rede: VPC, sub-rede pública, internet gateway e rotas (`network.tf`)
- Security group do K3s: SSH, API do Kubernetes e NodePort da aplicação (`security.tf`)
- EC2 com Elastic IP que instala o K3s no primeiro boot (`ec2.tf`, `user-data.sh`)
- Usuário IAM das pipelines de CI (`bootstrap/`)
- Outputs consumidos pelos outros repositórios (rede e acesso ao cluster)
- Pipeline de CI/CD da infraestrutura (`.github/workflows/`)

**Não é responsabilidade deste repositório:**

- Banco de dados (`tech-challenge-infra-db`)
- Manifests e deploy da aplicação (`tech-challenge-17soat`)
- Função de autenticação (`tech-challenge-lambda`)

## Tecnologias previstas

- Terraform
- AWS (VPC, security group, EC2 + Elastic IP, IAM para o CI, S3 para o estado remoto)
- K3s
- GitHub Actions

## Repositórios do projeto

A solução da Fase 3 está dividida em quatro repositórios, cada um com uma responsabilidade:

| Repositório | Responsabilidade |
|---|---|
| [`tech-challenge-lambda`](https://github.com/10Org-17SOAT/tech-challenge-lambda) | Função serverless de autenticação, em Go: recebe o CPF, consulta o cliente no banco e devolve um JWT |
| [`tech-challenge-infra-k8s`](https://github.com/10Org-17SOAT/tech-challenge-infra-k8s) | Terraform da infraestrutura do cluster: rede (VPC, sub-rede, security group) e cluster K3s numa EC2 com Elastic IP |
| [`tech-challenge-infra-db`](https://github.com/10Org-17SOAT/tech-challenge-infra-db) | Terraform do banco gerenciado: instância RDS PostgreSQL, acesso de rede, parâmetros, credenciais e backup |
| [`tech-challenge-17soat`](https://github.com/10Org-17SOAT/tech-challenge-17soat) | Aplicação principal (API NestJS): código, schema e migrações do banco, imagem Docker e manifests Kubernetes |

Dependências previstas entre eles:

```text
infra-k8s ──(VPC, sub-redes)───────────▶ infra-db
infra-k8s ──(cluster K3s na EC2)───────▶ aplicação
infra-db  ──(endpoint, credenciais)────▶ aplicação, lambda
lambda    ──(JWT do cliente)───────────▶ chamadas às rotas protegidas da aplicação
```

## Fluxo de branches

Os quatro repositórios seguem o mesmo fluxo:

- `develop`: integração; toda mudança entra por Pull Request a partir de uma branch de feature
- `staging`: homologação
- `main`: produção, protegida; só recebe mudanças por Pull Request

## Status

Em construção. O Terraform da rede, da EC2 com K3s e do bootstrap já está
neste repositório; decisões e contratos estão em [`docs/terraform.md`](./docs/terraform.md).
Próximas entregas:

- [#171](https://github.com/10Org-17SOAT/tech-challenge-17soat/issues/171) configurar o Terraform e o estado remoto
- [#172](https://github.com/10Org-17SOAT/tech-challenge-17soat/issues/172) provisionar o cluster (K3s na EC2)
- [#174](https://github.com/10Org-17SOAT/tech-challenge-17soat/issues/174) validar rede, permissões, secrets e conectividade
- [#175](https://github.com/10Org-17SOAT/tech-challenge-17soat/issues/175) documentar outputs e instruções de provisionamento
