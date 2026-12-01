
const express = require("express");
const cors = require("cors");
const session = require("express-session");
const path = require("path");

const authRoutes = require("./routes/authRoutes");
const profileRoutes = require("./routes/profileRoutes");
const documentRoutes = require("./routes/documentRoutes");
const requestRoutes = require("./routes/requestRoutes");
const announcementRoutes = require("./routes/announcementRoutes");
const notificationRoutes = require("./routes/notificationRoutes");
const reportRoutes = require("./routes/reportRoutes");

const {
    requireAuth,
    requireRole
} = require("./middleware/authMiddleware");

const app = express();

// Dynamic CORS configuration
const allowedOriginPatterns = [
    /^http:\/\/localhost:5500$/,
    /^http:\/\/127\.0\.0\.1:5500$/,
    /^http:\/\/192\.168\.\d{1,3}\.\d{1,3}:5500$/,
    /^https:\/\/category-shield-drums-wesley\.trycloudflare\.com$/
];

app.use(cors({
    origin: (origin, callback) => {
        if (!origin) {
            return callback(null, true);
        }

        const isAllowed = allowedOriginPatterns.some(pattern =>
            pattern.test(origin)
        );

        if (isAllowed) {
            return callback(null, true);
        }

        return callback(new Error("Not allowed by CORS"));
    },
    credentials: true
}));

app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.set("trust proxy", 1);

app.use(session({
    secret: process.env.SESSION_SECRET,
    resave: false,
    saveUninitialized: false,
    cookie: {
        httpOnly: true,
        secure: true,
        sameSite: "none"
    }
}));

app.use(
    "/uploads/document-previews",
    express.static(path.join(__dirname, "uploads/document-previews"))
);

app.use(
    "/uploads/profile-images",
    express.static(path.join(__dirname, "uploads/profile-images"))
);

// API Routes
app.use("/api/auth", authRoutes);
app.use("/api/profile", profileRoutes);
app.use("/api/documents", documentRoutes);
app.use("/api/requests", requestRoutes);
app.use("/api/announcements", announcementRoutes);
app.use("/api/notifications", notificationRoutes);
app.use("/api/reports", reportRoutes);

module.exports = app;
