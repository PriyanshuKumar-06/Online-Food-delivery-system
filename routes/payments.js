const express = require('express');
const router = express.Router();
const paymentController = require('../controllers/paymentController');
const isAuthenticated = require('../middleware/auth');

router.post('/', isAuthenticated, paymentController.createPayment);

module.exports = router;
