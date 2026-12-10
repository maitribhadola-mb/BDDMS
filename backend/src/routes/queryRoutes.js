const express = require("express");

const router = express.Router();

const db = require("../config/db");

// GET ALL QUERIES

router.get("/", (req, res) => {

    const sql =
        "SELECT * FROM queries";

    db.query(sql, (err, result) => {

        if (err) {
            return res
                .status(500)
                .json(err);
        }

        res.json(result);
    });
});

router.post("/", (req, res) => {

    const {
        village_id,
        project_id,
        sender_name,
        subject,
        message
    } = req.body;

    const sql = `
    INSERT INTO queries
    (
    village_id,
    project_id,
    sender_name,
    subject,
    message
    )
    VALUES (?, ?, ?, ?, ?)
    `;

    db.query(
        sql,
        [
            village_id,
            project_id,
            sender_name,
            subject,
            message
        ],
        (err, result) => {

            if(err){
                return res.status(500).json(err);
            }

            res.json({
                message:
                "Query Created Successfully"
            });
        }
    );
});

router.put("/reply/:id", (req, res) => {

    const queryId =
        req.params.id;

    const {
        reply_message,
        replied_by
    } = req.body;

    const sql = `
    UPDATE queries

    SET
    reply_message=?,
    replied_by=?,
    status='RESOLVED'

    WHERE id=?
    `;

    db.query(
        sql,
        [
            reply_message,
            replied_by,
            queryId
        ],

        (err, result) => {

            if (err) {
                return res
                    .status(500)
                    .json(err);
            }

            res.json({
                message:
                "Reply Submitted"
            });
        }
    );
});

module.exports = router;