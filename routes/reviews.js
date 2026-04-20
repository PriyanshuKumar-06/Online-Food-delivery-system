const express = require('express');
const router = express.Router();
const reviewController = require('../controllers/reviewController');
const isAuthenticated = require('../middleware/auth');

router.post('/', isAuthenticated, reviewController.addReview);
router.get('/:restaurantId', reviewController.getReviewsForRestaurant);

module.exports = router;
