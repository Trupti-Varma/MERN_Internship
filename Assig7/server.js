const express = require('express')
const dotenv = require('dotenv')
dotenv.config()
const db = require('./db')

const app = express()
app.use(express.json())

app.get("/users", async (req, res) => {
    const sql = "SELECT * FROM users"
    const [rows] = await db.execute(sql)
    res.json(rows)
})

app.get("/users/:id", async (req, res) => {
    const sql = "SELECT * FROM users WHERE id = ?"
    const [rows] = await db.execute(sql, [req.params.id])
    if(rows[0])
        res.json(rows[0])
    else
        res.json("user Not Found")
})

app.get("/users/:email", async (req, res) => {
    const sql = "SELECT * FROM users WHERE email = ?"
    const [rows] = await db.execute(sql, [req.params.email])
    if(rows[0])
        res.json(rows[0])
    else
        res.json("User not found")
})

app.post("/users", async (req, res) => {
    const sql = "INSERT INTO users VALUES (?,?,?,?,?)"
    const {id, name, passwd, email, mobile, birth, address, role} = req.body
    const [result] = await db.execute(sql, [id, name, passwd, email, mobile, birth, address, role])
    if(result.affectedRows === 1)
        res.json("User saved")
    else
        res.json("User not saved")
})


app.put("/users", async (req, res) => {
    const sql = "UPDATE users SET name=?, mobile=?, role=? WHERE id=?"

    const {id, name, mobile, role} = req.body

    const [result] = await db.execute(sql, [name, mobile, role, id])

    if(result.affectedRows === 1)
        res.json("User updated")
    else
        res.json("User not updated")
})

app.delete("/users/:id", async (req, res) => {
    const sql = "DELETE FROM users WHERE id = ?"
    const [result] = await db.execute(sql, [req.params.id])
    if(result.affectedRows === 1)
        res.json("User Deleted")
    else
        res.json("User not deleted")
})

app.listen(process.env.PORT, (err) => {
    console.log(`server started at port ${process.env.PORT}`)
})
