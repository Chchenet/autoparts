const express = require('express');
const router = express.Router();
const db = require('../config/database');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const multer = require('multer');
const path = require('path');
const nodemailer = require('nodemailer');
const axios = require('axios');

// Настройка почтового транспорта
const transporter = nodemailer.createTransport({
  host: process.env.SMTP_HOST || 'smtp.gmail.com',
  port: parseInt(process.env.SMTP_PORT || '587'),
  secure: false,
  requireTLS: true,
  tls: { rejectUnauthorized: false },
  family: 4,
  auth: {
    user: process.env.SMTP_USER || 'your-email@gmail.com',
    pass: (process.env.SMTP_PASS || '').replace(/\s/g, ''),
  },
});

const auth = (req, res, next) => {
  const token = req.headers.authorization?.split(' ')[1];
  if (!token) return res.status(401).json({ error: 'Нет доступа' });
  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    req.userId = decoded.id;
    next();
  } catch (e) {
    res.status(401).json({ error: 'Неверный токен' });
  }
};

// Настройка multer
const storage = multer.diskStorage({
  destination: (req, file, cb) => {
    const uploadPath = path.join(__dirname, '..', '..', 'public', 'avatars');
    cb(null, uploadPath);
  },
  filename: (req, file, cb) => {
    const ext = path.extname(file.originalname);
    cb(null, `avatar_${req.userId}_${Date.now()}${ext}`);
  }
});

const upload = multer({
  storage,
  limits: { fileSize: 5 * 1024 * 1024 },
  fileFilter: (req, file, cb) => {
    const allowed = ['image/jpeg', 'image/png', 'image/gif', 'image/webp'];
    if (allowed.includes(file.mimetype)) cb(null, true);
    else cb(new Error('Только изображения'));
  }
});

// ========= ВСПОМОГАТЕЛЬНАЯ ФУНКЦИЯ ОТПРАВКИ КОДА =========
async function sendVerificationCode(userId, email) {
  const code = Math.floor(100000 + Math.random() * 900000).toString();
  const expiresAt = new Date(Date.now() + 5 * 60 * 1000);

  await db.query(
    'UPDATE users SET verification_code = ?, code_expires_at = ? WHERE id = ?',
    [code, expiresAt, userId]
  );

  console.log(`\n═══════════════════════════════════════`);
  console.log(`🔑 КОД ПОДТВЕРЖДЕНИЯ для ${email}`);
  console.log(`🔢 КОД: ${code}`);
  console.log(`⏰ Действителен 5 минут`);
  console.log(`═══════════════════════════════════════\n`);

  try {
    await transporter.sendMail({
      from: process.env.SMTP_USER || 'your-email@gmail.com',
      to: email,
      subject: 'Код подтверждения AutoParts',
      html: `
        <div style="font-family: -apple-system, sans-serif; max-width: 400px; margin: 0 auto; padding: 24px; border: 1px solid #e0e0e0; border-radius: 12px;">
          <h2 style="color: #0398fc; margin-bottom: 16px;">🔐 Код подтверждения</h2>
          <p style="color: #1d1d1f; font-size: 15px;">Ваш код для входа в <strong>AutoParts</strong>:</p>
          <div style="background: #f5f5f7; padding: 16px; border-radius: 10px; text-align: center; margin: 16px 0;">
            <span style="font-size: 28px; font-weight: 700; letter-spacing: 8px; color: #1d1d1f;">${code}</span>
          </div>
          <p style="color: #86868b; font-size: 12px;">Код действителен 5 минут. Если вы не запрашивали код, просто проигнорируйте это письмо.</p>
        </div>
      `,
    });
    console.log(`📧 Письмо отправлено на ${email}`);
  } catch (e) {
    console.error(`❌ Ошибка отправки на ${email}:`, e.message);
  }
}

// ========= АВТОРИЗАЦИЯ С 2FA =========

// Регистрация
router.post('/register', async (req, res) => {
  try {
    const { email, password, company_name, full_name, phone, address, inn, description } = req.body;
    const [existing] = await db.query('SELECT id FROM users WHERE email = ?', [email]);
    if (existing.length > 0) return res.status(400).json({ error: 'Email уже занят' });

    const hashed = await bcrypt.hash(password, 10);
    const [result] = await db.query(
      'INSERT INTO users (email, password_hash, full_name, company_name, phone, address, inn, description, role) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)',
      [email, hashed, full_name, company_name, phone, address, inn, description, req.body.role || 'user']
    );

    // Отправляем код подтверждения
    await sendVerificationCode(result.insertId, email);

    res.json({ success: true, message: 'Регистрация успешна. Код подтверждения отправлен на email.' });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Повторная отправка кода
router.post('/send-code', async (req, res) => {
  try {
    const { email } = req.body;
    const [users] = await db.query('SELECT id, email FROM users WHERE email = ?', [email]);
    if (users.length === 0) return res.status(404).json({ error: 'Пользователь не найден' });

    await sendVerificationCode(users[0].id, email);
    res.json({ success: true, message: 'Код подтверждения отправлен на email.' });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Вход (шаг 1 — проверка email/пароля + reCAPTCHA, отправка кода)
router.post('/login', async (req, res) => {
  try {
    const { email, password, recaptchaToken } = req.body;

    // Проверка reCAPTCHA
    if (!recaptchaToken) {
      return res.status(400).json({ error: 'Подтвердите, что вы не робот' });
    }

    try {
      const captchaResponse = await axios.post(
        'https://www.google.com/recaptcha/api/siteverify',
        null,
        {
          params: {
            secret: process.env.RECAPTCHA_SECRET_KEY,
            response: recaptchaToken,
          },
        }
      );

      if (!captchaResponse.data.success) {
        return res.status(400).json({ error: 'Проверка reCAPTCHA не пройдена' });
      }
    } catch (captchaError) {
      return res.status(500).json({ error: 'Ошибка проверки reCAPTCHA' });
    }

    const [rows] = await db.query('SELECT * FROM users WHERE email = ?', [email]);
    if (rows.length === 0) return res.status(401).json({ error: 'Неверный email или пароль' });

    const user = rows[0];
    const match = await bcrypt.compare(password, user.password_hash);
    if (!match) return res.status(401).json({ error: 'Неверный email или пароль' });

    // Отправляем код подтверждения
    await sendVerificationCode(user.id, email);

    res.json({
      step: 'verify',
      message: 'Код подтверждения отправлен на email.',
      tempToken: jwt.sign({ id: user.id, step: 'verify' }, process.env.JWT_SECRET, { expiresIn: '5m' }),
    });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Подтверждение кода (шаг 2 — верификация)
router.post('/verify-code', async (req, res) => {
  try {
    const { tempToken, code } = req.body;

    let decoded;
    try {
      decoded = jwt.verify(tempToken, process.env.JWT_SECRET);
    } catch (e) {
      return res.status(401).json({ error: 'Время действия кода истекло. Запросите новый.' });
    }

    if (decoded.step !== 'verify') {
      return res.status(400).json({ error: 'Неверный токен' });
    }

    const [rows] = await db.query(
      'SELECT * FROM users WHERE id = ? AND verification_code = ? AND code_expires_at > NOW()',
      [decoded.id, code]
    );

    if (rows.length === 0) {
      return res.status(400).json({ error: 'Неверный или просроченный код' });
    }

    // Очищаем код и подтверждаем email
    await db.query(
      'UPDATE users SET email_verified = 1, verification_code = NULL, code_expires_at = NULL WHERE id = ?',
      [decoded.id]
    );

    const user = rows[0];
    const token = jwt.sign({ id: user.id }, process.env.JWT_SECRET, { expiresIn: '7d' });

    res.json({
      token,
      user: {
        id: user.id, email: user.email, full_name: user.full_name,
        company_name: user.company_name, phone: user.phone, address: user.address,
        delivery_address: user.delivery_address, inn: user.inn,
        description: user.description, rating: user.rating, reviews_count: user.reviews_count,
        avatar_url: user.avatar_url, role: user.role,
      },
    });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// ========= ПРОФИЛЬ =========
router.get('/profile', auth, async (req, res) => {
  try {
    const [rows] = await db.query(
      'SELECT id, email, full_name, company_name, phone, address, delivery_address, inn, description, rating, reviews_count, avatar_url, role, email_verified FROM users WHERE id = ?',
      [req.userId]
    );
    if (rows.length === 0) return res.status(404).json({ error: 'Не найден' });
    res.json(rows[0]);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Обновить профиль
router.put('/profile', auth, async (req, res) => {
  try {
    const { full_name, company_name, phone, address, delivery_address, inn, description } = req.body;
    await db.query(
      'UPDATE users SET full_name = ?, company_name = ?, phone = ?, address = ?, delivery_address = ?, inn = ?, description = ? WHERE id = ?',
      [full_name, company_name, phone, address, delivery_address, inn, description, req.userId]
    );
    res.json({ success: true });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Загрузка аватара
router.post('/avatar', (req, res, next) => {
  const token = req.headers.authorization?.split(' ')[1];
  if (!token) return res.status(401).json({ error: 'Нет доступа' });
  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET);
    req.userId = decoded.id;
    next();
  } catch (e) { res.status(401).json({ error: 'Неверный токен' }); }
}, upload.single('avatar'), async (req, res) => {
  try {
    if (!req.file) return res.status(400).json({ error: 'Файл не загружен' });
    const avatarUrl = `/avatars/${req.file.filename}`;
    await db.query('UPDATE users SET avatar_url = ? WHERE id = ?', [avatarUrl, req.userId]);
    res.json({ success: true, avatar_url: avatarUrl });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// Публичный профиль продавца
router.get('/public-profile/:sellerId', async (req, res) => {
  try {
    const [rows] = await db.query(
      'SELECT id, company_name, phone, address, description, rating, reviews_count, avatar_url FROM users WHERE id = ?',
      [req.params.sellerId]
    );
    if (rows.length === 0) return res.status(404).json({ error: 'Не найден' });
    res.json(rows[0]);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// ========= ПРЕДЛОЖЕНИЯ =========
router.get('/offers', auth, async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT o.*, p.name as part_name, p.oem_number, s.title as scheme_title
      FROM seller_offers o JOIN parts p ON o.part_id = p.id JOIN schemes s ON p.scheme_id = s.id
      WHERE o.seller_id = ? ORDER BY o.created_at DESC`, [req.userId]);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.post('/offers', auth, async (req, res) => {
  try {
    const { part_id, price, part_condition, stock, delivery_days, contact_phone, contact_email } = req.body;
    const [result] = await db.query(
      'INSERT INTO seller_offers (seller_id, part_id, price, part_condition, stock, delivery_days, contact_phone, contact_email) VALUES (?, ?, ?, ?, ?, ?, ?, ?)',
      [req.userId, part_id, price, part_condition, stock || 1, delivery_days || 7, contact_phone, contact_email]
    );
    res.json({ success: true, id: result.insertId });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.delete('/offers/:id', auth, async (req, res) => {
  try { await db.query('DELETE FROM seller_offers WHERE id = ? AND seller_id = ?', [req.params.id, req.userId]); res.json({ success: true }); }
  catch (error) { res.status(500).json({ error: error.message }); }
});

router.get('/offers-public/:sellerId', async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT o.*, p.name as part_name, p.oem_number, s.title as scheme_title
      FROM seller_offers o JOIN parts p ON o.part_id = p.id JOIN schemes s ON p.scheme_id = s.id
      WHERE o.seller_id = ? AND o.is_active = true ORDER BY o.created_at DESC`, [req.params.sellerId]);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.get('/search-part/:oem', async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT p.*, s.title as scheme_title FROM parts p JOIN schemes s ON p.scheme_id = s.id
      WHERE p.oem_number LIKE ? LIMIT 20`, [`%${req.params.oem}%`]);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// ========= ЗАКАЗЫ =========
router.post('/orders', auth, async (req, res) => {
  try {
    const { offer_id, quantity, delivery_address, buyer_phone, buyer_comment } = req.body;
    const [offers] = await db.query('SELECT * FROM seller_offers WHERE id = ?', [offer_id]);
    if (offers.length === 0) return res.status(404).json({ error: 'Предложение не найдено' });
    const offer = offers[0];
    const total_price = offer.price * (quantity || 1);
    const [result] = await db.query(
      'INSERT INTO orders (buyer_id, offer_id, quantity, total_price, delivery_address, buyer_phone, buyer_comment) VALUES (?, ?, ?, ?, ?, ?, ?)',
      [req.userId, offer_id, quantity || 1, total_price, delivery_address, buyer_phone, buyer_comment]
    );
    res.json({ success: true, order_id: result.insertId, total_price });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.get('/orders/buyer', auth, async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT o.*, so.price as unit_price, so.part_condition, so.delivery_days,
             p.name as part_name, p.oem_number,
             u.id as seller_id, u.company_name as seller_company, u.phone as seller_phone,
             u.email as seller_email, u.address as seller_address, u.rating as seller_rating
      FROM orders o JOIN seller_offers so ON o.offer_id = so.id
      JOIN parts p ON so.part_id = p.id JOIN users u ON so.seller_id = u.id
      WHERE o.buyer_id = ? ORDER BY o.created_at DESC`, [req.userId]);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.get('/orders/seller', auth, async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT o.*, so.price as unit_price, so.part_condition,
             p.name as part_name, p.oem_number,
             u.id as buyer_id, u.full_name as buyer_name, u.email as buyer_email,
             u.phone as buyer_phone, u.delivery_address as buyer_address
      FROM orders o JOIN seller_offers so ON o.offer_id = so.id
      JOIN parts p ON so.part_id = p.id JOIN users u ON o.buyer_id = u.id
      WHERE so.seller_id = ? ORDER BY o.created_at DESC`, [req.userId]);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.put('/orders/:id/status', auth, async (req, res) => {
  try {
    const { status } = req.body;
    const [order] = await db.query(`
      SELECT o.* FROM orders o JOIN seller_offers so ON o.offer_id = so.id
      WHERE o.id = ? AND so.seller_id = ?`, [req.params.id, req.userId]);
    if (order.length === 0) return res.status(403).json({ error: 'Нет доступа' });
    await db.query('UPDATE orders SET status = ? WHERE id = ?', [status, req.params.id]);
    res.json({ success: true });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// ========= ИЗБРАННОЕ =========
router.get('/favorites', auth, async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT f.*, so.price, so.part_condition, so.stock, so.delivery_days,
             p.name as part_name, p.oem_number, u.company_name
      FROM favorites f JOIN seller_offers so ON f.offer_id = so.id
      JOIN parts p ON so.part_id = p.id JOIN users u ON so.seller_id = u.id
      WHERE f.user_id = ? ORDER BY f.created_at DESC`, [req.userId]);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.post('/favorites', auth, async (req, res) => {
  try { await db.query('INSERT IGNORE INTO favorites (user_id, offer_id) VALUES (?, ?)', [req.userId, req.body.offer_id]); res.json({ success: true }); }
  catch (error) { res.status(500).json({ error: error.message }); }
});

router.delete('/favorites/:offerId', auth, async (req, res) => {
  try { await db.query('DELETE FROM favorites WHERE user_id = ? AND offer_id = ?', [req.userId, req.params.offerId]); res.json({ success: true }); }
  catch (error) { res.status(500).json({ error: error.message }); }
});

// ========= ОТЗЫВЫ =========
router.get('/reviews/:sellerId', async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT r.*, u.email as buyer_email FROM reviews r JOIN users u ON r.buyer_id = u.id
      WHERE r.seller_id = ? ORDER BY r.created_at DESC`, [req.params.sellerId]);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.post('/reviews', auth, async (req, res) => {
  try {
    const { seller_id, rating, comment } = req.body;
    const [orders] = await db.query(`
      SELECT o.id FROM orders o JOIN seller_offers so ON o.offer_id = so.id
      WHERE o.buyer_id = ? AND so.seller_id = ? AND o.status = 'delivered'`, [req.userId, seller_id]);
    if (orders.length === 0) return res.status(400).json({ error: 'Можно оставить отзыв только после выполненного заказа' });
    await db.query('INSERT INTO reviews (seller_id, buyer_id, rating, comment) VALUES (?, ?, ?, ?)', [seller_id, req.userId, rating, comment]);
    await db.query(`
      UPDATE users SET rating = (SELECT AVG(rating) FROM reviews WHERE seller_id = ?),
      reviews_count = (SELECT COUNT(*) FROM reviews WHERE seller_id = ?) WHERE id = ?`, [seller_id, seller_id, seller_id]);
    res.json({ success: true });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

// ========= ЧАТ =========
router.get('/messages/:orderId', auth, async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT m.*, u.email as sender_email, u.company_name as sender_name, u.full_name as sender_fullname
      FROM messages m JOIN users u ON m.sender_id = u.id
      WHERE m.order_id = ? ORDER BY m.created_at ASC`, [req.params.orderId]);
    await db.query('UPDATE messages SET is_read = 1 WHERE order_id = ? AND receiver_id = ?', [req.params.orderId, req.userId]);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.post('/messages', auth, async (req, res) => {
  try {
    const { order_id, receiver_id, message } = req.body;
    const [result] = await db.query(
      'INSERT INTO messages (order_id, sender_id, receiver_id, message) VALUES (?, ?, ?, ?)',
      [order_id, req.userId, receiver_id, message]
    );
    res.json({ success: true, id: result.insertId });
  } catch (error) { res.status(500).json({ error: error.message }); }
});

router.get('/chats', auth, async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT DISTINCT o.id as order_id, o.status,
             CASE WHEN o.buyer_id = ? THEN u2.company_name ELSE u1.company_name END as partner_name,
             CASE WHEN o.buyer_id = ? THEN u2.id ELSE u1.id END as partner_id,
             (SELECT COUNT(*) FROM messages m WHERE m.order_id = o.id AND m.receiver_id = ? AND m.is_read = 0) as unread
      FROM orders o JOIN users u1 ON o.buyer_id = u1.id
      JOIN users u2 ON (SELECT seller_id FROM seller_offers WHERE id = o.offer_id) = u2.id
      WHERE (o.buyer_id = ? OR (SELECT seller_id FROM seller_offers WHERE id = o.offer_id) = ?)`,
      [req.userId, req.userId, req.userId, req.userId, req.userId]);
    res.json(rows);
  } catch (error) { res.status(500).json({ error: error.message }); }
});

module.exports = router;