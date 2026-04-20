const db = require('../config/db');

exports.getAllRestaurants = async (req, res) => {
    try {
        const { cuisine_type, area } = req.query;
        let query = 'SELECT * FROM Restaurants WHERE is_active = TRUE';
        const params = [];

        if (cuisine_type) {
            // SQL: SELECT with WHERE clause
            query += ' AND cuisine_type = ?';
            params.push(cuisine_type);
        }

        if (area) {
            query += ' AND area = ?';
            params.push(area);
        }

        // SQL: SELECT
        const [restaurants] = await db.execute(query, params);
        res.json(restaurants);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Database error' });
    }
};

exports.getRestaurantById = async (req, res) => {
    try {
        // SQL: SELECT with WHERE clause
        const [restaurant] = await db.execute('SELECT * FROM Restaurants WHERE restaurant_id = ? AND is_active = TRUE', [req.params.id]);
        
        if (restaurant.length === 0) {
            return res.status(404).json({ error: 'Restaurant not found' });
        }
        res.json(restaurant[0]);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Database error' });
    }
};
