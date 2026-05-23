const express = require('express');
const router = express.Router();
const db = require('../config/database');

// ========= СТАТИЧЕСКИЕ МАРШРУТЫ (должны быть первыми!) =========

// Получить все схемы (с system_group_id)
router.get('/schemes/all', async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT s.id, s.title, s.image_url, s.system_group_id, 
             sg.name as group_name, c.brand, c.model, c.year, cfg.name as config_name
      FROM schemes s
      JOIN configurations cfg ON s.config_id = cfg.id
      JOIN cars c ON cfg.car_id = c.id
      JOIN system_groups sg ON s.system_group_id = sg.id
      ORDER BY c.brand, c.model, c.year, sg.name
    `);
    res.json(rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: error.message });
  }
});

// Получить схему по ID
router.get('/scheme/by-id/:id', async (req, res) => {
  try {
    const { id } = req.params;
    console.log(`🔍 Запрос схемы по ID: ${id}`);
    
    const [rows] = await db.query(`
      SELECT s.*, sg.name as system_name, c.brand, c.model, c.year, cfg.name as config_name
      FROM schemes s
      JOIN configurations cfg ON s.config_id = cfg.id
      JOIN cars c ON cfg.car_id = c.id
      JOIN system_groups sg ON s.system_group_id = sg.id
      WHERE s.id = ?
    `, [id]);
    
    if (rows.length === 0) {
      console.log(`❌ Схема с ID=${id} не найдена`);
      return res.json(null);
    }
    
    console.log(`✅ Найдена схема: ${rows[0].title}`);
    res.json(rows[0]);
  } catch (error) {
    console.error('Ошибка загрузки схемы:', error);
    res.status(500).json({ error: error.message });
  }
});

// ========= НОВЫЙ: Поиск запчастей по OEM =========
router.get('/parts/search/:oem', async (req, res) => {
  try {
    const [rows] = await db.query(`
      SELECT p.*, s.title as scheme_title, s.id as scheme_id
      FROM parts p
      JOIN schemes s ON p.scheme_id = s.id
      WHERE p.oem_number LIKE ?
      LIMIT 20
    `, [`%${req.params.oem}%`]);
    res.json(rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: error.message });
  }
});

// Расшифровка VIN
router.get('/decode-vin/:vin', async (req, res) => {
  try {
    const { vin } = req.params;
    const cleanVin = vin.toUpperCase().trim();
    
    if (cleanVin.length < 10) {
      return res.status(400).json({ 
        success: false, 
        message: 'VIN должен содержать минимум 10 символов' 
      });
    }
    
    const wmi = cleanVin.substring(0, 3);
    
    const yearCodes = {
      'A': 2010, 'B': 2011, 'C': 2012, 'D': 2013, 'E': 2014,
      'F': 2015, 'G': 2016, 'H': 2017, 'J': 2018, 'K': 2019,
      'L': 2020, 'M': 2021, 'N': 2022, 'P': 2023, 'R': 2024,
      'S': 2025, 'T': 2026, 'V': 2027, 'W': 2028, 'X': 2029
    };
    
    const yearCode = cleanVin.charAt(9);
    const decodedYear = yearCodes[yearCode] || null;
    
    const [wmiRows] = await db.query('SELECT * FROM wmi_codes WHERE wmi = ?', [wmi]);
    
    if (wmiRows.length === 0) {
      return res.json({
        success: false,
        message: `WMI-код ${wmi} не найден в базе`,
        wmi: wmi,
        decoded_year: decodedYear
      });
    }
    
    const wmiData = wmiRows[0];
    const brand = wmiData.brand;
    
    let searchQuery = 'SELECT DISTINCT c.* FROM cars c WHERE c.brand LIKE ?';
    let params = [`%${brand}%`];
    
    if (decodedYear) {
      searchQuery += ' AND c.year = ?';
      params.push(decodedYear);
    }
    
    searchQuery += ' LIMIT 10';
    
    const [cars] = await db.query(searchQuery, params);
    
    res.json({
      success: true,
      vin: cleanVin,
      decoded: {
        wmi: wmi,
        brand: wmiData.brand,
        country: wmiData.country,
        year: decodedYear,
        year_code: yearCode
      },
      cars_found: cars.length,
      cars: cars.map(car => ({
        id: car.id,
        brand: car.brand,
        model: car.model,
        year: car.year,
        vin: car.vin
      }))
    });
    
  } catch (error) {
    console.error('Ошибка расшифровки VIN:', error);
    res.status(500).json({ success: false, message: 'Ошибка сервера' });
  }
});

// Получить детали по схеме
router.get('/parts/:schemeId', async (req, res) => {
  try {
    const { schemeId } = req.params;
    const [rows] = await db.query('SELECT * FROM parts WHERE scheme_id = ? ORDER BY position_number', [schemeId]);
    res.json(rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: error.message });
  }
});

// Получить предложения по детали
router.get('/offers/:partId', async (req, res) => {
  try {
    const { partId } = req.params;
    const [rows] = await db.query(`
      SELECT o.*, u.company_name, u.phone as contact_phone, u.email as contact_email
      FROM seller_offers o
      JOIN users u ON o.seller_id = u.id
      WHERE o.part_id = ? AND o.is_active = true
      ORDER BY o.price ASC
    `, [partId]);
    res.json(rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: error.message });
  }
});

// ========= ДИНАМИЧЕСКИЕ МАРШРУТЫ =========

router.get('/brands', async (req, res) => {
  try {
    const [rows] = await db.query('SELECT DISTINCT brand FROM cars ORDER BY brand');
    res.json(rows.map(r => r.brand));
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

router.get('/models/:brand', async (req, res) => {
  try {
    const [rows] = await db.query('SELECT DISTINCT model FROM cars WHERE brand = ? ORDER BY model', [req.params.brand]);
    res.json(rows.map(r => r.model));
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

router.get('/years/:brand/:model', async (req, res) => {
  try {
    const { brand, model } = req.params;
    const [rows] = await db.query('SELECT DISTINCT year FROM cars WHERE brand = ? AND model = ? ORDER BY year DESC', [brand, model]);
    res.json(rows.map(r => r.year));
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

router.get('/search', async (req, res) => {
  try {
    const { brand, model, year } = req.query;
    let query = 'SELECT c.*, config.name as config_name, config.country, config.id as config_id FROM cars c JOIN configurations config ON c.id = config.car_id WHERE 1=1';
    const params = [];
    
    if (brand) { query += ' AND c.brand = ?'; params.push(brand); }
    if (model) { query += ' AND c.model = ?'; params.push(model); }
    if (year) { query += ' AND c.year = ?'; params.push(year); }
    
    const [rows] = await db.query(query, params);
    res.json(rows);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

router.get('/scheme/:carId/:systemCode', async (req, res) => {
  try {
    const { carId, systemCode } = req.params;
    const [rows] = await db.query(`
      SELECT s.*, sg.name as system_name
      FROM schemes s
      JOIN configurations c ON s.config_id = c.id
      JOIN system_groups sg ON s.system_group_id = sg.id
      WHERE c.car_id = ? AND sg.code = ?
    `, [carId, systemCode]);
    res.json(rows[0] || null);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

router.get('/groups/tree', async (req, res) => {
  try {
    const [rows] = await db.query('SELECT id, code, name, parent_id FROM system_groups ORDER BY sort_order');
    const tree = [];
    const map = {};
    rows.forEach(row => { map[row.id] = { ...row, children: [] }; });
    rows.forEach(row => {
      if (row.parent_id === null) tree.push(map[row.id]);
      else if (map[row.parent_id]) map[row.parent_id].children.push(map[row.id]);
    });
    res.json(tree);
  } catch (error) {
    res.status(500).json({ error: error.message });
  }
});

module.exports = router;