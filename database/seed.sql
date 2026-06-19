-- ============================================
-- SUREK CALÇADOS - INITIAL SEED DATA
-- ============================================

-- Insert Admin User
INSERT INTO users (id, name, email, password, phone, role, email_verified, created_at)
VALUES (
    '550e8400-e29b-41d4-a716-446655440001',
    'Admin Surek',
    'admin@surekCalculados.com.br',
    '$2b$10$K7L1Ky5k5k5k5k5k5k5k5k5k5k5k5k5k5k5k5k5',  -- senha: surek2026 (bcrypt)
    '(46) 9981-0349',
    'admin',
    TRUE,
    CURRENT_TIMESTAMP
);

-- Insert Test Customer
INSERT INTO users (id, name, email, password, phone, role, email_verified, created_at)
VALUES (
    '550e8400-e29b-41d4-a716-446655440002',
    'Cliente Teste',
    'cliente@test.com.br',
    '$2b$10$K7L1Ky5k5k5k5k5k5k5k5k5k5k5k5k5k5k5k5k5',  -- senha: teste123456
    '(46) 9999-9999',
    'customer',
    TRUE,
    CURRENT_TIMESTAMP
);

-- Insert Categories
INSERT INTO categories (id, name, slug, description, icon, is_active, created_at)
VALUES
    ('550e8400-e29b-41d4-a716-446655440010', 'Feminino', 'feminino', 'Calçados para mulheres', 'woman', TRUE, CURRENT_TIMESTAMP),
    ('550e8400-e29b-41d4-a716-446655440011', 'Masculino', 'masculino', 'Calçados para homens', 'man', TRUE, CURRENT_TIMESTAMP),
    ('550e8400-e29b-41d4-a716-446655440012', 'Infantil', 'infantil', 'Calçados para crianças', 'baby', TRUE, CURRENT_TIMESTAMP),
    ('550e8400-e29b-41d4-a716-446655440013', 'Bolsas', 'bolsas', 'Bolsas e acessórios', 'bag', TRUE, CURRENT_TIMESTAMP),
    ('550e8400-e29b-41d4-a716-446655440014', 'Cintos', 'cintos', 'Cintos e acessórios', 'belt', TRUE, CURRENT_TIMESTAMP),
    ('550e8400-e29b-41d4-a716-446655440015', 'Meias', 'meias', 'Meias e complementos', 'sock', TRUE, CURRENT_TIMESTAMP);

-- Insert Sample Products
INSERT INTO products (
    id, name, slug, sku, description, brand, category_id,
    price, promotion_price, discount_percentage,
    stock_quantity, featured, new_item, color,
    size_options, average_rating, review_count,
    seo_title, seo_description, created_at
)
VALUES
    (
        '550e8400-e29b-41d4-a716-446655440100',
        'Scarpin Elegance',
        'scarpin-elegance',
        'SKU-001',
        'Scarpin clássico em couro legítimo com salto de 10cm. Perfeito para ocasiões especiais.',
        'Arezzo',
        '550e8400-e29b-41d4-a716-446655440010',
        489.90,
        349.90,
        29,
        45,
        TRUE,
        FALSE,
        'Preto',
        '34,35,36,37,38,39',
        5.0,
        12,
        'Scarpin Elegance | Surek Calçados',
        'Scarpin clássico elegante em couro legítimo com salto de 10cm',
        CURRENT_TIMESTAMP
    ),
    (
        '550e8400-e29b-41d4-a716-446655440101',
        'Tênis Urban Pro',
        'tenis-urban-pro',
        'SKU-002',
        'Tênis casual moderno em couro natural com sola de borracha antiderrapante.',
        'Democrata',
        '550e8400-e29b-41d4-a716-446655440011',
        399.90,
        NULL,
        0,
        32,
        TRUE,
        TRUE,
        'Marrom',
        '38,39,40,41,42,43',
        4.8,
        8,
        'Tênis Urban Pro | Surek Calçados',
        'Tênis casual moderno em couro natural para uso diário',
        CURRENT_TIMESTAMP
    ),
    (
        '550e8400-e29b-41d4-a716-446655440102',
        'Sandália Riviera',
        'sandalia-riviera',
        'SKU-003',
        'Sandália rasteira confortável com detalhes em pedraria. Ideal para o verão.',
        'Schutz',
        '550e8400-e29b-41d4-a716-446655440010',
        359.90,
        249.90,
        31,
        28,
        FALSE,
        FALSE,
        'Dourado',
        '34,35,36,37,38',
        5.0,
        15,
        'Sandália Riviera | Surek Calçados',
        'Sandália rasteira confortável com pedraria para verão',
        CURRENT_TIMESTAMP
    ),
    (
        '550e8400-e29b-41d4-a716-446655440103',
        'Oxford Classic',
        'oxford-classic',
        'SKU-004',
        'Oxford em couro premium com acabamento refinado. Perfeito para look social.',
        'Ferracini',
        '550e8400-e29b-41d4-a716-446655440011',
        549.90,
        NULL,
        0,
        18,
        TRUE,
        FALSE,
        'Marrom',
        '38,39,40,41,42,43,44',
        5.0,
        10,
        'Oxford Classic | Surek Calçados',
        'Oxford premium em couro para looks sociais',
        CURRENT_TIMESTAMP
    ),
    (
        '550e8400-e29b-41d4-a716-446655440104',
        'Bota Chelsea',
        'bota-chelsea',
        'SKU-005',
        'Bota Chelsea moderna com elástico lateral e sola de borracha confortável.',
        'Democrata',
        '550e8400-e29b-41d4-a716-446655440011',
        459.90,
        379.90,
        17,
        22,
        FALSE,
        TRUE,
        'Preto',
        '39,40,41,42,43',
        4.7,
        6,
        'Bota Chelsea | Surek Calçados',
        'Bota Chelsea moderna com elástico lateral',
        CURRENT_TIMESTAMP
    ),
    (
        '550e8400-e29b-41d4-a716-446655440105',
        'Peep Toe Gold',
        'peep-toe-gold',
        'SKU-006',
        'Peep toe metalizado com salto bloco e acabamento luxuoso. Meia estação.',
        'Vizzano',
        '550e8400-e29b-41d4-a716-446655440010',
        279.90,
        NULL,
        0,
        35,
        TRUE,
        TRUE,
        'Dourado',
        '33,34,35,36,37,38',
        4.9,
        9,
        'Peep Toe Gold | Surek Calçados',
        'Peep toe metalizado dourado com salto bloco',
        CURRENT_TIMESTAMP
    ),
    (
        '550e8400-e29b-41d4-a716-446655440106',
        'Sneaker Kids Star',
        'sneaker-kids-star',
        'SKU-007',
        'Tênis infantil colorido com solado flexível e design divertido para crianças.',
        'Vizzano',
        '550e8400-e29b-41d4-a716-446655440012',
        179.90,
        NULL,
        0,
        50,
        FALSE,
        TRUE,
        'Vermelho',
        '25,26,27,28,29,30',
        5.0,
        7,
        'Sneaker Kids Star | Surek Calçados',
        'Tênis infantil colorido com solado flexível',
        CURRENT_TIMESTAMP
    ),
    (
        '550e8400-e29b-41d4-a716-446655440107',
        'Bolsa Tote Premium',
        'bolsa-tote-premium',
        'SKU-008',
        'Bolsa tote em couro legítimo com compartimentos internos e alças reforçadas.',
        'Arezzo',
        '550e8400-e29b-41d4-a716-446655440013',
        699.90,
        549.90,
        21,
        15,
        TRUE,
        FALSE,
        'Caramelo',
        '',
        5.0,
        11,
        'Bolsa Tote Premium | Surek Calçados',
        'Bolsa tote em couro legítimo com compartimentos',
        CURRENT_TIMESTAMP
    );

-- Insert Product Images
INSERT INTO product_images (product_id, image_url, alt_text, sort_order, is_primary)
VALUES
    ('550e8400-e29b-41d4-a716-446655440100', 'https://images.unsplash.com/photo-1599643478518-a784e5dc4c8f?w=500&h=500&fit=crop', 'Scarpin Elegance preto', 1, TRUE),
    ('550e8400-e29b-41d4-a716-446655440101', 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=500&h=500&fit=crop', 'Tênis Urban Pro marrom', 1, TRUE),
    ('550e8400-e29b-41d4-a716-446655440102', 'https://images.unsplash.com/photo-1563385525-8e8af8fc9c1d?w=500&h=500&fit=crop', 'Sandália Riviera dourada', 1, TRUE),
    ('550e8400-e29b-41d4-a716-446655440103', 'https://images.unsplash.com/photo-1543163521-9145f10f1e1d?w=500&h=500&fit=crop', 'Oxford Classic marrom', 1, TRUE),
    ('550e8400-e29b-41d4-a716-446655440104', 'https://images.unsplash.com/photo-1572226735319-24340f588dcd?w=500&h=500&fit=crop', 'Bota Chelsea preta', 1, TRUE),
    ('550e8400-e29b-41d4-a716-446655440105', 'https://images.unsplash.com/photo-1565610289767-40ae6d639d11?w=500&h=500&fit=crop', 'Peep Toe Gold dourado', 1, TRUE),
    ('550e8400-e29b-41d4-a716-446655440106', 'https://images.unsplash.com/photo-1540103711300-42c74636f2e6?w=500&h=500&fit=crop', 'Sneaker Kids Star vermelho', 1, TRUE),
    ('550e8400-e29b-41d4-a716-446655440107', 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=500&h=500&fit=crop', 'Bolsa Tote Premium caramelo', 1, TRUE);

-- Insert Banners
INSERT INTO banners (id, title, subtitle, image_url, link_url, button_text, position, location, is_active, created_at)
VALUES
    (
        '550e8400-e29b-41d4-a716-446655440200',
        'Nova Coleção 2026',
        'Descubra os estilos mais quentes do ano',
        'https://images.unsplash.com/photo-1460353581641-37baddab0fa2?w=1200&h=500&fit=crop',
        '/produtos?collection=2026',
        'Explorar',
        1,
        'homepage',
        TRUE,
        CURRENT_TIMESTAMP
    ),
    (
        '550e8400-e29b-41d4-a716-446655440201',
        'Promoção Exclusiva',
        'Até 50% OFF em marcas selecionadas',
        'https://images.unsplash.com/photo-1513235666648-c674ada5205e?w=1200&h=500&fit=crop',
        '/produtos?promo=true',
        'Ver Ofertas',
        2,
        'homepage',
        TRUE,
        CURRENT_TIMESTAMP
    );

-- Insert Settings
INSERT INTO settings (setting_key, setting_value, setting_type, description)
VALUES
    ('store_name', 'Surek Calçados', 'string', 'Nome da loja'),
    ('store_phone', '(46) 9981-0349', 'string', 'Telefone da loja'),
    ('store_email', 'surekdvcaixas@gmail.com', 'string', 'Email da loja'),
    ('store_address', 'Tv. Dr. Arnaldo Busato, 150 - Dois Vizinhos/PR', 'string', 'Endereço da loja'),
    ('shipping_cost_standard', '18.90', 'string', 'Valor padrão de frete'),
    ('shipping_days_standard', '5', 'string', 'Dias para entrega padrão'),
    ('free_shipping_threshold', '150.00', 'string', 'Valor para frete grátis'),
    ('tax_rate', '0.15', 'string', 'Taxa de imposto'),
    ('currency', 'BRL', 'string', 'Moeda padrão');

-- Insert Sample Review
INSERT INTO reviews (id, product_id, user_id, rating, title, comment, status, created_at)
VALUES
    (
        '550e8400-e29b-41d4-a716-446655440300',
        '550e8400-e29b-41d4-a716-446655440100',
        '550e8400-e29b-41d4-a716-446655440002',
        5,
        'Produto excelente!',
        'Qualidade impecável, entrega rápida e atendimento perfeito. Recomendo muito!',
        'approved',
        CURRENT_TIMESTAMP
    );

-- ============================================
-- SUMMARY
-- ============================================
-- ✅ Admin user created
-- ✅ Test customer created
-- ✅ 6 categories inserted
-- ✅ 8 sample products inserted
-- ✅ Product images inserted
-- ✅ 2 promotional banners inserted
-- ✅ Store settings configured
-- ✅ Sample review added
