# Structurizr Open-Core (Self-Hosted)

Structurizr compilado do código-fonte open-core, com **editor DSL integrado no browser**, **gratuito e sem limite de tempo**.

## O que é

[Structurizr](https://structurizr.com/) é uma ferramenta para criar diagramas de arquitetura de software usando o modelo **C4** (Context, Containers, Components, Code) através de código DSL.

Esta imagem Docker é compilada diretamente do [código-fonte open-core](https://github.com/structurizr/structurizr), sem necessidade de licença comercial.

## Funcionalidades

- Editor DSL integrado no browser (código à esquerda, diagrama à direita)
- Múltiplos workspaces (criar/editar/excluir pela interface)
- Diagramas C4: System Context, Container, Component, Deployment, Dynamic
- Explorar modelo interativamente
- Exportar diagramas em PNG/SVG
- Auto-save a cada 5 segundos
- Auto-refresh a cada 2 segundos (configurável)
- 100% offline, sem dependências externas

## Requisitos

- Docker e Docker Compose instalados

## Início rápido

```bash
git clone https://github.com/marccast/structurizr.git
cd structurizr
docker compose -p structurizr build
docker compose -p structurizr up -d
```

Acesse: **http://localhost:8082**

> O primeiro build demora alguns minutos (compila o Java do source). Builds seguintes usam cache.

## Comandos úteis

```bash
# Iniciar
docker compose -p structurizr up -d

# Parar
docker compose -p structurizr down

# Ver logs
docker logs structurizr-app

# Reiniciar (útil para desbloquear workspaces)
docker restart structurizr-app

# Rebuild (após atualizar Dockerfile)
docker compose -p structurizr build --no-cache
docker compose -p structurizr up -d
```

## Estrutura do projeto

```
structurizr/
├── Dockerfile              # Build multi-stage do open-core
├── docker-compose.yml      # Configuração do container
├── workspace/
│   └── structurizr.properties  # Configurações do servidor
└── README.md
```

## Configuração

O arquivo `workspace/structurizr.properties` contém as configurações do servidor:

| Propriedade | Valor | Descrição |
|---|---|---|
| `structurizr.workspaces` | `100` | Número máximo de workspaces |
| `structurizr.autorefreshinterval` | `2000` | Intervalo de auto-refresh (ms) |
| `structurizr.feature.ui.dslEditor` | `true` | Habilita editor DSL no browser |

## Como usar

1. Acesse **http://localhost:8082**
2. Clique em **"New workspace"** para criar um projeto
3. No menu lateral do workspace, clique em **"DSL editor"**
4. Escreva seu código C4/DSL na esquerda
5. Clique no botão **play** (triângulo azul) para renderizar o diagrama

## Portas

A porta padrão mapeada é **8082** (externo) -> **8080** (interno). Para alterar, edite o `docker-compose.yml`:

```yaml
ports:
  - "PORTA_DESEJADA:8080"
```

## Referências

- [Structurizr DSL Language Reference](https://docs.structurizr.com/dsl/language)
- [Structurizr DSL Tutorial](https://docs.structurizr.com/dsl/tutorial)
- [Structurizr DSL Cookbook](https://docs.structurizr.com/dsl/cookbook)
- [C4 Model](https://c4model.com/)
