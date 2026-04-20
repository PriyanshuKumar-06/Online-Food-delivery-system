const db = require('../config/db');
const bcrypt = require('bcrypt');

exports.register = async (req, res) => {
    try {
        const { name, email, password, phone } = req.body;
        
        // Hash password
        const hashedPassword = await bcrypt.hash(password, 10);

        // SQL: INSERT with Prepared Statement
        const [result] = await db.execute(
            'INSERT INTO Users (name, email, password, phone) VALUES (?, ?, ?, ?)',
            [name, email, hashedPassword, phone]
        );

        req.session.userId = result.insertId;
        res.status(201).json({ message: 'User registered successfully', userId: result.insertId });
    } catch (error) {
        console.error(error);
        if (error.code === 'ER_DUP_ENTRY') {
            return res.status(400).json({ error: 'Email already exists' });
        }
        res.status(500).json({ error: 'Database error' });
    }
};

exports.login = async (req, res) => {
    try {
        const { email, password } = req.body;

        // SQL: SELECT with WHERE clause
        const [users] = await db.execute('SELECT * FROM Users WHERE email = ?', [email]);

        if (users.length === 0) {
            return res.status(401).json({ error: 'Invalid email or password' });
        }

        const user = users[0];
        const match = await bcrypt.compare(password, user.password);

        if (!match) {
            return res.status(401).json({ error: 'Invalid email or password' });
        }

        req.session.userId = user.user_id;
        res.json({ message: 'Logged in successfully', user: { id: user.user_id, name: user.name, email: user.email } });
    } catch (error) {
        console.error(error);
        res.status(500).json({ error: 'Database error' });
    }
};

exports.logout = (req, res) => {
    req.session.destroy();
    res.json({ message: 'Logged out successfully' });
};

exports.getCurrentUser = async (req, res) => {
    if (!req.session.userId) {
        return res.status(401).json({ error: 'Not logged in' });
    }
    
    // SQL: SELECT with WHERE clause
    const [users] = await db.execute('SELECT user_id, name, email, phone FROM Users WHERE user_id = ?', [req.session.userId]);
    
    if (users.length > 0) {
        res.json(users[0]);
    } else {
        res.status(404).json({ error: 'User not found' });
    }
};
