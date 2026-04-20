const db = require('../config/db');

exports.addReview = async (req, res) => {
    try {
        const { restaurantId, rating, comment } = req.body;
        const userId = req.session.userId;

        // SQL: INSERT with FK reference - Reviews table
        await db.execute(
            'INSERT INTO Reviews (user_id, restaurant_id, rating, comment) VALUES (?, ?, ?, ?)',
            [userId, restaurantId, rating, comment]
        );

        res.status(201).json({ message: 'Review added successfully' });
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Database error' });
    }
};

exports.getReviewsForRestaurant = async (req, res) => {
    try {
        const { restaurantId } = req.params;

        // SQL: SELECT with INNER JOIN for User details
        const [reviews] = await db.execute(`
            SELECT r.rating, r.comment, r.reviewed_at, u.name 
            FROM Reviews r 
            INNER JOIN Users u ON r.user_id = u.user_id 
            WHERE r.restaurant_id = ?
            ORDER BY r.reviewed_at DESC
        `, [restaurantId]);

        // SQL: Aggregate - AVG()
        const [[{ avgRating }]] = await db.execute(
            'SELECT AVG(rating) as avgRating FROM Reviews WHERE restaurant_id = ?',
            [restaurantId]
        );

        res.json({ reviews, avgRating: avgRating ? parseFloat(avgRating).toFixed(1) : 0 });
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Database error' });
    }
};
