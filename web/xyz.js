function uname()
{
    var x = document.getElementById("u1").value;

    if (x.length > 3)
    {
        return true;
    }
    else
    {
        document.getElementById("s1").innerHTML = "Invalid user name";
        return false;
    }
}

function upass()
{
    var x = document.getElementById("u2").value;

    if (x.length > 3)
    {
        return true;    
    }
    else
    {
        document.getElementById("s2").innerHTML = "Invalid user pass";
        return false;
    }
}
        

function demo()
{
    document.getElementById("s1").innerHTML = "";
    document.getElementById("s2").innerHTML = "";
  
   
    var a = uname();
    var b = upass();
    if (a && b )
    {
        document.form1.submit();
    }
}