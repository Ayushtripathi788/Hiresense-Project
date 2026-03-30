<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employer DashBoard |<%=application.getAttribute("appName")%></title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65"
	crossorigin="anonymous">
<link href="css/style.css" rel="stylesheet">
</head>
<body>
	<%@ include file="includes/header.jsp"%>
	<%
	//int userId=(int) session.getAttribute("userId");
	if (session == null || session.getAttribute("userId") == null
			|| !"employer".equals((String) session.getAttribute("userRole"))) {
		response.sendRedirect("login.jsp");
		return;
	}
	%>
	<main class="container py-5">
		<h2 class="mb-4">welcome, <%=session.getAttribute("userName") %> 👔</h2>

		<div class="py-4 mb-3 job-form-card">
			<h5>post a new job</h5>
			<form action="PostJobServlet" method="post">
				<div class="mb-3">
					<input type="text" class="form-control" placeholder="job Title"
						name="title" required />
				</div>
				<div class="mb-3">
					<textarea name="description" class="form-control"
						placeholder="job description" required></textarea>
				</div>
				<div>
					<input type="text" name="skills" class="form-control"
						placeholder="skills required (comma seperated)" required />
				</div>
				<div>
					<input type="text" name="company" class="form-control"
						placeholder="company name" required />
				</div>
				<div class="mb-3">
					<select name="location" class="form-select">
						<option value="" disabled selected>select Location</option>
						<option value="banglore">banglore</option>
						<option value="mumbai">mumbai</option>
						<option value="delhi">delhi</option>
						<option value="pune">pune</option>
						<option value="chennai">chennai</option>
						<option value="hyderabad">hyderabad</option>
						<option value="kolkata">kolkata</option>
						<option value="varansi">varansi</option>
					</select>
				</div>

				<div class="mb-3">
					<select name="experience" class="form-select">
						<option value="" disabled selected>experience Level</option>
						<option value="fresher">fresher</option>
						<option value="1-3 year">1-3 year</option>
						<option value="3-5 year">3-5 year</option>
						<option value="5+">5+</option>
					</select>
				</div>
				<div class="mb-3">
					<select name="packageLpa" class="form-select">
						<option value="" disabled selected>Package (Lpa)</option>
						<option value="">fresher</option>
						<option value="1-3 Lpa">1-3 Lpa</option>
						<option value="3-5 lpa">3-5 lpa</option>
						<option value="5-7 Lpa">5-7 Lpa</option>
						<option value="7-10 lpa">7-10 lpa</option>
						<option value="10+ Lpa">10+ Lpa</option>
					</select>
				</div>
				<div class="mb-3">
					<input type="number" name="vacancies" class="form-control"
						placeholder="number of vacancies" required />
				</div>
				<button type="submit" class="btn btn-login">Post Job</button>
			</form>
		</div>

		<!--search and filter job-->
		<form action="EmployerDashboardServlet" method="post">
			<div class="row g-2">
				<div class="col-md-4">
					<input type="text" name="search" class="form-control"
						placeholder="Search by title" value="${param.search}"required />
				</div>
				<div class="col-md-3">
					<select name="status" class="form-select">
						<option value="" disabled selected>Filter by Status</option>
						<option value="active"${param.status=='active'?'selected':''}>Active</option>
						<option value="Inactive"${param.status=='inactive'?'selected':''} >Inactive</option>
					</select>
				</div>
				<div class="col-md-3">
					<select name="sort" class="form-select">
						<option value="" disabled selected>Sort by Applicants</option>
						<option value="asc"${param.sort=='asc'?'selected':''}>Least to most</option>
						<option value="desc"${param.sort=='desc'?'selected':''}>Most to least</option>
					</select>
				</div>
				<div class="col-md-2">
					<button type="submit" class="btn btn-login">Search</button>
				</div>
			</div>
		</form>
		
		<!--search and filter job end-->
		 <!-- posted jobs
		<div class="card p-4 mt-4">
			<h5 class="text-dark">📃Your posted jobs</h5>
			<table class="table">
				<thead>
					<tr>
						<th>Job Title</th>
						<th>Application</th>
						<th>Status</th>
						<th>Action</th>
					</tr>
				</thead>
				<tbody>
					<tr>
						<td>Software Developement</td>
						<td>5</td>
						<td>Status</td>
						<td><a href="#" class="btn btn-info">View</a> <a href="#"
							class="btn btn-warning">Deactive/Active</a></td>
					</tr>
					<tr>
						<td colspan="4" class="text-center">No jobs posted yet</td>
					</tr>
				</tbody>
			</table>
		</div>
		posted jobs end --> 
		<%
		java.util.List<hiresenseapp.pojo.JobPojo>jobList=(java.util.List<hiresenseapp.pojo.JobPojo>)request.getAttribute("jobList");
		if (jobList!=null&& !jobList.isEmpty()){
		%>
		<div class="card bh-glass p-4"> 
		<h5> <%=jobList.get(0).getCompany() %>'s posted Job</h5>
		<table class="table text-white mt-3">
		 <thead>
		       <tr>
		       <th>Job Title</th>
		       <th>Applicants</th>
		       <th>Status</th>
		       <th>Action</th>
		       </tr>
		 </thead>
		 <tbody>
		 <%
		 for(hiresenseapp.pojo.JobPojo pojo:jobList){
		 %>
		 <tr>
		    <td><%=pojo.getTitle() %></td>
		    <td><%=pojo.getApplicantCount()%></td>
		    <td><%=pojo.getStatus().toUpperCase()%></td>
		    <td>
		       <a href="ViewApplicantServlet?jobId=<%=pojo.getId()%>" class="btn btn-sm btn-info">View</a>
		       <a href="ToggleJobStatusServlet?jobId=<%=pojo.getId()%>" class="btn btn-sm<%="active".equals(pojo.getStatus())?"btn-warning":"btn-succes"%>"><%="active".equals(pojo.getStatus())?"Deactivate":"Activate" %></a>
		    </td>
		    </tr>
		    <%} %>
		 </tbody>
		</table>
		</div>
		<%}else{
		     %>
			<p class="text-center"> No Job posted </p>
	<%}%>
	</main>
      <%
          String success=request.getParameter("success");
             if("1".equals(success)){
       %>
      <script>
        Swal.fire({
        title: "Job Posted !! ",
        text: "Your Job has been successfully posted!",
        timer:2000,
        icon: "success"
        showConfirmButton:false
         });
      </script>
      <%
         }
       String error=request.getParameter("error");
         if("1".equals(error)){
          %>
          <script>
            Swal.fire({
              title: "Failed!",
              text: "Something went wrong! Please try again",
              icon: "error",
              confirmButtonText:"Okay"
             });
           </script>
      <%
          }
       %>
	<%@ include file="includes/footer.jsp"%>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4"
		crossorigin="anonymous"></script>
</body>
</html>