const db = require('../config/database');

// Получить все марки
const getBrands = async (req, res) => {
  try {
    const [rows] = await db.query('SELECT DISTINCT brand FROM cars ORDER BY brand');
    res.json(rows.map(r => r.brand));
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Ошибка сервера' });
  }
};

// Получить модели по марке
const getModels = async (req, res) => {
  try {
    const { brand } = req.params;
    const [rows] = await db.query(
      'SELECT DISTINCT model FROM cars WHERE brand = ? ORDER BY model',
      [brand]
    );
    res.json(rows.map(r => r.model));
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Ошибка сервера' });
  }
};

// Получить годы по марке и модели
const getYears = async (req, res) => {
  try {
    const { brand, model } = req.params;
    const [rows] = await db.query(
      'SELECT DISTINCT year FROM cars WHERE brand = ? AND model = ? ORDER BY year DESC',
      [brand, model]
    );
    res.json(rows.map(r => r.year));
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Ошибка сервера' });
  }
};

// Поиск автомобилей
const searchCars = async (req, res) => {
  try {
    const { brand, model, year } = req.query;
    let query = `
      SELECT c.*, config.name as config_name, config.country 
      FROM cars c
      JOIN configurations config ON c.id = config.car_id
      WHERE 1=1
    `;
    const params = [];
    
    if (brand) {
      query += ' AND c.brand = ?';
      params.push(brand);
    }
    if (model) {
      query += ' AND c.model = ?';
      params.push(model);
    }
    if (year) {
      query += ' AND c.year = ?';
      params.push(year);
    }
    
    const [rows] = await db.query(query, params);
    res.json(rows);
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Ошибка сервера' });
  }
};

// Получить схему по автомобилю и системе
const getSchemeByCar = async (req, res) => {
  try {
    const { carId, systemId } = req.params;
    
    const [schemes] = await db.query(`
      SELECT s.*, sg.name as system_name
      FROM schemes s
      JOIN configurations c ON s.config_id = c.id
      JOIN system_groups sg ON s.system_group_id = sg.id
      WHERE c.car_id = ? AND sg.code = ?
    `, [carId, systemId]);
    
    if (schemes.length === 0) {
      return res.json(null);
    }
    
    res.json(schemes[0]);
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Ошибка сервера' });
  }
};

// Получить детали по схеме
const getPartsByScheme = async (req, res) => {
  try {
    const { schemeId } = req.params;
    const [parts] = await db.query(
      'SELECT * FROM parts WHERE scheme_id = ? ORDER BY position_number',
      [schemeId]
    );
    res.json(parts);
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Ошибка сервера' });
  }
};

// Получить предложения по детали
const getOffersByPart = async (req, res) => {
  try {
    const { partId } = req.params;
    const [offers] = await db.query(`
      SELECT o.*, u.company_name, u.phone as seller_phone, u.email as seller_email
      FROM seller_offers o
      JOIN users u ON o.seller_id = u.id
      WHERE o.part_id = ? AND o.is_active = true
      ORDER BY o.price ASC
    `, [partId]);
    res.json(offers);
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Ошибка сервера' });
  }
};

module.exports = {
  getBrands,
  getModels,
  getYears,
  searchCars,
  getSchemeByCar,
  getPartsByScheme,
  getOffersByPart
};
