const express=require('express');
const app=express();
const PORT=3000;
app.get("/",(req,res)=>{
 res.send("Git collab");
})
app.listen(Port,()=>{
 console.log("app listening at localhost ${PORT}");
});

