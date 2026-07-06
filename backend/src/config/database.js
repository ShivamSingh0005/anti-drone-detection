// Database Configuration
const mongoose = require('mongoose');
const logger = require('./logger');

const connectDB = async () => {
    try {
        // Skip MongoDB if not configured
        if (!process.env.MONGODB_URI) {
            logger.warn('MongoDB URI not configured - running without database');
            return;
        }

        const conn = await mongoose.connect(process.env.MONGODB_URI, {
            useNewUrlParser: true,
            useUnifiedTopology: true,
        });

        logger.info(`MongoDB Connected: ${conn.connection.host}`);

        // Handle connection events
        mongoose.connection.on('error', (err) => {
            logger.error('MongoDB connection error:', err);
        });

        mongoose.connection.on('disconnected', () => {
            logger.warn('MongoDB disconnected');
        });

        mongoose.connection.on('reconnected', () => {
            logger.info('MongoDB reconnected');
        });

    } catch (error) {
        logger.error('Error connecting to MongoDB:', error);
        logger.warn('Continuing without database...');
        // Don't exit - allow server to run without DB
    }
};

module.exports = connectDB;
