const express = require('express');
const router = express.Router();
const db = require('../config/database');

// Получить все электросхемы для автомобиля
router.get('/car/:carId', async (req, res) => {
  try {
    const { carId } = req.params;
    const [rows] = await db.query(
      'SELECT * FROM wiring_diagrams WHERE car_id = ? ORDER BY system_group, date_from',
      [carId]
    );
    res.json(rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: error.message });
  }
});

// Получить конкретную электросхему
router.get('/:id', async (req, res) => {
  try {
    const { id } = req.params;
    const [rows] = await db.query('SELECT * FROM wiring_diagrams WHERE id = ?', [id]);
    if (rows.length === 0) return res.status(404).json({ error: 'Схема не найдена' });
    res.json(rows[0]);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: error.message });
  }
});

module.exports = router;