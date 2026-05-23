const express = require('express');
const router = express.Router();

// Временные заглушки для авторизации
router.post('/register', (req, res) => {
  res.json({ message: 'Регистрация временно недоступна' });
});

router.post('/login', (req, res) => {
  res.json({ message: 'Вход временно недоступен' });
});

module.exports = router;
