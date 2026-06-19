# 🎯 Surek Calçados - E-Commerce Premium

Plataforma completa de e-commerce profissional para venda de calçados, acessórios e complementos.

## ✨ Características

- **Frontend Moderno**: React + Tailwind CSS + TypeScript
- **Backend Robusto**: Node.js + Express + PostgreSQL
- **Autenticação**: JWT + Refresh Token + 2FA
- **Pagamentos**: Mercado Pago (PIX, Cartão, Boleto)
- **Gerenciamento**: Painel administrativo completo
- **Storage**: Supabase Storage para imagens
- **Email**: Nodemailer com templates
- **SEO**: Meta tags, Open Graph, Schema.org
- **Performance**: Lazy loading, compressão, cache
- **Segurança**: Helmet, Rate Limit, CORS, bcrypt

## 📁 Estrutura do Projeto

```
surek-store/
├── frontend/                 # React application
│   ├── public/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── services/
│   │   ├── hooks/
│   │   ├── utils/
│   │   ├── styles/
│   │   └── App.jsx
│   ├── package.json
│   └── .env.local
├── backend/                  # Node.js + Express API
│   ├── src/
│   │   ├── controllers/
│   │   ├── routes/
│   │   ├── models/
│   │   ├── services/
│   │   ├── middleware/
│   │   ├── utils/
│   │   ├── config/
│   │   └── app.js
│   ├── database/
│   │   ├── migrations/
│   │   ├── seeds/
│   │   └── connection.js
│   ├── package.json
│   └── .env
├── database/
│   ├── schema.sql           # PostgreSQL schema
│   └── seed.sql             # Initial data
├── .gitignore
├── .env.example
├── README.md
└── SETUP.md
```

## 🚀 Quick Start

### Pré-requisitos

- Node.js 18+
- PostgreSQL 14+
- npm ou yarn
- Conta Supabase
- Conta Mercado Pago

### Instalação

1. **Clone o repositório**

```bash
git clone https://github.com/surekcalcados/surek.git
cd surek
```

2. **Configure as variáveis de ambiente**

```bash
cp .env.example .env
```

Edite `.env` com suas credenciais:
- Supabase credentials
- Mercado Pago tokens
- JWT secrets
- Email SMTP

3. **Instale dependências do backend**

```bash
cd backend
npm install
```

4. **Configure o banco de dados**

```bash
cd ../database
# Execute o schema.sql no Supabase
# Execute o seed.sql para dados iniciais
```

5. **Inicie o backend**

```bash
cd ../backend
npm run dev
# Servidor rodará em http://localhost:3001
```

6. **Em outro terminal, instale dependências do frontend**

```bash
cd frontend
npm install
```

7. **Inicie o frontend**

```bash
npm run dev
# Aplicação abrirá em http://localhost:3000
```

## 📚 Documentação Completa

Veja [SETUP.md](./SETUP.md) para instruções detalhadas de instalação, configuração e deploy.

## 🔐 Autenticação

### Admin
- Email: admin@surekcalcados.com.br
- Senha: surek2026 (altere na primeira login)

### Cliente de Teste
- Email: cliente@test.com.br
- Senha: teste123456

## 💳 Mercado Pago - Teste

Use os seguintes dados para testar pagamentos:

**Cartão de Crédito (aprovado)**
- Número: 4111 1111 1111 1111
- Vencimento: 11/25
- CVV: 123
Nome: Teste Aprovado

**PIX**
- Use o QR Code gerado no checkout

**Boleto**
- Código gerado automaticamente

## 📊 Dashboard Admin

Acesse em: `http://localhost:3000/admin`

Recursos:
- 📈 Dashboard com KPIs
- 🛍️ Gerenciamento de produtos
- 📦 Gerenciamento de pedidos
- 👥 Gerenciamento de clientes
- 📋 Categorias e subcategorias
- 🎨 Banners e promocionais
- 🎟️ Cupons e descontos
- ⭐ Avaliações e reviews
- 💰 Relatórios financeiros
- 📊 Análises e gráficos
- ⚙️ Configurações da loja

## 🛒 Loja Online

- Homepage dinâmica
- Catálogo com filtros avançados
- Busca full-text
- Carrinho persistente
- Checkout seguro
- Histórico de pedidos
- Favoritos/Wishlist
- Avaliações de produtos
- Perfil do cliente

## 🔧 Variáveis de Ambiente

Veja `.env.example` para todas as variáveis necessárias.

## 🚢 Deploy

### Frontend - Vercel

```bash
cd frontend
npm run build
# Conecte seu repositório no Vercel
# Variáveis de ambiente: definidas no painel Vercel
```

### Backend - Railway/Render

```bash
cd backend
npm run build
# Conecte seu repositório no Railway
# Variáveis de ambiente: definidas no painel Railway
```

## 📝 API Endpoints

### Autenticação
- `POST /api/auth/register` - Novo usuário
- `POST /api/auth/login` - Login
- `POST /api/auth/refresh` - Renovar token
- `POST /api/auth/logout` - Logout
- `POST /api/auth/forgot-password` - Recuperar senha
- `POST /api/auth/reset-password` - Resetar senha

### Produtos
- `GET /api/products` - Listar produtos
- `GET /api/products/:id` - Detalhes do produto
- `POST /api/products` - Criar (admin)
- `PUT /api/products/:id` - Atualizar (admin)
- `DELETE /api/products/:id` - Deletar (admin)
- `GET /api/products/:id/reviews` - Avaliações

### Pedidos
- `GET /api/orders` - Meus pedidos
- `GET /api/orders/:id` - Detalhes do pedido
- `POST /api/orders` - Criar pedido
- `PUT /api/orders/:id/status` - Atualizar status (admin)
- `GET /api/orders/:id/shipping` - Rastreamento

### Pagamentos
- `POST /api/payments/process` - Processar pagamento
- `POST /api/payments/webhook` - Webhook Mercado Pago
- `GET /api/payments/:id` - Status do pagamento

### Usuários
- `GET /api/users/profile` - Meu perfil
- `PUT /api/users/profile` - Atualizar perfil
- `GET /api/users/addresses` - Meus endereços
- `POST /api/users/addresses` - Adicionar endereço
- `GET /api/admin/users` - Lista de usuários (admin)

### Admin
- `GET /api/admin/dashboard` - Dashboard
- `GET /api/admin/analytics` - Análises
- `GET /api/admin/reports` - Relatórios
- `PUT /api/admin/settings` - Configurações

## 🧪 Testes

```bash
# Backend
cd backend
npm run test

# Frontend
cd frontend
npm run test
```

## 📄 Licença

Projetado para Surek Calçados © 2026

## 📞 Suporte

- Email: surekdvcaixas@gmail.com
- WhatsApp: (46) 99981-0349
- Instagram: @surek.calcados

---

**Desenvolvido com ❤️ por Surek Team**
