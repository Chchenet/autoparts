const express = require('express');
const router = express.Router();
const db = require('../config/database');
const jwt = require('jsonwebtoken');
const multer = require('multer');
const path = require('path');
const fs = require('fs');

// Middleware проверки роли admin
const adminAuth = (req, res, next) => {
  const token = req.headers.authorization?.split(' ')[1];
  if (!token) return res.status(401).json({ error: 'Нет доступа' });
  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    db.query('SELECT role FROM users WHERE id = ?', [decoded.id])
      .then(([rows]) => {
        if (rows.length === 0 || rows[0].role !== 'admin') {
          return res.status(403).json({ error: 'Доступ запрещён' });
        }
        req.userId = decoded.id;
        next();
      });
  } catch (e) {
    res.status(401).json({ error: 'Неверный токен' });
  }
};

// Настройка multer для загрузки схем
const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    const brand = req.body.brand || 'Other';
    const model = req.body.model || 'Other';
    const year = req.body.year || '2020';
    const config = req.body.config || 'Standard';
    
    const cleanBrand = brand.replace(/[/\\ ]/g, '_');
    const cleanModel = model.replace(/[/\\ ]/g, '_');
    const cleanYear = String(year).replace(/[/\\ ]/g, '_');
    const cleanConfig = config.replace(/[/\\ ]/g, '_');
    
    const uploadPath = path.join(
      __dirname, '..', '..', 'images', 'schemes',
      cleanBrand, cleanModel, cleanYear, cleanConfig
    );
    
    fs.mkdirSync(uploadPath, { recursive: true });
    cb(null, uploadPath);
  },
  filename: (req, file, cb) => {
    const ext = path.extname(file.originalname);
    const cleanName = file.originalname.replace(ext, '').replace(/[/\\ ]/g, '_');
    cb(null, `${cleanName}${ext}`);
  }
});

const upload = multer({
  storage,
  limits: { fileSize: 10 * 1024 * 1024 },
  fileFilter: (req, file, cb) => {
    const allowed = ['image/jpeg', 'image/png', 'image/gif', 'image/webp'];
    if (allowed.includes(file.mimetype)) cb(null, true);
    else cb(new Error('Только изображения'));
  }
});

// ========= СТАТИСТИКА =========
router.get('/stats', adminAuth, async (req, res) => {
  try {
    const [usersCount] = await db.query('SELECT COUNT(*) as count FROM users');
    const [sellersCount] = await db.query("SELECT COUNT(*) as count FROM users WHERE role = 'seller'");
    const [buyersCount] = await db.query("SELECT COUNT(*) as count FROM users WHERE role = 'user'");
    const [ordersCount] = await db.query('SELECT COUNT(*) as count FROM orders');
    const [offersCount] = await db.query('SELECT COUNT(*) as count FROM seller_offers WHERE is_active = true');
    const [partsCount] = await db.query('SELECT COUNT(*) as count FROM parts');
    const [schemesCount] = await db.query('SELECT COUNT(*) as count FROM schemes');
    const [reviewsCount] = await db.query('SELECT COUNT(*) as count FROM reviews');
    
    res.json({
      users: usersCount[0].count, sellers: sellersCount[0].count, buyers: buyersCount[0].count,
      orders: ordersCount[0].count, offers: offersCount[0].count,
      parts: partsCount[0].count, schemes: schemesCount[0].count, reviews: reviewsCount[0].count
    });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// ========= ПОЛЬЗОВАТЕЛИ =========
router.get('/users', adminAuth, async (req, res) => {
  try {
    const [rows] = await db.query('SELECT id, email, company_name, full_name, phone, role, rating, reviews_count, created_at FROM users ORDER BY created_at DESC');
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.put('/users/:id', adminAuth, async (req, res) => {
  try {
    const { role, company_name, phone } = req.body;
    await db.query('UPDATE users SET role = ?, company_name = ?, phone = ? WHERE id = ?', [role, company_name, phone, req.params.id]);
    res.json({ success: true });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.delete('/users/:id', adminAuth, async (req, res) => {
  try { await db.query('DELETE FROM users WHERE id = ?', [req.params.id]); res.json({ success: true }); }
  catch (error) { res.status(500).json({ error: error.message }); }
});

// ========= ЗАКАЗЫ =========
router.get('/orders', adminAuth, async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT o.*, u.email as buyer_email, u.full_name as buyer_name,
             so.price as unit_price, p.name as part_name, p.oem_number,
             seller.company_name as seller_company
      FROM orders o JOIN users u ON o.buyer_id = u.id
      JOIN seller_offers so ON o.offer_id = so.id
      JOIN parts p ON so.part_id = p.id
      JOIN users seller ON so.seller_id = seller.id ORDER BY o.created_at DESC`);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.put('/orders/:id/status', adminAuth, async (req, res) => {
  try { await db.query('UPDATE orders SET status = ? WHERE id = ?', [req.body.status, req.params.id]); res.json({ success: true }); }
  catch (error) { res.status(500).json({ error: error.message }); }
});

// ========= ПРЕДЛОЖЕНИЯ =========
router.get('/offers', adminAuth, async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT o.*, p.name as part_name, p.oem_number, u.company_name as seller_company
      FROM seller_offers o JOIN parts p ON o.part_id = p.id
      JOIN users u ON o.seller_id = u.id ORDER BY o.created_at DESC`);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.delete('/offers/:id', adminAuth, async (req, res) => {
  try { await db.query('DELETE FROM seller_offers WHERE id = ?', [req.params.id]); res.json({ success: true }); }
  catch (error) { res.status(500).json({ error: error.message }); }
});

// ========= ОТЗЫВЫ =========
router.get('/reviews', adminAuth, async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT r.*, u.email as buyer_email, seller.company_name as seller_company
      FROM reviews r JOIN users u ON r.buyer_id = u.id
      JOIN users seller ON r.seller_id = seller.id ORDER BY r.created_at DESC`);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.delete('/reviews/:id', adminAuth, async (req, res) => {
  try { await db.query('DELETE FROM reviews WHERE id = ?', [req.params.id]); res.json({ success: true }); }
  catch (error) { res.status(500).json({ error: error.message }); }
});

// ========= СХЕМЫ (CRUD) =========

// Получить все схемы с инфой
router.get('/schemes', adminAuth, async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT s.*, sg.name as group_name, cfg.name as config_name, c.brand, c.model, c.year
      FROM schemes s
      JOIN configurations cfg ON s.config_id = cfg.id
      JOIN cars c ON cfg.car_id = c.id
      JOIN system_groups sg ON s.system_group_id = sg.id
      ORDER BY c.brand, c.model, sg.name`);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Получить одну схему по ID
router.get('/schemes/:id', adminAuth, async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT s.*, sg.name as group_name, cfg.name as config_name, c.brand, c.model, c.year
      FROM schemes s
      JOIN configurations cfg ON s.config_id = cfg.id
      JOIN cars c ON cfg.car_id = c.id
      JOIN system_groups sg ON s.system_group_id = sg.id
      WHERE s.id = ?`, [req.params.id]);
    if (rows.length === 0) return res.status(404).json({ error: 'Схема не найдена' });
    res.json(rows[0]);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Загрузить новую схему (с изображением)
router.post('/schemes', adminAuth, upload.single('image'), async (req, res) => {
  try {
    const { title, description, config_id, system_group_id, brand, model, year, config } = req.body;
    
    if (!req.file) return res.status(400).json({ error: 'Изображение обязательно' });
    if (!config_id || !system_group_id) return res.status(400).json({ error: 'config_id и system_group_id обязательны' });
    
    const configName = config || 'Standard';
    const image_url = `/images/schemes/${brand}/${model}/${year}/${configName}/${req.file.filename}`;
    
    const [result] = await db.query(
      'INSERT INTO schemes (title, description, image_url, config_id, system_group_id) VALUES (?, ?, ?, ?, ?)',
      [title, description, image_url, config_id, system_group_id]
    );
    
    res.json({ success: true, id: result.insertId, image_url });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Обновить схему (без замены изображения)
router.put('/schemes/:id', adminAuth, async (req, res) => {
  try {
    const { title, description, config_id, system_group_id } = req.body;
    await db.query(
      'UPDATE schemes SET title = ?, description = ?, config_id = ?, system_group_id = ? WHERE id = ?',
      [title, description, config_id, system_group_id, req.params.id]
    );
    res.json({ success: true });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Заменить изображение схемы
router.put('/schemes/:id/image', adminAuth, upload.single('image'), async (req, res) => {
  try {
    const { brand, model, year, config } = req.body;
    if (!req.file) return res.status(400).json({ error: 'Изображение обязательно' });
    
    const configName = config || 'Standard';
    const image_url = `/images/schemes/${brand}/${model}/${year}/${configName}/${req.file.filename}`;
    await db.query('UPDATE schemes SET image_url = ? WHERE id = ?', [image_url, req.params.id]);
    res.json({ success: true, image_url });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Удалить схему
router.delete('/schemes/:id', adminAuth, async (req, res) => {
  try {
    await db.query('DELETE FROM parts WHERE scheme_id = ?', [req.params.id]);
    await db.query('DELETE FROM schemes WHERE id = ?', [req.params.id]);
    res.json({ success: true });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// ========= ДЕТАЛИ (CRUD) =========

// Получить детали схемы
router.get('/schemes/:id/parts', adminAuth, async (req, res) => {
  try {
    const [rows] = await db.query('SELECT * FROM parts WHERE scheme_id = ? ORDER BY position_number', [req.params.id]);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Добавить деталь
router.post('/schemes/:id/parts', adminAuth, async (req, res) => {
  try {
    const { oem_number, name, position_number, position_x, position_y, quantity, description } = req.body;
    const [result] = await db.query(
      'INSERT INTO parts (oem_number, name, scheme_id, position_number, position_x, position_y, quantity, description) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
      [oem_number, name, req.params.id, position_number, position_x || 0, position_y || 0, quantity || 1, description]
    );
    res.json({ success: true, id: result.insertId });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Обновить деталь
router.put('/schemes/:schemeId/parts/:partId', adminAuth, async (req, res) => {
  try {
    const { oem_number, name, position_number, position_x, position_y, quantity, description } = req.body;
    await db.query(
      'UPDATE parts SET oem_number = ?, name = ?, position_number = ?, position_x = ?, position_y = ?, quantity = ?, description = ? WHERE id = ? AND scheme_id = ?',
      [oem_number, name, position_number, position_x || 0, position_y || 0, quantity || 1, description, req.params.partId, req.params.schemeId]
    );
    res.json({ success: true });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Удалить деталь
router.delete('/schemes/:schemeId/parts/:partId', adminAuth, async (req, res) => {
  try {
    await db.query('DELETE FROM parts WHERE id = ? AND scheme_id = ?', [req.params.partId, req.params.schemeId]);
    res.json({ success: true });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Импорт CSV (массовое добавление деталей)
router.post('/schemes/:id/parts/import', adminAuth, async (req, res) => {
  try {
    const { parts } = req.body;
    if (!Array.isArray(parts) || parts.length === 0) {
      return res.status(400).json({ error: 'Массив parts обязателен' });
    }
    
    for (const part of parts) {
      await db.query(
        'INSERT INTO parts (oem_number, name, scheme_id, position_number, position_x, position_y, quantity) VALUES (?, ?, ?, ?, 0, 0, 1)',
        [part.oem_number || '', part.name, req.params.id, part.position_number]
      );
    }
    
    res.json({ success: true, imported: parts.length });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// ========= ВСПОМОГАТЕЛЬНЫЕ СПРАВОЧНИКИ =========

// Получить все марки
router.get('/brands', adminAuth, async (req, res) => {
  try {
    const [rows] = await db.query('SELECT DISTINCT brand FROM cars ORDER BY brand');
    res.json(rows.map(r => r.brand));
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Получить модели по марке
router.get('/models/:brand', adminAuth, async (req, res) => {
  try {
    const [rows] = await db.query('SELECT DISTINCT model FROM cars WHERE brand = ? ORDER BY model', [req.params.brand]);
    res.json(rows.map(r => r.model));
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Получить годы по марке и модели
router.get('/years/:brand/:model', adminAuth, async (req, res) => {
  try {
    const [rows] = await db.query('SELECT DISTINCT year FROM cars WHERE brand = ? AND model = ? ORDER BY year DESC', [req.params.brand, req.params.model]);
    res.json(rows.map(r => r.year));
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Получить конфигурации
router.get('/configurations', adminAuth, async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT cfg.*, c.brand, c.model, c.year
      FROM configurations cfg JOIN cars c ON cfg.car_id = c.id
      ORDER BY c.brand, c.model, c.year`);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Получить дерево групп
router.get('/groups', adminAuth, async (req, res) => {
  try {
    const [rows] = await db.query('SELECT id, code, name, parent_id FROM system_groups ORDER BY sort_order');
    const tree = [], map = {};
    rows.forEach(row => { map[row.id] = { ...row, children: [] }; });
    rows.forEach(row => {
      if (row.parent_id === null) tree.push(map[row.id]);
      else if (map[row.parent_id]) map[row.parent_id].children.push(map[row.id]);
    });
    res.json(tree);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

module.exports = router;