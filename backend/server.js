const express = require("express");
const { exec } = require("child_process");

const app = express();
app.use(express.json());

app.get("/", (req,res)=>{
  res.send("Ash Panel backend running 🚀");
});

app.post("/run", (req,res)=>{
  exec(req.body.cmd,(e,stdout,stderr)=>{
    if(e) return res.send(stderr);
    res.send(stdout);
  });
});

app.listen(3001,()=>console.log("Backend running"));
