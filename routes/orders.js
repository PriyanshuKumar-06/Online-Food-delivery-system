const express = require('express');
const router = express.Router();
const orderController = require('../controllers/orderController');
const isAuthenticated = require('../middleware/auth');

router.post('/', isAuthenticated, orderController.createOrder);
router.get('/', isAuthenticated, orderController.getOrderHistory);
router.get('/:orderId', isAuthenticated, orderController.getOrderDetails);

module.exports = router;
