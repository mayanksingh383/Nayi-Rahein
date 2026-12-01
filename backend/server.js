
const mongoose = require("mongoose");
require("dotenv").config();

async function connectDB() {
    try {
        await mongoose.connect(process.env.MONGO_URI);

        console.log("MongoDB Connected Successfully!");
        console.log("Database:", mongoose.connection.name);

    } catch (error) {
        console.log("MongoDB Connection Failed:", error.message);
    } finally {
        await mongoose.disconnect();
    }
}

connectDB();
