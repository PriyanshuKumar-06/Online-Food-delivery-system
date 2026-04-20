const db = require('../config/db');

exports.getUserAddresses = async (req, res) => {
    try {
        // SQL: SELECT with WHERE clause
        const [addresses] = await db.execute('SELECT * FROM Addresses WHERE user_id = ?', [req.session.userId]);
        res.json(addresses);
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Database error' });
    }
};

exports.addAddress = async (req, res) => {
    try {
        const { street, city, pincode } = req.body;
        
        // SQL: INSERT with FK reference - Addresses table
        const [result] = await db.execute(
            'INSERT INTO Addresses (user_id, street, city, pincode) VALUES (?, ?, ?, ?)',
            [req.session.userId, street, city, pincode]
        );
        res.status(201).json({ message: 'Address added', addressId: result.insertId });
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Database error' });
    }
};
