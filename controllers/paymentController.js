const db = require('../config/db');

exports.createPayment = async (req, res) => {
    try {
        const { orderId, method, amount } = req.body;

        // SQL: INSERT with FK reference - Payments table
        const [result] = await db.execute(
            'INSERT INTO Payments (order_id, method, amount, status) VALUES (?, ?, ?, ?)',
            [orderId, method, amount, 'Completed'] // Assuming 'Completed' for simplicity in this endpoint
        );

        res.status(201).json({ message: 'Payment recorded', paymentId: result.insertId });
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Database error' });
    }
};
