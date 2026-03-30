<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title><%=application.getAttribute("appName")%></title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<link href="css/style.css" rel="stylesheet">
<script>
function showSpinner(){
	document.querySelector(".btn-login").disabled=true;
	document.getElementById("loadingSpinner").classList.remove("d-none");
}
</script>
</head>
<body>
<%@ include file="includes/header.jsp" %>
 <div class="login-container">
        <div class="login-card shadow">
            <h3 class="text-center">Create your account</h3>
            <div id="loadingSpinner" class=" text-center d-none mt-5 ">
            <div class="spinner-border text-light"></div>
            <p class="mt-2">Sending OTP ,please wait..</p>
            
            </div>
            <form action="SendRegisterOTPServlet" method="post" onsubmit="showSpinner()">
                <div class="mb-3">
                    <input type="text" name="name" class="form-control" placeholder="Full name" required>
                </div>
                 <div class="mb-3">
                    <input type="email" name="email" class="form-control" placeholder="Email" required>
                </div>
                 <div class="mb-3">
                    <input type="password" name="password" class="form-control" placeholder="Password"required>
                </div>
                <div class="mb-3">
                    <select name="role" class="form-select">
                       <option value="">select an option</option>
                       <option value="user">job seeker</option>
                       <option value="employer">employer</option>
                    </select>
                </div>
                <button type="submit" class="btn btn-login mt-2">Register</button>
            </form>
             <div class="text-center mt-3">
                <small> already have an account ?<a href="#"class="text-warning">Login</a></small>
             </div>
        </div>
    </div>
    <!--registration from end -->
    <%if("true".equals(request.getParameter("showOtp"))){ %>
    <div class="modal fade show" id="otpmodal" style="display:block;" aria-modal="true" role="dialog">
    <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content bg-dark text-white">
    <div class="modal-header">
    <h5 class="modal-title">Enter OTP sent to your email</h5>
    <button type="button" class="btn-close btn-close-white" aria-label="close" onclick="window.location.href='register.jsp'"></button>
    </div>
      <form action="VerifyRegisterOTPServlet" method="post">
        <div class="modal-body">
      <% if("invalid".equals(request.getParameter("error"))){%>
           <div class="alert alert-danger text-center py-1">❌invalid OTP. please try again</div>
           <%}%>
           <input type="text" name="otp" class="from-control mt-2" placeholder="Enter OTP">
        </div>
        <div class="modal-footer">
        <button type="submit" class="btn btn-success w-100">Verify & Register</button>
        </div>
      </form>
    </div>
    </div>
    </div>
    <script>
    document.body.classList.add("modal-open");
    </script>
<%} %>
<%@ include file="includes/footer.jsp" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>
</body>
</html>