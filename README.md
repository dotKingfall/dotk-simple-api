## Ambiente local

Execute `docker compose up -d` na raiz do projeto para subir o PostgreSQL e carregar os dados de exemplo. O serviço `db-init` encerra após concluir a inicialização.

O banco de desenvolvimento inclui duas contas de demonstração com o mesmo nível de acesso. Cada conta tem seu próprio arquivo de seed em `aa_backend/db/seeds/`. O login pela API usará essas contas e ainda será implementado.

| E-mail | Senha local | Catálogo |
| --- | --- | --- |
| `user1@example.com` | `local-demo-one` | Tecnologia e periféricos, casa e cozinha (18 produtos) |
| `user2@example.com` | `local-demo-two` | Vestuário e acessórios, fitness e livros (12 produtos) |

## Contrato da API

O rascunho [OpenAPI](aa_backend/api/openapi.yaml) descreve as rotas de autenticação, pagamentos e webhooks. Os endpoints ainda serão implementados. A rota de webhook está reservada, e os detalhes da notificação dependem do gateway escolhido.

Para visualizar o contrato no Swagger UI, execute na raiz do projeto, no PowerShell:

```powershell
docker run --rm -p 127.0.0.1:8081:8080 -e SWAGGER_JSON=/spec/openapi.yaml -v "${PWD}/aa_backend/api:/spec:ro" swaggerapi/swagger-ui
```

Abra [http://localhost:8081](http://localhost:8081). As rotas e os exemplos aparecem mesmo antes de a API Go estar em execução.

## 8. Utilização de inteligência artificial

| Ferramenta | Etapa | Finalidade e contribuição |
| --- | --- | --- |
| OpenAI Codex | Planejamento | Validar ideias sobre a arquitetura do backend em Go e a divisão das etapas de implementação, considerando o escopo e o prazo do desafio. |
| OpenAI Codex | Configuração do ambiente local e documentação da API | Acelerar a configuração do PostgreSQL com Docker Compose, preparar a execução da migração inicial e da carga dos dados de exemplo, e escrever o contrato OpenAPI inicial. |
| Google Gemini | Preparação dos dados de exemplo | Gerar os dados dos produtos usados no seed do banco de dados. |
