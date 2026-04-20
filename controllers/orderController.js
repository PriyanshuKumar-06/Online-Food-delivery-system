const db = require('../config/db');

exports.createOrder = async (req, res) => {
    const connection = await db.getConnection();
    try {
        const { restaurantId, addressId, items, totalAmount, paymentMethod } = req.body;
        const userId = req.session.userId;

        // MySQL Transaction (COMMIT/ROLLBACK)
        await connection.beginTransaction();

        // SQL: INSERT with FK reference — Orders table
        const [orderResult] = await connection.execute(
            'INSERT INTO Orders (user_id, restaurant_id, address_id, total_amount, status) VALUES (?, ?, ?, ?, ?)',
            [userId, restaurantId, addressId, totalAmount, 'Pending']
        );

        const orderId = orderResult.insertId;

        // SQL: INSERT into Order_Items mapping
        for (let item of items) {
            await connection.execute(
                'INSERT INTO Order_Items (order_id, dish_id, quantity, price_at_order) VALUES (?, ?, ?, ?)',
                [orderId, item.dishId, item.quantity, item.price]
            );
        }

        // Add to payments table
        // SQL: INSERT with FK reference — Payments table
        await connection.execute(
            'INSERT INTO Payments (order_id, method, status, amount) VALUES (?, ?, ?, ?)',
            [orderId, paymentMethod, paymentMethod === 'COD' ? 'Pending' : 'Completed', totalAmount]
        );

        await connection.commit();
        res.status(201).json({ message: 'Order created successfully', orderId });
    } catch (error) {
        await connection.rollback();
        console.error(error);
        res.status(500).json({ error: 'Failed to create order' });
    } finally {
        connection.release();
    }
};

exports.getOrderHistory = async (req, res) => {
    try {
        const userId = req.session.userId;

        // SQL: INNER JOIN across Orders + Restaurants
        const [orders] = await db.execute(`
            SELECT o.order_id, o.total_amount, o.status, o.order_date, r.name as restaurant_name 
            FROM Orders o 
            INNER JOIN Restaurants r ON o.restaurant_id = r.restaurant_id 
            WHERE o.user_id = ? 
            ORDER BY o.order_date DESC
        `, [userId]);

        res.json(orders);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Database error' });
    }
};

exports.getOrderDetails = async (req, res) => {
    try {
        const { orderId } = req.params;

        // SQL: INNER JOIN across Order_Items + Dishes
        const [items] = await db.execute(`
            SELECT oi.quantity, oi.price_at_order, d.name as dish_name 
            FROM Order_Items oi 
            INNER JOIN Dishes d ON oi.dish_id = d.dish_id 
            WHERE oi.order_id = ?
        `, [orderId]);

        res.json(items);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Database error' });
    }
};
