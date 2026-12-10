const express = require("express");

const router = express.Router();

const db = require("../config/db");

router.get("/", (req, res) => {

    const sql =
    "SELECT * FROM projects";

    db.query(sql, (err, result) => {

        if (err) {
            return res.status(500)
                .json(err);
        }

        res.json(result);
    });

});

router.get("/village/:id", (req, res) => {

    const villageId =
        req.params.id;

    const sql = `
        SELECT *
        FROM projects
        WHERE village_id = ?
    `;

    db.query(
        sql,
        [villageId],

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