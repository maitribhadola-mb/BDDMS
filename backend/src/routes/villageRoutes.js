const express = require("express");

const router = express.Router();

const db = require("../config/db");

// GET ALL VILLAGES
router.get("/", (req, res) => {

    const sql = "SELECT * FROM villages";

    db.query(sql, (err, result) => {

        if (err) {
            return res
                .status(500)
                .json(err);
        }

        res.json(result);
    });
});

// GET VILLAGES BY TALUKA ID
router.get("/taluka/:id", (req, res) => {

    const talukaId = req.params.id;

    const sql = `
        SELECT *
        FROM villages
        WHERE taluka_id = ?
    `;

    db.query(
        sql,
        [talukaId],
        (err, result) => {

            if (err) {
                return res
                    .status(500)
                    .json(err);
            }

            res.json(result);
        }
    );
});

module.exports = router;