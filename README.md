# RunnerOneTMS

## Sistema de Gerenciamento de Transportes

O **RunnerOneTMS** é um sistema de gerenciamento de transportes (Transportation Management System – TMS), desenvolvido com o objetivo de auxiliar no controle e gerenciamento das operações logísticas de uma empresa.

A aplicação permite centralizar informações relacionadas a clientes, motoristas, veículos e pedidos de transporte, além de disponibilizar indicadores operacionais e relatórios gerenciais.

O projeto foi desenvolvido utilizando uma arquitetura separada entre frontend e backend, com comunicação por meio de uma API REST e armazenamento de dados em PostgreSQL.

---

## 1. Tecnologias Utilizadas

### Frontend

- React 18
- TypeScript
- Vite
- React Router DOM
- Axios
- Lucide React

### Backend

- Node.js
- Express
- TypeScript
- Knex.js
- JSON Web Token (JWT)
- Bcrypt.js
- Zod
- Helmet
- CORS

### Banco de Dados

- PostgreSQL

---

## 2. Estrutura do Projeto

O projeto está organizado em diretórios que separam as responsabilidades da aplicação.

```text
RunnerOneTMS/
│
├── README.md
├── package.json
│
└── runner-one-tms/
    │
    ├── backend/
    │   ├── src/
    │   │   ├── config/
    │   │   ├── controllers/
    │   │   ├── database/
    │   │   │   ├── migrations/
    │   │   │   └── seeds/
    │   │   ├── middlewares/
    │   │   ├── routes/
    │   │   ├── schemas/
    │   │   ├── tests/
    │   │   ├── app.ts
    │   │   └── server.ts
    │   │
    │   ├── .env.example
    │   ├── knexfile.ts
    │   └── package.json
    │
    └── frontend/
        ├── src/
        │   ├── components/
        │   ├── contexts/
        │   ├── pages/
        │   ├── services/
        │   ├── styles/
        │   ├── types/
        │   ├── App.tsx
        │   └── main.tsx
        │
        ├── .env.example
        ├── index.html
        ├── package.json
        └── vite.config.ts
```

### 2.1 Descrição dos principais diretórios

| Diretório/Arquivo | Descrição |
|---|---|
| `backend/` | Contém o código responsável pelo processamento das regras de negócio e disponibilização da API. |
| `backend/src/config/` | Configurações do banco de dados e variáveis de ambiente. |
| `backend/src/controllers/` | Controladores responsáveis pelo processamento das requisições. |
| `backend/src/database/migrations/` | Arquivos responsáveis pela criação e alteração da estrutura do banco de dados. |
| `backend/src/database/seeds/` | Arquivos utilizados para inserir dados iniciais e de demonstração. |
| `backend/src/middlewares/` | Middlewares de autenticação e tratamento de erros. |
| `backend/src/routes/` | Definição das rotas disponibilizadas pela API. |
| `backend/src/schemas/` | Esquemas utilizados para validação dos dados recebidos. |
| `backend/src/tests/` | Testes automatizados da API. |
| `backend/src/app.ts` | Configuração da aplicação Express e registro das rotas e middlewares. |
| `backend/src/server.ts` | Inicialização do servidor backend. |
| `backend/knexfile.ts` | Configuração do Knex.js e conexão com o PostgreSQL. |
| `frontend/` | Contém o código responsável pela interface gráfica do sistema. |
| `frontend/src/components/` | Componentes reutilizáveis da interface. |
| `frontend/src/contexts/` | Gerenciamento de contextos globais da aplicação, incluindo autenticação. |
| `frontend/src/pages/` | Telas e páginas do sistema. |
| `frontend/src/services/` | Serviços responsáveis pela comunicação com a API. |
| `frontend/src/styles/` | Arquivos de estilização da aplicação. |
| `frontend/src/types/` | Definições de tipos utilizados no TypeScript. |
| `frontend/src/App.tsx` | Configuração das rotas e estrutura principal da aplicação. |
| `frontend/src/main.tsx` | Ponto de entrada da aplicação frontend. |
| `frontend/vite.config.ts` | Configuração do servidor de desenvolvimento Vite. |

---

## 3. Funcionalidades do Sistema

O RunnerOneTMS disponibiliza os seguintes módulos:

### 3.1 Autenticação e gerenciamento de usuários

- Autenticação por e-mail e senha.
- Controle de acesso utilizando JWT.
- Cadastro de usuários.
- Recuperação e redefinição de senha.
- Gerenciamento das informações do perfil.

### 3.2 Dashboard

- Visualização de indicadores operacionais.
- Acompanhamento de pedidos em andamento.
- Consulta de pedidos entregues e atrasados.
- Indicadores de clientes, motoristas e veículos disponíveis.
- Visualização dos pedidos recentes.

### 3.3 Gerenciamento de clientes

- Cadastro de clientes.
- Consulta de clientes cadastrados.
- Atualização de informações.
- Desativação de registros.

### 3.4 Gerenciamento de motoristas

- Cadastro de motoristas.
- Consulta de informações cadastrais.
- Atualização de dados e informações da CNH.
- Controle de disponibilidade.

### 3.5 Gerenciamento de veículos

- Cadastro de veículos.
- Consulta de veículos cadastrados.
- Atualização de informações.
- Controle de disponibilidade e manutenção.

### 3.6 Gerenciamento de pedidos

- Cadastro de pedidos de transporte.
- Associação de clientes, motoristas e veículos.
- Consulta e atualização dos pedidos.
- Atualização do status das operações.
- Registro do histórico de alterações de status.

### 3.7 Relatórios gerenciais

- Consulta de pedidos por período.
- Filtragem por status.
- Visualização de indicadores de quantidade, peso e valor de frete.
- Exportação dos resultados em formato CSV.

---

# 4. Instruções para Configuração e Execução

Esta seção apresenta os procedimentos necessários para preparar o ambiente, configurar o banco de dados e executar o RunnerOneTMS localmente.

## 4.1 Dependências necessárias

Antes de iniciar a instalação, certifique-se de que os seguintes softwares estejam disponíveis no computador:

| Dependência | Finalidade |
|---|---|
| Node.js | Ambiente de execução do backend e das ferramentas frontend. |
| npm | Gerenciador de pacotes e dependências do projeto. |
| PostgreSQL | Sistema gerenciador do banco de dados. |
| Navegador web | Acesso à interface do sistema. |
| Visual Studio Code (opcional) | Edição e manutenção do código-fonte. |

Também é necessário possuir acesso ao terminal do sistema operacional para executar os comandos de instalação e inicialização.

**Observação:** o projeto não fixa uma versão mínima do Node.js nos arquivos de configuração. Recomenda-se utilizar uma versão LTS compatível com as dependências instaladas.

## 4.2 Obtenção do código-fonte

O código-fonte pode ser obtido diretamente pelo GitHub:

https://github.com/Higor91423/RunnerOneTMS

Para clonar o repositório, execute:

```bash
git clone https://github.com/Higor91423/RunnerOneTMS.git
```

Em seguida, entre no diretório principal do repositório:

```bash
cd RunnerOneTMS
```

A aplicação está localizada dentro do diretório `runner-one-tms`.

## 4.3 Configuração do banco de dados

O RunnerOneTMS utiliza o PostgreSQL para armazenar as informações da aplicação.

O gerenciamento da estrutura do banco é realizado por meio do Knex.js, utilizando migrations para criação das tabelas e seeds para inserção dos dados iniciais.

### Passo 1 – Criar o banco de dados

Abra o PostgreSQL por meio do pgAdmin ou de outro cliente de sua preferência.

Crie um banco de dados com o seguinte nome:

```sql
CREATE DATABASE runner_one_db;
```

### Passo 2 – Configurar a conexão

As informações de conexão são definidas por meio das variáveis de ambiente do backend.

Acesse:

```text
runner-one-tms/backend/
```

Crie um arquivo chamado `.env`, utilizando o arquivo `.env.example` como modelo.

Configure as seguintes variáveis:

```dotenv
NODE_ENV=development
PORT=3333

DB_HOST=127.0.0.1
DB_PORT=5432
DB_USER=postgres
DB_PASSWORD=sua_senha_postgres
DB_NAME=runner_one_db

JWT_SECRET=substitua_por_uma_chave_secreta_longa_e_aleatoria
JWT_EXPIRES_IN=8h

ALLOW_PUBLIC_REGISTRATION=true
```

Substitua `DB_PASSWORD` pela senha configurada no PostgreSQL.

A variável `JWT_SECRET` deve possuir pelo menos 16 caracteres e ser substituída por uma chave secreta própria.

### Descrição das variáveis

| Variável | Descrição |
|---|---|
| `NODE_ENV` | Define o ambiente de execução. |
| `PORT` | Porta utilizada pelo backend. |
| `DB_HOST` | Endereço do servidor PostgreSQL. |
| `DB_PORT` | Porta de conexão com o PostgreSQL. |
| `DB_USER` | Usuário de acesso ao banco. |
| `DB_PASSWORD` | Senha do usuário do banco. |
| `DB_NAME` | Nome do banco de dados. |
| `JWT_SECRET` | Chave utilizada para assinatura dos tokens de autenticação. |
| `JWT_EXPIRES_IN` | Tempo de validade dos tokens. |
| `ALLOW_PUBLIC_REGISTRATION` | Controla a configuração de cadastro público de usuários. |

### Passo 3 – Criar as tabelas

As tabelas são criadas automaticamente pelas migrations existentes no backend.

Não é necessário importar um arquivo SQL manualmente.

A estrutura inicial contempla as seguintes tabelas:

- `users`
- `clients`
- `drivers`
- `vehicles`
- `orders`
- `order_status_history`

As migrations também definem as chaves primárias, relacionamentos, restrições e campos de cada tabela.

---

## 4.4 Configuração e execução do Backend

O backend é responsável pelo processamento das requisições, autenticação dos usuários, execução das regras de negócio e comunicação com o banco de dados.

### Passo 1 – Acessar o diretório

No terminal, execute:

```bash
cd runner-one-tms/backend
```

### Passo 2 – Instalar as dependências

Execute:

```bash
npm install
```

Esse comando instala as bibliotecas necessárias para o funcionamento da API.

### Passo 3 – Executar as migrations

Após configurar o banco de dados e o arquivo `.env`, execute:

```bash
npm run migrate:latest
```

Esse comando aplica as migrations disponíveis e cria as tabelas necessárias para o funcionamento do sistema.

### Passo 4 – Inserir os dados iniciais

Para inserir os dados de demonstração, execute:

```bash
npm run seed:run
```

O processo cadastra usuários, clientes, motoristas, veículos e pedidos de exemplo.

**Atenção:** o seed atual limpa os registros existentes nas tabelas antes de inserir os dados de demonstração. Portanto, deve ser utilizado somente em um banco de desenvolvimento ou demonstração cujos dados possam ser descartados.

### Passo 5 – Inicializar o servidor

Execute:

```bash
npm run dev
```

O servidor backend será iniciado na porta `3333`.

A mensagem de inicialização deverá indicar que a API está em execução.

### Verificação do backend

Para verificar se o servidor está funcionando, acesse:

```text
http://localhost:3333/health
```

A API deverá retornar uma resposta JSON indicando o status `OK` do sistema.

A base das rotas da API está disponível em:

```text
http://localhost:3333/api
```

---

## 4.5 Configuração e execução do Frontend

O frontend é responsável pela interface gráfica e pela interação dos usuários com as funcionalidades do RunnerOneTMS.

### Passo 1 – Abrir um novo terminal

Mantenha o backend em execução e abra outra janela do terminal.

### Passo 2 – Acessar o diretório

Execute:

```bash
cd runner-one-tms/frontend
```

### Passo 3 – Instalar as dependências

Execute:

```bash
npm install
```

Esse comando instala as bibliotecas necessárias para a interface, incluindo React, React Router DOM, Axios e Vite.

### Passo 4 – Configurar a URL da API

Na pasta `frontend`, crie um arquivo `.env` com base no `.env.example`.

Configure a variável:

```dotenv
VITE_API_URL=http://localhost:3333/api
```

Essa variável define o endereço utilizado pelo frontend para realizar as requisições ao backend.

### Passo 5 – Inicializar a aplicação

Execute:

```bash
npm run dev
```

O servidor de desenvolvimento do Vite será iniciado na porta `5173`.

---

## 4.6 Acesso ao sistema

Após iniciar corretamente o backend e o frontend, a aplicação estará disponível no navegador.

**Endereço de acesso:**

```text
http://localhost:5173
```

A tela inicial apresentará o formulário de autenticação do RunnerOneTMS.

### Credenciais de demonstração

Após executar o seed inicial, podem ser utilizadas as seguintes credenciais:

| Perfil | E-mail | Senha |
|---|---|---|
| Administrador | admin@runnerone.com.br | Runner@2026 |
| Operador | operador@runnerone.com.br | Runner@2026 |

Essas credenciais são destinadas exclusivamente ao ambiente de demonstração criado pelo seed.

Em ambientes reais, as senhas devem ser alteradas e as credenciais de demonstração não devem ser utilizadas.

---

## 4.7 Encerramento da aplicação

Para interromper os servidores, acesse os terminais em que cada aplicação está sendo executada e pressione:

```text
CTRL + C
```

O procedimento deve ser realizado tanto no terminal do backend quanto no terminal do frontend.

---

# 5. Comandos Disponíveis

### Backend

| Comando | Finalidade |
|---|---|
| `npm install` | Instala as dependências do backend. |
| `npm run dev` | Inicializa o servidor em desenvolvimento. |
| `npm run build` | Executa a compilação TypeScript. |
| `npm run migrate:latest` | Executa as migrations pendentes. |
| `npm run migrate:rollback` | Reverte o último lote de migrations. |
| `npm run seed:run` | Executa os seeds de dados iniciais. |
| `npm test` | Executa os testes automatizados. |

### Frontend

| Comando | Finalidade |
|---|---|
| `npm install` | Instala as dependências do frontend. |
| `npm run dev` | Inicializa o servidor de desenvolvimento. |
| `npm run build` | Verifica o TypeScript e gera a versão de produção do frontend. |
| `npm run preview` | Disponibiliza uma pré-visualização da versão compilada. |

---

# 6. Segurança e Configurações Importantes

O RunnerOneTMS utiliza mecanismos de segurança para proteger o acesso às funcionalidades e aos dados da aplicação.

Entre os recursos implementados estão:

- Autenticação baseada em JSON Web Token (JWT).
- Criptografia de senhas utilizando Bcrypt.
- Middleware para validação de autenticação.
- Controle de permissões por perfil de usuário.
- Validação de dados utilizando Zod.
- Helmet para configuração de cabeçalhos HTTP de segurança.

Os arquivos `.env` armazenam informações sensíveis, como credenciais do banco de dados e chaves de autenticação.

Esses arquivos não devem ser publicados no GitHub. Somente os arquivos `.env.example`, contendo valores ilustrativos, devem ser disponibilizados no repositório.

As credenciais de demonstração também devem ser substituídas antes de qualquer utilização em ambiente real.

---

# 7. Considerações Finais

O RunnerOneTMS foi desenvolvido para centralizar e facilitar o gerenciamento das atividades relacionadas ao transporte e à logística.

A separação entre frontend, backend e banco de dados permite organizar as responsabilidades da aplicação e facilita futuras evoluções e manutenções.

Este documento apresenta as principais informações sobre a estrutura do projeto, suas tecnologias e os procedimentos necessários para configuração e execução local do sistema.
