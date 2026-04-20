const db = require('../config/db');

exports.getDashboardData = async (req, res) => {
    try {
        const tables = [
            'Users', 'Addresses', 'Restaurants', 'Dishes', 
            'Orders', 'Order_Items', 'Payments', 'Reviews'
        ];

        let dashboardData = [];

        for (let table of tables) {
            // Because of safety in dynamic SQL, only allow specific predefined table names (above)
            // SQL: Aggregate - COUNT(*)
            const [[countRow]] = await db.execute(`SELECT COUNT(*) as count FROM ${table}`);
            
            // SQL: SELECT *
            const [data] = await db.execute(`SELECT * FROM ${table}`);

            dashboardData.push({
                tableName: table,
                count: countRow.count,
                data: data
            });
        }

        // Add additional complex queries as per requirements
        
        // SQL: Subquery - users with at least one order
        const [activeUsers] = await db.execute(`
            SELECT name, email 
            FROM Users 
            WHERE user_id IN (SELECT DISTINCT user_id FROM Orders)
        `);

        // SQL: HAVING - restaurants with more than 1 order
        const [popularRestaurants] = await db.execute(`
            SELECT r.name, COUNT(o.order_id) as total_orders 
            FROM Restaurants r
            INNER JOIN Orders o ON r.restaurant_id = o.restaurant_id
            GROUP BY r.restaurant_id, r.name 
            HAVING total_orders > 1
        `);

        res.json({
            tables: dashboardData,
            queries: {
                activeUsers,
                popularRestaurants
            }
        });

    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Database error' });
    }
};
