# 🚀 SUREK CALÇADOS - E-COMMERCE PROFISSIONAL COMPLETO

## 📋 ÍNDICE

1. [Visão Geral](#visão-geral)
2. [Arquitetura](#arquitetura)
3. [Pré-requisitos](#pré-requisitos)
4. [Instalação Passo a Passo](#instalação-passo-a-passo)
5. [Configuração](#configuração)
6. [Uso e Testes](#uso-e-testes)
7. [Estrutura de Pastas](#estrutura-de-pastas)
8. [API REST](#api-rest)
9. [Deploy](#deploy)
10. [Troubleshooting](#troubleshooting)

---

## 🎯 Visão Geral

**Surek Calçados** é uma plataforma de e-commerce profissional e completa com:

✅ **Frontend**: React 18 + Tailwind CSS + Zustand  
✅ **Backend**: Node.js + Express + PostgreSQL  
✅ **Autenticação**: JWT + Refresh Token + Bcrypt  
✅ **Pagamentos**: Integração Mercado Pago (PIX, Cartão, Boleto)  
✅ **Armazenamento**: Supabase Storage para imagens  
✅ **Emails**: Nodemailer com templates  
✅ **Banco de Dados**: PostgreSQL com 15+ tabelas  
✅ **Admin**: Painel administrativo completo  
✅ **SEO**: Meta tags, Open Graph, Schema.org  
✅ **Performance**: Lazy loading, cache, compressão  
✅ **Segurança**: Helmet, Rate Limit, CORS, bcrypt  
✅ **Responsividade**: Mobile, Tablet, Desktop  

---

## 🏗️ Arquitetura

```
SUREK STORE
├── Frontend (React)
│   ├── Pages (Home, Products, Cart, Checkout, Admin)
│   ├── Components (Header, Footer, ProductCard)
│   ├── Services (API calls)
│   ├── Store (Zustand state management)
│   └── Styles (Tailwind CSS)
│
├── Backend (Node.js + Express)
│   ├── Controllers (Auth, Products, Orders, Payments)
│   ├── Routes (API endpoints)
│   ├── Middleware (Authentication, Authorization)
│   ├── Services (Business logic)
│   ├── Utils (JWT, Hash, Validators)
│   └── Config (Database, Supabase, Mercado Pago)
│
├── Database (PostgreSQL)
│   ├── Users
│   ├── Products
│   ├── Orders
│   ├── Payments
│   ├── Reviews
│   ├── Categories
│   └── Analytics
│
└── Deployment
    ├── Frontend → Vercel
    ├── Backend → Railway/Render
    └── Database → Supabase
```

---

## 📦 Pré-requisitos

### Sistema Operacional
- Windows 10+, macOS 10.15+, ou Linux (Ubuntu 20.04+)

### Software Obrigatório
```bash
# Node.js 18+
node --version  # v18.0.0 ou superior

# NPM ou Yarn
npm --version   # v9.0.0 ou superior

# Git
git --version
```

**Download:**
- Node.js: https://nodejs.org/
- Git: https://git-scm.com/

### Contas Online
1. **GitHub** - https://github.com (repositório)
2. **Supabase** - https://supabase.com (PostgreSQL hospedado)
3. **Mercado Pago** - https://www.mercadopago.com.br (pagamentos)
4. **Gmail** - Conta Google (emails)
5. **Vercel** - https://vercel.com (deploy frontend)
6. **Railway/Render** - Deploy backend

---

## 🔧 Instalação Passo a Passo

### PASSO 1: Clonar Repositório

```bash
git clone https://github.com/surekcalcados/surek.git
cd surek
```

### PASSO 2: Configurar Supabase (PostgreSQL)

#### 2.1 Criar Projeto
1. Acesse https://supabase.com
2. Clique "New Project"
3. Preencha:
   - **Name**: surek-calcados
   - **Database Password**: [Senha forte]
   - **Region**: South America (São Paulo)
4. Clique "Create new project"
5. Aguarde ~2 minutos

#### 2.2 Obter Credenciais

**Copie as credenciais:**
1. Vá para **Settings > Database**
   ```
   Host: db.xxxxx.supabase.co
   Port: 5432
   User: postgres
   Password: [sua senha]
   Database: postgres
   Connection String: postgresql://postgres:password@db.xxxxx.supabase.co:5432/postgres
   ```

2. Vá para **Settings > API**
   ```
   URL: https://xxxxx.supabase.co
   anon public: [chave pública]
   service_role secret: [chave privada]
   ```

#### 2.3 Executar Schema do Banco

1. No Supabase, vá para **SQL Editor**
2. Clique "New Query"
3. Cole o conteúdo de `database/schema.sql`
4. Clique "Run"
5. Repita para `database/seed.sql`

### PASSO 3: Configurar Mercado Pago

#### 3.1 Criar Conta
1. Acesse https://www.mercadopago.com.br
2. Clique "Criar conta"
3. Preencha dados (CPF/CNPJ)
4. Aguarde validação (pode levar 24h)

#### 3.2 Obter Credenciais

1. Acesse https://www.mercadopago.com.br/developers/panel
2. Vá para **Aplica\u00e7ões**
3. Clique "Criar aplica\u00e7\u00e3o"
4. Preencha:
   - **Nome**: Surek Cal\u00e7ados
   - **Tipo**: Integra\u00e7\u00e3o web
5. Copie:
   ```
   ACCESS_TOKEN: APP_USR-...
   PUBLIC_KEY: APP_USR-...
   ```

#### 3.3 Configurar Webhook

1. Vá para **Webhooks**
2. Clique "Adicionar webhook"
3. URL: `https://seu-dominio.com/api/payments/webhook`
4. Eventos: `payment.created`, `payment.updated`
5. Copie o **Webhook Secret**

### PASSO 4: Configurar Gmail (Emails)

1. Acesse https://myaccount.google.com/security
2. Ative "Autentica\u00e7\u00e3o em 2 etapas"
3. Vá para "Senhas de app"
4. Selecione:
   - App: Mail
   - Device: Windows Computer
5. Copie a senha gerada (será seu SMTP_PASS)

### PASSO 5: Configurar Variáveis de Ambiente

```bash
cp .env.example .env
```

Edite `.env` com suas credenciais:

```bash
# ============================================
# BACKEND - PORT
# ============================================
PORT=3001
NODE_ENV=development

# ============================================
# DATABASE - PostgreSQL/Supabase
# ============================================
DATABASE_URL=postgresql://postgres:PASSWORD@db.xxxxx.supabase.co:5432/postgres
DB_HOST=db.xxxxx.supabase.co
DB_PORT=5432
DB_USER=postgres
DB_PASSWORD=SUA_SENHA
DB_NAME=postgres

# ============================================
# JWT TOKENS
# ============================================
JWT_SECRET=sua_chave_secreta_minimo_32_caracteres_aleatorios
JWT_REFRESH_SECRET=outra_chave_secreta_minimo_32_caracteres
JWT_EXPIRE=7d
JWT_REFRESH_EXPIRE=30d

# ============================================
# SUPABASE
# ============================================
SUPABASE_URL=https://xxxxx.supabase.co
SUPABASE_KEY=SUA_CHAVE_PUBLICA
SUPABASE_SERVICE_ROLE_KEY=SUA_CHAVE_PRIVADA

# ============================================
# MERCADO PAGO
# ============================================
MERCADO_PAGO_ACCESS_TOKEN=APP_USR-123456789...
MERCADO_PAGO_PUBLIC_KEY=APP_USR-987654321...
MERCADO_PAGO_WEBHOOK_SECRET=webhook_secret_code

# ============================================
# EMAIL (Gmail)
# ============================================
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=seu_email@gmail.com
SMTP_PASS=sua_senha_app_google
SMTP_FROM=noreply@surekCalculados.com.br

# ============================================
# URLS
# ============================================
APP_URL=http://localhost:3000
API_URL=http://localhost:3001/api

# ============================================
# ADMIN
# ============================================
ADMIN_PASSWORD=surek2026
```

**Gerar JWT Secret (copiar comando inteiro):**
```bash
node -e "console.log(require('crypto').randomBytes(32).toString('hex'))"
```

### PASSO 6: Instalar Dependências

#### Backend
```bash
cd backend
npm install
```

#### Frontend
```bash
cd ../frontend
npm install
```

### PASSO 7: Iniciar Aplicação

#### Terminal 1 - Backend
```bash
cd backend
npm run dev
# Resultado esperado:
# 🚀 Servidor rodando em http://localhost:3001
```

#### Terminal 2 - Frontend
```bash
cd frontend
npm run dev
# Resultado esperado:
# Local: http://localhost:3000
```

### PASSO 8: Verificar Instalação

✅ **Backend Health Check**
```bash
curl http://localhost:3001/api/health
```

Resposta esperada:
```json
{"status":"OK","timestamp":"2026-06-19T20:00:00.000Z","uptime":10.5}
```

✅ **Frontend**
Abra: http://localhost:3000

---

## 🔐 Credenciais Padrão

### Admin
```
Email: admin@surekCalculados.com.br
Senha: surek2026
```

### Cliente Teste
```
Email: cliente@test.com.br
Senha: teste123456
```

---

## 💳 Testar Pagamentos (Sandbox Mercado Pago)

### Cartão de Crédito (APROVADO)
```
Número: 4111 1111 1111 1111
Vencimento: 11/25
CVV: 123
Nome: Teste Aprovado
```

### PIX
- Sistema gera QR Code automaticamente
- Você pode simular pagamento no app Mercado Pago

### Boleto
- Código gerado automaticamente
- Válido por 3 dias

---

## 📁 Estrutura de Pastas

```
surek/
├── backend/
│   ├── src/
│   │   ├── app.js                      # Aplicação Express
│   │   ├── config/
│   │   │   ├── database.js            # Conexão PostgreSQL
│   │   │   ├── supabase.js            # Cliente Supabase
│   │   │   └── mercadopago.js         # Configuração MP
│   │   ├── controllers/
│   │   │   ├── authController.js      # Auth logic
│   │   │   ├── productController.js   # Produtos
│   │   │   ├── orderController.js     # Pedidos
│   │   │   └── paymentController.js   # Pagamentos
│   │   ├── routes/
│   │   │   ├── authRoutes.js
│   │   │   ├── productRoutes.js
│   │   │   ├── orderRoutes.js
│   │   │   └── paymentRoutes.js
│   │   ├── middleware/
│   │   │   ├── authMiddleware.js      # JWT validation
│   │   │   └── errorHandler.js
│   │   ├── utils/
│   │   │   ├── jwt.js                 # Token generation
│   │   │   ├── hash.js                # Bcrypt
│   │   │   └── validators.js          # Validações
│   │   └── services/
│   │       ├── authService.js
│   │       ├── productService.js
│   │       └── paymentService.js
│   ├── package.json
│   ├── .env
│   └── .gitignore
│
├── frontend/
│   ├── src/
│   │   ├── main.jsx                   # Entry point
│   │   ├── App.jsx                    # App component
│   │   ├── index.css                  # Tailwind styles
│   │   ├── components/
│   │   │   ├── Header.jsx
│   │   │   ├── Footer.jsx
│   │   │   ├── ProductCard.jsx
│   │   │   └── Cart.jsx
│   │   ├── pages/
│   │   │   ├── HomePage.jsx
│   │   │   ├── ProductsPage.jsx
│   │   │   ├── CartPage.jsx
│   │   │   ├── CheckoutPage.jsx
│   │   │   ├── LoginPage.jsx
│   │   │   ├── RegisterPage.jsx
│   │   │   ├── ProfilePage.jsx
│   │   │   └── AdminDashboard.jsx
│   │   ├── services/
│   │   │   ├── api.js                 # Axios instance
│   │   │   └── services.js            # API calls
│   │   ├── store/
│   │   │   └── useStore.js            # Zustand state
│   │   └── routes/
│   │       └── AppRoutes.jsx
│   ├── public/
│   ├── index.html
│   ├── vite.config.js
│   ├── package.json
│   ├── .env.example
│   └── .eslintrc.json
│
├── database/
│   ├── schema.sql                     # Schema PostgreSQL
│   └── seed.sql                       # Dados iniciais
│
├── .env.example
├── .gitignore
├── package.json                       # Root package
├── README.md
├── SETUP.md                          # Este arquivo!
└── INSTALL.md
```

---

## 🔗 API REST Endpoints

### Autenticação
```
POST /api/auth/register
Body: { name, email, password, phone }

POST /api/auth/login
Body: { email, password }

POST /api/auth/refresh
Body: { refreshToken }

POST /api/auth/logout
```

### Produtos
```
GET /api/products?page=1&limit=12&search=termo&sort=price_asc
GET /api/products/:id
POST /api/products (admin)
PUT /api/products/:id (admin)
DELETE /api/products/:id (admin)
```

### Pedidos
```
GET /api/orders
GET /api/orders/:id
POST /api/orders
PUT /api/orders/:id/status (admin)
```

### Pagamentos
```
POST /api/payments/process
POST /api/payments/webhook (Mercado Pago)
GET /api/payments/:id
```

---

## 🚀 Deploy em Produção

### Frontend - Vercel

```bash
# 1. Push para GitHub
git add .
git commit -m "Deploy version 1.0"
git push origin main

# 2. Conectar Vercel
# - Acesse https://vercel.com
# - Clique "Import Project"
# - Selecione repositório
# - Root Directory: frontend
# - Variáveis:
#   VITE_API_URL=https://sua-api.com/api
#   VITE_MERCADO_PAGO_PUBLIC_KEY=...
# - Deploy
```

### Backend - Railway

```bash
# 1. Push para GitHub
git push origin main

# 2. Railway
# - Acesse https://railway.app
# - New Project → Import from GitHub
# - Selecione repositório
# - Adicione variáveis de ambiente
# - Deploy automático
```

---

## 🐛 Troubleshooting

### Erro: "Cannot find module 'express'"
```bash
cd backend
rm -rf node_modules package-lock.json
npm install
```

### Erro: "ECONNREFUSED" - Banco não conecta
```bash
# Verificar credenciais no .env
# Testar conexão:
psql "postgresql://user:password@host:5432/database"

# Se não funcionar:
# 1. Verifique se host está correto
# 2. Verifique firewall do Supabase
# 3. Reset senha no Supabase
```

### Erro: "404 Not Found" na API
```bash
# 1. Verifique se backend está rodando
# 2. Verifique VITE_API_URL no frontend/.env.local
# 3. Limpe cache: Ctrl+Shift+Delete
# 4. Reinicie servidor
```

### Erro: "Mercado Pago unauthorized_client"
```bash
# 1. Verifique se é Access Token (não Public Key)
# 2. Token expirou? Regenere em Mercado Pago
# 3. Verifique environment (sandbox vs production)
```

### Erro: "SMTP connection error"
```bash
# 1. Verifique credenciais Gmail
# 2. Ative "Menos seguro": https://myaccount.google.com/lesssecureapps
# 3. Use App Password (não senha da conta)
# 4. Verifique firewall bloqueando porta 587
```

---

## ✅ Checklist de Verificação

Antes de fazer deploy:

- [ ] Banco de dados criado e schema executado
- [ ] Supabase configurado com credentials
- [ ] Mercado Pago integrado com webhooks
- [ ] Gmail configurado para emails
- [ ] JWT secrets gerados (caracteres aleatórios)
- [ ] .env configurado corretamente
- [ ] npm install executado (backend e frontend)
- [ ] Backend rodando sem erros em http://localhost:3001
- [ ] Frontend rodando sem erros em http://localhost:3000
- [ ] Teste de login funcionando
- [ ] Teste de produto funcionando
- [ ] Teste de carrinho funcionando
- [ ] Teste de pagamento (cartão teste) funcionando
- [ ] Admin dashboard acessível
- [ ] SSL/HTTPS configurado (produção)
- [ ] Rate limiting ativo
- [ ] CORS configurado corretamente

---

## 📞 Suporte

- **Email**: surekdvcaixas@gmail.com
- **WhatsApp**: (46) 99981-0349
- **Instagram**: @surek.calcados
- **GitHub Issues**: https://github.com/surekcalcados/surek/issues

---

## 📄 Licença

Projetado para **Surek Calçados** © 2026

---

## 🎯 Próximos Passos

1. ✅ Banco de dados e schema
2. ✅ Backend API funcional
3. ✅ Frontend React integrado
4. ⬜ Testes unitários e E2E
5. ⬜ Documentação API (Swagger)
6. ⬜ Analytics e tracking
7. ⬜ Cache (Redis)
8. ⬜ CDN para imagens
9. ⬜ Backup automático
10. ⬜ Monitoramento e alertas

---

**Bem-vindo ao Surek Calçados! 🎉**

Para começar:
```bash
# Terminal 1
cd backend && npm run dev

# Terminal 2
cd frontend && npm run dev

# Abra: http://localhost:3000
```

**Boa sorte! 🚀**
