const express = require('express');
const Item = require('../models/Item');
const User = require('../models/User');
const jwt = require('jsonwebtoken');
const axios = require('axios');

const router = express.Router();

// Middleware to verify token
const auth = (req, res, next) => {
  const token = req.header('Authorization')?.replace('Bearer ', '');
  if (!token) return res.status(401).json({ error: 'No token' });
  try {
    const decoded = jwt.verify(token, process.env.JWT_SECRET || 'secret');
    req.user = decoded.id;
    next();
  } catch (error) {
    res.status(401).json({ error: 'Invalid token' });
  }
};

// Get all items
router.get('/items', async (req, res) => {
  try {
    const items = await Item.find().populate('seller', 'name phone');
    res.json(items);
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
});

// Add item
router.post('/items', auth, async (req, res) => {
  const { title, price, type, category, image } = req.body;
  try {
    const item = new Item({ title, price, type, category, image, seller: req.user });
    await item.save();
    res.status(201).json(item);
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
});

// Buy item
router.post('/buy/:id', auth, async (req, res) => {
  try {
    const item = await Item.findById(req.params.id);
    const buyer = await User.findById(req.user);
    if (buyer.balance < item.price) {
      return res.status(400).json({ error: 'Insufficient balance' });
    }
    // Process EcoCash payment here
    // Mock payment
    buyer.balance -= item.price;
    await buyer.save();
    res.json({ message: 'Purchase successful' });
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
});

module.exports = router;