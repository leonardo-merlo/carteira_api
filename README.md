# 💳 Carteira API

API REST de carteira digital desenvolvida em Ruby on Rails. Permite criar usuários, contas bancárias e realizar transferências entre contas com controle de saldo e histórico de transações.

---

## 🚀 Tecnologias

- Ruby on Rails 8.1
- PostgreSQL
- Ruby 3.4

---

### Instalação

```bash
# Clone o repositório
git clone https://github.com/seu-usuario/carteira_api.git
cd carteira_api

# Instale as dependências
bundle install
```

### Configuração do Banco de Dados

Edite o arquivo `config/database.yml` com suas credenciais do PostgreSQL:

```yaml
default: &default
  adapter: postgresql
  username: postgres
  password: sua_senha
  host: localhost

development:
  <<: *default
  database: carteira_api_development

test:
  <<: *default
  database: carteira_api_test
```

### Criando e Migrando o Banco

```bash
rails db:create
rails db:migrate
```

### Subindo o Servidor

```bash
rails s
```

A API estará disponível em `http://localhost:3000`.

---

## 📁 Estrutura do Projeto

```
carteira_api/
├── app/
│   ├── controllers/
│   │   ├── usuarios_controller.rb
│   │   ├── contas_controller.rb
│   │   └── transacoes_controller.rb
│   └── models/
│       ├── usuario.rb
│       ├── conta.rb
│       └── transacao.rb
├── config/
│   ├── routes.rb
│   └── database.yml
└── db/
    ├── migrate/
    └── schema.rb
```

---

## 🗄️ Modelagem do Banco

```
usuarios
├── id
├── nome        (string, obrigatório)
├── email       (string, obrigatório, único)
├── created_at
└── updated_at

contas
├── id
├── numero      (string, obrigatório, único)
├── saldo       (decimal, padrão: 0)
├── usuario_id  (FK → usuarios)
├── created_at
└── updated_at

transacaos
├── id
├── valor            (decimal, obrigatório)
├── tipo             (string, obrigatório)
├── status           (string, padrão: "pendente")
├── conta_origem_id  (FK → contas)
├── conta_destino_id (FK → contas)
├── created_at
└── updated_at
```

---

## 🛣️ Rotas Disponíveis

```
POST   /usuarios                     → Criar usuário
GET    /usuarios/:id/contas          → Listar contas do usuário
POST   /usuarios/:id/contas          → Criar conta para o usuário
GET    /contas/:id                   → Ver detalhes de uma conta
POST   /contas/:id/transferir        → Realizar transferência
GET    /contas/:conta_id/transacoes  → Ver extrato da conta
```

---

## 📬 Exemplos de Uso

### 1. Criar Usuário

```
POST /usuarios
Content-Type: application/json

{
  "usuario": {
    "nome": "João Silva",
    "email": "joao@email.com"
  }
}
```

**Resposta 201:**

```json
{
  "id": 1,
  "nome": "João Silva",
  "email": "joao@email.com",
  "created_at": "2026-03-16T10:00:00.000Z"
}
```

---

### 2. Criar Conta

```
POST /usuarios/1/contas
Content-Type: application/json

{
  "conta": {
    "numero": "001",
    "saldo": 1000
  }
}
```

**Resposta 201:**

```json
{
  "id": 1,
  "numero": "001",
  "saldo": "1000.0",
  "usuario_id": 1
}
```

---

### 3. Listar Contas do Usuário

```
GET /usuarios/1/contas
```

**Resposta 200:**

```json
[
  { "id": 1, "numero": "001", "saldo": "1000.0" },
  { "id": 2, "numero": "002", "saldo": "500.0" }
]
```

---

### 4. Realizar Transferência

```
POST /contas/1/transferir
Content-Type: application/json

{
  "conta_destino_id": 2,
  "valor": 200
}
```

**Resposta 200:**

```json
{
  "mensagem": "Transferência realizada com sucesso"
}
```

**Resposta 422 (saldo insuficiente):**

```json
{
  "erro": "Saldo insuficiente"
}
```

---

### 5. Ver Extrato da Conta

```
GET /contas/1/transacoes
```

**Resposta 200:**

```json
[
  {
    "id": 1,
    "valor": "200.0",
    "tipo": "transferencia",
    "status": "concluida",
    "conta_origem_id": 1,
    "conta_destino_id": 2,
    "created_at": "2026-03-16T10:05:00.000Z"
  }
]
```

---

## 🔒 Regras de Negócio

- Um usuário pode ter múltiplas contas
- Saldo não pode ficar negativo
- Transferências são atômicas — se qualquer etapa falhar, tudo é revertido (ActiveRecord Transaction)
- Número de conta deve ser único
- Email do usuário deve ser único

---

## 🧠 Conceitos Aplicados

- **MVC** — Models, Controllers e rotas separados por responsabilidade
- **ActiveRecord** — ORM para consultas e persistência no banco
- **Migrations** — versionamento do schema do banco de dados
- **Strong Parameters** — proteção contra mass assignment
- **Transactions** — atomicidade em operações financeiras críticas
- **Validações** — integridade dos dados no nível do model
- **Associations** — belongs_to e has_many entre models

---

## 👨‍💻 Autor

Desenvolvido como projeto de estudo para entrevista técnica Full Stack Junior.
