const express = require("express");

const router = express.Router();

const db = require("../config/db");


// GET ALL TASKS

router.get("/", (req, res) => {

    const sql = "SELECT * FROM tasks";

    db.query(sql, (err, result) => {

        if (err) {
            return res.status(500).json(err);
        }

        res.json(result);
    });
});


// CREATE NEW TASK

router.post("/", (req, res) => {

    const {
        title,
        description,
        village_id,
        assigned_by,
        deadline
    } = req.body;

    const sql = `
        INSERT INTO tasks
        (
            title,
            description,
            village_id,
            assigned_by,
            deadline
        )
        VALUES (?, ?, ?, ?, ?)
    `;

    db.query(
        sql,
        [
            title,
            description,
            village_id,
            assigned_by,
            deadline
        ],
        (err, result) => {

            if (err) {
                return res.status(500).json(err);
            }

            res.json({
                message:
                    "Task Created Successfully"
            });
        }
    );
});


// COMPLETE TASK

router.put("/complete/:id", (req, res) => {

    const taskId = req.params.id;

    const sql = `
        UPDATE tasks
        SET status='COMPLETED'
        WHERE id=?
    `;

    db.query(
        sql,
        [taskId],

        (err, result) => {

            if (err) {
                return res.status(500).json(err);
            }

            res.json({
                message:
                    "Task Completed Successfully"
            });
        }
    );
});

module.exports = router;