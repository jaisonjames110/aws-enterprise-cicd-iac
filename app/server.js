const express = require("express"); 
const app = express(); 
const port = process.env.PORT || 3000; 
// Main application page 
app.get("/", (req, res) => { 
res.send(` 
<html> 
<head> 
<title>AWS Enterprise CI/CD Lab</title> 
</head> 
<body style="font-family:Arial;text-align:center;margin-top:80px"> 
<h1>AWS Enterprise CI/CD Pipeline</h1> 
<p>Deployed using CodeBuild, ECR and ECS Fargate.</p> 
<p>Docker is running in the AWS build environment.</p> 
</body> 
</html> 
`); 
}); 
// Application Load Balancer health check 
app.get("/health", (req, res) => { 
res.status(200).json({ 
status: "healthy", 
application: "AWS Enterprise CI/CD" 
}); 
}); 
app.listen(port, "0.0.0.0", () => { 
console.log(`Application listening on port ${port}`); 
}); 