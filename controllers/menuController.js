const db = require('../config/db');

exports.getDishesByRestaurant = async (req, res) => {
    try {
        const { restaurantId } = req.params;
        
        // SQL: SELECT with WHERE clause
        const [dishes] = await db.execute('SELECT * FROM Dishes WHERE restaurant_id = ? AND is_available = TRUE', [restaurantId]);
        
        res.json(dishes);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Database error' });
    }
};
