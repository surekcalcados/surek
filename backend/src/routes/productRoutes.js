import express from 'express';
import * as productController from '../controllers/productController.js';
import { authenticate, authorize } from '../middleware/authMiddleware.js';

const router = express.Router();

router.get('/', productController.getAllProducts);
router.get('/:id', productController.getProductById);
router.post('/', authenticate, authorize('admin', 'manager'), productController.createProduct);
router.put('/:id', authenticate, authorize('admin', 'manager'), productController.updateProduct);
router.delete('/:id', authenticate, authorize('admin', 'manager'), productController.deleteProduct);

export default router;
