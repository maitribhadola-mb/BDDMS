const express = require("express");

const router = express.Router();

const db = require("../config/db");

// GET ALL MESSAGES

router.get("/", (req, res) => {

    db.query(
        "SELECT * FROM messages ORDER BY id ASC",

        (err, result) => {

            if (err) {
                return res.status(500).json(err);
            }

            res.json(result);
        }
    );
});

// SEND MESSAGE

router.post("/", (req, res) => {

    const {
        sender_id,
        receiver_id,
        sender_name,
        receiver_name,
        message
    } = req.body;

    const sql = `
        INSERT INTO messages
        (
            sender_id,
            receiver_id,
            sender_name,
            receiver_name,
            message
        )

        VALUES (?, ?, ?, ?, ?)
    `;

    db.query(
        sql,

        [
            sender_id,
            receiver_id,
            sender_name,
            receiver_name,
            message
        ],

        (err, result) => {

            if (err) {
                return res.status(500).json(err);
            }

            res.json({
                message: "Message Sent"
            });
        }
    );
});

module.exports = router;
