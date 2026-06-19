import pool from '../config/database.js';
import { v4 as uuidv4 } from 'uuid';

export const getAllProducts = async (req, res) => {
  try {
    const { page = 1, limit = 12, category, search, sort } = req.query;
    const offset = (page - 1) * limit;
    
    let query = 'SELECT * FROM products WHERE status = \'active\' AND deleted_at IS NULL';
    const params = [];
    let paramCount = 1;
    
    if (category) {
      query += ` AND category_id = $${paramCount}`;
      params.push(category);
      paramCount++;
    }
    
    if (search) {
      query += ` AND (name ILIKE $${paramCount} OR brand ILIKE $${paramCount})`;
      params.push(`%${search}%`);
      paramCount++;
    }
    
    if (sort === 'price_asc') query += ' ORDER BY price ASC';
    else if (sort === 'price_desc') query += ' ORDER BY price DESC';
    else if (sort === 'newest') query += ' ORDER BY created_at DESC';
    else query += ' ORDER BY featured DESC, created_at DESC';
    
    query += ` LIMIT $${paramCount} OFFSET $${paramCount + 1}`;
    params.push(limit, offset);
    
    const result = await pool.query(query, params);
    
    const countResult = await pool.query('SELECT COUNT(*) FROM products WHERE status = \'active\' AND deleted_at IS NULL');
    const total = parseInt(countResult.rows[0].count);
    
    res.json({
      products: result.rows,
      pagination: {
        total,
        page: parseInt(page),
        limit: parseInt(limit),
        pages: Math.ceil(total / limit)
      }
    });
  } catch (error) {
    console.error('Erro ao buscar produtos:', error);
    res.status(500).json({ error: 'Erro ao buscar produtos' });
  }
};

export const getProductById = async (req, res) => {
  try {
    const { id } = req.params;
    
    const result = await pool.query('SELECT * FROM products WHERE id = $1 AND status = \'active\'', [id]);
    
    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Produto não encontrado' });
    }
    
    const product = result.rows[0];
    
    await pool.query('UPDATE products SET views_count = views_count + 1 WHERE id = $1', [id]);
    
    res.json(product);
  } catch (error) {
    console.error('Erro ao buscar produto:', error);
    res.status(500).json({ error: 'Erro ao buscar produto' });
  }
};

export const createProduct = async (req, res) => {
  try {
    const { name, description, brand, category_id, price, promotion_price, discount_percentage, stock_quantity, color, size_options } = req.body;
    
    if (!name || !brand || !category_id || !price) {
      return res.status(400).json({ error: 'Campos obrigatórios faltando' });
    }
    
    const id = uuidv4();
    const slug = name.toLowerCase().replace(/\s+/g, '-');
    const sku = `SKU-${Date.now()}`;
    
    const result = await pool.query(
      `INSERT INTO products (
        id, name, slug, sku, description, brand, category_id,
        price, promotion_price, discount_percentage,
        stock_quantity, color, size_options, status, created_at
      ) VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11, $12, $13, 'active', CURRENT_TIMESTAMP)
      RETURNING *`,
      [id, name, slug, sku, description, brand, category_id, price, promotion_price || null, discount_percentage || 0, stock_quantity || 0, color, size_options]
    );
    
    res.status(201).json({
      message: 'Produto criado com sucesso',
      product: result.rows[0]
    });
  } catch (error) {
    console.error('Erro ao criar produto:', error);
    res.status(500).json({ error: 'Erro ao criar produto' });
  }
};

export const updateProduct = async (req, res) => {
  try {
    const { id } = req.params;
    const { name, description, brand, category_id, price, promotion_price, discount_percentage, stock_quantity, color, size_options, status } = req.body;
    
    const result = await pool.query(
      `UPDATE products SET
        name = COALESCE($2, name),
        description = COALESCE($3, description),
        brand = COALESCE($4, brand),
        category_id = COALESCE($5, category_id),
        price = COALESCE($6, price),
        promotion_price = COALESCE($7, promotion_price),
        discount_percentage = COALESCE($8, discount_percentage),
        stock_quantity = COALESCE($9, stock_quantity),
        color = COALESCE($10, color),
        size_options = COALESCE($11, size_options),
        status = COALESCE($12, status),
        updated_at = CURRENT_TIMESTAMP
      WHERE id = $1
      RETURNING *`,
      [id, name, description, brand, category_id, price, promotion_price, discount_percentage, stock_quantity, color, size_options, status]
    );
    
    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Produto não encontrado' });
    }
    
    res.json({
      message: 'Produto atualizado com sucesso',
      product: result.rows[0]
    });
  } catch (error) {
    console.error('Erro ao atualizar produto:', error);
    res.status(500).json({ error: 'Erro ao atualizar produto' });
  }
};

export const deleteProduct = async (req, res) => {
  try {
    const { id } = req.params;
    
    const result = await pool.query('UPDATE products SET deleted_at = CURRENT_TIMESTAMP WHERE id = $1 RETURNING id', [id]);
    
    if (result.rows.length === 0) {
      return res.status(404).json({ error: 'Produto não encontrado' });
    }
    
    res.json({ message: 'Produto deletado com sucesso' });
  } catch (error) {
    console.error('Erro ao deletar produto:', error);
    res.status(500).json({ error: 'Erro ao deletar produto' });
  }
};
