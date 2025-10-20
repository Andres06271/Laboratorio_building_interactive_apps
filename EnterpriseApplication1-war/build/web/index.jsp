<%-- 
    Document   : index
    Created on : 9/10/2025, 11:21:47 AM
    Author     : afmon
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
    </head>
    <body>
        
        <p>
            <form name="Formulario de ingreso nombre" action="response.jsp" method="post">
                Escriba su nombre: <input type="text" name="name" value=""/><br><br>
                Digite su fecha de nacimiento: <input type="date" name="birthday"/>
                <input type="submit" value="OK" />
            </form>  
        </p>
        
                
    </body>
</html>
