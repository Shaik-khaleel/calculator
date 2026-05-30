<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
<title>Result</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family:Arial,sans-serif;

    background:linear-gradient(
            -45deg,
            #ff416c,
            #ff4b2b,
            #1e90ff,
            #00c9a7
    );

    background-size:400% 400%;
    animation:bgMove 8s ease infinite;
}

@keyframes bgMove{
    0%{background-position:0% 50%;}
    50%{background-position:100% 50%;}
    100%{background-position:0% 50%;}
}

.result-box{

    width:450px;

    padding:35px;

    text-align:center;

    border-radius:25px;

    background:rgba(255,255,255,0.15);

    backdrop-filter:blur(15px);

    color:white;

    box-shadow:0 0 30px rgba(0,0,0,.3);

    animation:popup 1s ease;
}

@keyframes popup{
    from{
        opacity:0;
        transform:scale(.5);
    }
    to{
        opacity:1;
        transform:scale(1);
    }
}

.title{

    font-size:32px;

    font-weight:bold;

    animation:bounce 2s infinite;
}

@keyframes bounce{
    0%,100%{
        transform:translateY(0);
    }

    50%{
        transform:translateY(-8px);
    }
}

.expression{

    margin-top:20px;

    font-size:28px;

    font-weight:bold;
}

.answer{

    margin-top:20px;

    font-size:60px;

    font-weight:bold;

    color:yellow;

    text-shadow:
            0 0 10px white,
            0 0 20px yellow,
            0 0 40px yellow;

    animation:glow 1.5s infinite alternate;
}

@keyframes glow{
    from{
        transform:scale(1);
    }
    to{
        transform:scale(1.1);
    }
}

.btn{

    display:inline-block;

    margin-top:25px;

    padding:12px 25px;

    border-radius:30px;

    text-decoration:none;

    font-weight:bold;

    background:white;

    color:#ff416c;

    transition:.4s;
}

.btn:hover{

    transform:scale(1.1);

    background:yellow;
}

.error{
    color:#ffeb3b;
    font-size:24px;
    font-weight:bold;
}

</style>
</head>

<body>

<div class="result-box">

<%
String error = (String)request.getAttribute("error");

if(error != null){
%>

<div class="error">
❌ <%= error %>
</div>

<%
}else{
%>

<div class="title">
🎉 SUCCESS 🎉
</div>

<div class="expression">
<%= request.getAttribute("first") %>
<%= request.getAttribute("symbol") %>
<%= request.getAttribute("second") %>
</div>

<div class="answer">
<%= request.getAttribute("result") %>
</div>

<%
}
%>

<a href="index.html" class="btn">
🔄 New Calculation
</a>

</div>

</body>
</html>