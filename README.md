# Help-me

Sistema web para gerenciamento de chamados de TI.

## Sobre o sistema

O **Help-me** permite registrar e acompanhar chamados de TI, indicando o técnico responsável por cada atendimento. Além dos chamados, o sistema gerencia **clientes** e **técnicos**, permitindo categorizar chamados e técnicos por **nível de atendimento**.

### Funcionalidades

- Cadastro, edição, visualização e exclusão de chamados
- Atribuição de técnico responsável e controle de status do chamado
- Cadastro de clientes e técnicos (com formação e nível)
- Classificação de chamados e técnicos por nível de atendimento
- API REST com autenticação JWT para consulta dos chamados

## Tecnologias

- Python 3.11
- Django 5.2.3
- Django REST Framework 3.16
- Simple JWT (autenticação via token)
- SQLite
- Gunicorn
- Docker / Docker Compose

## Estrutura do projeto

```
helpme/
├── app/             # Configurações do projeto Django (settings, urls, templates, static)
├── authentication/  # Endpoints de autenticação JWT
├── chamados/        # Gestão de chamados + API
├── clientes/        # Gestão de clientes (e cadastros de cidade, estado, bairro)
├── tecnicos/        # Gestão de técnicos
├── Dockerfile
├── docker-compose.yml
└── manage.py
```

## Demonstração online

O sistema está disponível em: **www.marcusandradeinfo.com.br/helpme**

Para acessar, use as credenciais de visitante:

| Usuário     | Senha       |
|-------------|-------------|
| `visitante` | `123@Mudar` |

## Executando localmente

### Com Python

```bash
# Clone o repositório
git clone <url-do-repositorio>
cd helpme

# Crie e ative um ambiente virtual
python -m venv venv
source venv/bin/activate      # Linux/macOS
venv\Scripts\activate         # Windows

# Instale as dependências
pip install -r requirements.txt

# Aplique as migrações e crie um superusuário
python manage.py migrate
python manage.py createsuperuser

# Inicie o servidor
python manage.py runserver
```

Acesse em `http://localhost:8000`.

### Com Docker

```bash
docker compose up -d --build
```

A aplicação fica disponível em `http://localhost:8003/helpme/`.

- Com `DJANGO_ENV=production` (definido no `docker-compose.yml`), a aplicação é servida sob o prefixo `/helpme`.
- O banco SQLite é armazenado no volume Docker `helpme_db` (montado em `/app/data`), então os dados persistem entre rebuilds do container.
- As migrações são aplicadas automaticamente ao iniciar o container.

Para migrar um banco existente para o volume:

```bash
docker compose up -d
docker cp db.sqlite3 helpme:/app/data/db.sqlite3
docker compose restart
```

## API de chamados

A API permite consultar os chamados cadastrados. O acesso exige um token JWT.

### 1. Obter o token

`POST https://www.marcusandradeinfo.com.br/api/v1/authentication/token/`

```json
{
  "username": "visitante",
  "password": "123@Mudar"
}
```

Resposta:

```json
{
  "refresh": "<refresh_token>",
  "access": "<access_token>"
}
```

### 2. Consultar os chamados

`GET https://www.marcusandradeinfo.tech/api/v1/chamados/`

Envie o token de acesso no cabeçalho:

```
Authorization: Bearer <access_token>
```

Exemplo com `curl`:

```bash
curl -H "Authorization: Bearer <access_token>" \
     https://www.marcusandradeinfo.tech/api/v1/chamados/
```

### Outros endpoints de autenticação

| Método | Endpoint                                  | Descrição                  |
|--------|-------------------------------------------|----------------------------|
| POST   | `/api/v1/authentication/token/`           | Gera o par de tokens       |
| POST   | `/api/v1/authentication/token/refresh/`   | Renova o token de acesso   |
| POST   | `/api/v1/authentication/token/verify/`    | Verifica se o token é válido |

## Versão

1.0.0
