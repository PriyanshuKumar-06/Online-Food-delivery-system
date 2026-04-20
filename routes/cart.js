const express = require('express');
const router = express.Router();
const cartController = require('../controllers/cartController');
const isAuthenticated = require('../middleware/auth');

router.get('/addresses', isAuthenticated, cartController.getUserAddresses);
router.post('/addresses', isAuthenticated, cartController.addAddress);

module.exports = router;
