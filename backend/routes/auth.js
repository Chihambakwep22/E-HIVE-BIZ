const express = require('express');
const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const User = require('../models/User');
const axios = require('axios');

const router = express.Router();

// Signup
router.post('/signup', async (req, res) => {
  const { phone, name, pin } = req.body;
  try {
    const hashedPin = await bcrypt.hash(pin, 10);
    const user = new User({ phone, name, pin: hashedPin });
    await user.save();
    res.status(201).json({ message: 'User created' });
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
});

// Login
router.post('/login', async (req, res) => {
  const { phone, pin } = req.body;
  try {
    const user = await User.findOne({ phone });
    if (!user || !(await bcrypt.compare(pin, user.pin))) {
      return res.status(401).json({ error: 'Invalid credentials' });
    }
    const token = jwt.sign({ id: user._id }, process.env.JWT_SECRET || 'secret');
    res.json({ token, user });
  } catch (error) {
    res.status(400).json({ error: error.message });
  }
});

// EcoCash integration placeholder
router.post('/ecocash/verify', async (req, res) => {
  // Integrate with EcoCash API here
  // For now, mock response
  res.json({ verified: true });
});

module.exports = router;