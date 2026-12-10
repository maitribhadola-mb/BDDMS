const express = require("express");
const cors = require("cors");

const db = require("./config/db");

const talukaRoutes = require("./routes/talukaRoutes");
const villageRoutes = require("./routes/villageRoutes");
const projectRoutes = require("./routes/projectRoutes");
const queryRoutes = require("./routes/queryRoutes");
const authRoutes = require("./routes/authRoutes");
const taskRoutes = require("./routes/taskRoutes");
const photoRoutes = require("./routes/photoRoutes");
const reportRoutes = require("./routes/reportRoutes");
const messageRoutes = require("./routes/messageRoutes");


const app = express();

app.use(cors());
app.use(express.json());

// ROUTES

app.use("/api/talukas", talukaRoutes);

app.use("/api/villages", villageRoutes);

app.use("/api/projects", projectRoutes);

app.use("/api/queries", queryRoutes);

app.use("/api/auth", authRoutes);

app.use("/api/tasks", taskRoutes);

app.use("/api/photos", photoRoutes);

app.use("/api/reports", reportRoutes);

app.use("/api/messages", messageRoutes);

// HOME API

app.get("/", (req, res) => {
    res.send("BDDMS Backend Running");
});

// SERVER

app.listen(5000, () => {
    console.log(
        "Server Running On Port 5000"
    );
});