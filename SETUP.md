# 📋 Guia Completo de Instalação e Configuração

## Pré-requisitos

### Sistema Operacional
- Windows 10+, macOS 10.15+, ou Linux (Ubuntu 20.04+)

### Software Necessário
1. **Node.js 18+** - https://nodejs.org/
   ```bash
   node --version  # Verificar instalação
   ```

2. **Git** - https://git-scm.com/
   ```bash
   git --version
   ```

3. **PostgreSQL 14+** (ou usar Supabase)
   ```bash
   psql --version
   ```

### Contas Online
1. **GitHub** - https://github.com
2. **Supabase** - https://supabase.com (PostgreSQL hospedado)
3. **Mercado Pago** - https://www.mercadopago.com.br
4. **Gmail** (para envio de emails)
5. **Vercel** - https://vercel.com (deploy frontend)
6. **Railway ou Render** - Para deploy backend

---

## Step 1: Clonar o Repositório

```bash
git clone https://github.com/surekcalcados/surek.git
cd surek
```

---

## Step 2: Configurar Supabase

### 2.1 Criar Projeto no Supabase

1. Acesse https://supabase.com
2. Clique em "New Project"
3. Preencha:
   - **Name**: surek-calcados
   - **Database Password**: (senha forte)
   - **Region**: South America (São Paulo)
4. Clique "Create new project"
5. Aguarde ~2 minutos

### 2.2 Obter Credenciais

1. Vá para **Settings > Database**
2. Copie:
   - **Connection String**: `postgresql://...`
   - **Host**: `db.xxxxx.supabase.co`
   - **Port**: `5432`
   - **User**: `postgres`
   - **Password**: (sua senha)
   - **Database**: `postgres`

3. Vá para **Settings > API**
4. Copie:
   - **URL**: `https://xxxxx.supabase.co`
   - **anon public**: (chave pública)
   - **service_role secret**: (chave privada)

### 2.3 Executar Schema

1. No Supabase, vá para **SQL Editor**
2. Clique em "New Query"
3. Copie o conteúdo de `database/schema.sql`
4. Cole no editor e clique "Run"
5. Repita para `database/seed.sql`

---

## Step 3: Configurar Mercado Pago

### 3.1 Criar Conta Mercado Pago

1. Acesse https://www.mercadopago.com.br
2. Clique em "Criar conta"
3. Preencha dados (CPF/CNPJ)
4. Aguarde validação (pode levar 24h)

### 3.2 Obter Credenciais

1. Acesse https://www.mercadopago.com.br/developers/panel
2. Vá para **Aplicações**
3. Clique em "Criar aplicação"
4. Preencha:
   - **Nome**: Surek Calçados
   - **Tipo**: Integração web
5. Copie:
   - **Access Token**: (começando com `APP_USR-...`)
   - **Public Key**: (começando com `APP_USR-...`)

### 3.3 Configurar Webhook

1. Em Mercado Pago, vá para **Webhooks**
2. Clique em "Adicionar webhook"
3. URL: `https://seu-dominio.com/api/payments/webhook`
4. Eventos: `payment.created`, `payment.updated`
5. Salve e copie o **Webhook Secret**

---

## Step 4: Configurar Variáveis de Ambiente

```bash
cp .env.example .env
```

Edite `.env` com seus dados:

```bash
# Database
DATABASE_URL=postgresql://postgres:PASSWORD@db.xxxxx.supabase.co:5432/postgres
DB_HOST=db.xxxxx.supabase.co
DB_PORT=5432
DB_USER=postgres
DB_PASSWORD=YOUR_PASSWORD
DB_NAME=postgres

# Supabase
SUPABASE_URL=https://xxxxx.supabase.co
SUPABASE_KEY=YOUR_ANON_KEY
SUPABASE_SERVICE_ROLE_KEY=YOUR_SERVICE_ROLE_KEY

# JWT
JWT_SECRET=sua_chave_secreta_minimo_32_caracteres_aleatorios
JWT_REFRESH_SECRET=outra_chave_secreta_minimo_32_caracteres

# Mercado Pago
MERCADO_PAGO_ACCESS_TOKEN=APP_USR-123456789...
MERCADO_PAGO_PUBLIC_KEY=APP_USR-987654321...
MERCADO_PAGO_WEBHOOK_SECRET=webhook_secret_code

# Email
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=seu_email@gmail.com
SMTP_PASS=sua_senha_app_google
SMTP_FROM=noreply@surekCalculados.com.br

# URLs
APP_URL=http://localhost:3000
API_URL=http://localhost:3001/api
```

### 4.1 Gerar JWT Secret

```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

### 4.2 Configurar Gmail para SMTP

1. Acesse https://myaccount.google.com/security
2. Ative "Autenticação em 2 etapas"
3. Vá para "Senhas de app"
4. Selecione "Mail" e "Windows Computer"
5. Copie a senha gerada para `SMTP_PASS`

---

## Step 5: Instalar Dependências

### Backend

```bash
cd backend
npm install
```

### Frontend

```bash
cd ../frontend
npm install
```

---

## Step 6: Iniciar Aplicação

### Terminal 1 - Backend

```bash
cd backend
npm run dev
# Você verá: Server running on http://localhost:3001
```

### Terminal 2 - Frontend

```bash
cd frontend
npm run dev
# Você verá: Local: http://localhost:3000
```

### Verificar Instalação

1. **Backend**: https://localhost:3001/api/health
2. **Frontend**: http://localhost:3000
3. **Admin**: http://localhost:3000/admin
   - Email: admin@surekCalculados.com.br
   - Senha: surek2026

---

## Step 7: Teste de Pagamento

### PIX
- Gere um QR Code e escaneie
- PIX instântaneo

### Cartão de Crédito (Teste)
- Número: `4111 1111 1111 1111`
- Vencimento: `11/25`
- CVV: `123`
- Nome: `Teste Aprovado`

### Boleto
- Código gerado automaticamente
- Válido por 3 dias

---

## Troubleshooting

### Erro: "Cannot find module 'express'"

```bash
cd backend
rm -rf node_modules package-lock.json
npm install
```

### Erro: "ECONNREFUSED" ao conectar banco

1. Verifique `DATABASE_URL` no `.env`
2. Teste conexão:
   ```bash
   psql "postgresql://user:password@host:5432/database"
   ```
3. Verifique firewall do Supabase

### Erro: "404 Not Found" na API

1. Verifique se backend está rodando (`npm run dev`)
2. Verifique URL no `.env.local` do frontend
3. Limpe cache: `Ctrl+Shift+Delete`

### Erro: "Mercado Pago: unauthorized_client"

1. Verifique `MERCADO_PAGO_ACCESS_TOKEN`
2. Token expirou? Regenere em Mercado Pago
3. Verifique se é Access Token (não Public Key)

---

## Deploy em Produção

### Frontend - Vercel

1. **Push para GitHub**
   ```bash
   git add .
   git commit -m "Initial commit"
   git push origin main
   ```

2. **Conectar Vercel**
   - Acesse https://vercel.com
   - Clique "Import Project"
   - Selecione repositório `surekcalcados/surek`
   - Selecione pasta: `frontend`
   - Adicione variáveis de ambiente:
     - `REACT_APP_API_URL`: sua URL de produção
     - `REACT_APP_MERCADO_PAGO_PUBLIC_KEY`: chave pública
   - Clique "Deploy"

### Backend - Railway

1. **Criar projeto Railway**
   - Acesse https://railway.app
   - Clique "New Project"
   - Selecione "Deploy from GitHub"

2. **Configurar variáveis**
   - Vá para "Variables"
   - Adicione todas as variáveis de `.env`

3. **Deploy**
   ```bash
   npm run build
   # Railway fará deploy automaticamente
   ```

---

## Próximos Passos

1. ✅ Alterar senha do admin
2. ✅ Configurar domínio customizado
3. ✅ Ativar SSL/HTTPS
4. ✅ Configurar analytics
5. ✅ Configurar CDN para imagens
6. ✅ Backup automático
7. ✅ Monitoramento e alertas

---

## Suporte

- Email: surekdvcaixas@gmail.com
- WhatsApp: (46) 99981-0349
- Documentação: https://github.com/surekcalcados/surek/wiki

---

**Boa sorte! 🚀**
