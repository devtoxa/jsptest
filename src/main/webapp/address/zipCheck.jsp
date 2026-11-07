<%@page import="com.address.ZipCode"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.address.AddressDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>

<style>
	@import url('https://fonts.googleapis.com/css2?family=Do+Hyeon&family=Gowun+Dodum&display=swap');
      	body {
		font-family:'Gowun Dodum';        		
      	}
      	button{
      		border:1px solid black;
      	}
      	input[type="text"] {
      		border:1px solid black;
      		outline-style: none;
      	}
      	
	a:link, a:hover, a:visited { 
		text-decoration : none;
		color:#000;
	}
</style>
<%
	request.setCharacterEncoding("utf-8");
	String dong = request.getParameter("dong");
	AddressDAO dao = new AddressDAO();
	ArrayList<ZipCode> zarr = dao.zipcodeRead(dong);
%>
<script>
	function dongCheck(){
		if (document.querySelector("#dong").value==""){
			alert("동 이름을 입력하세요");
			document.querySelector("#dong").focus();
			return;
		}
		document.querySelector("#frm").submit();
	}
	function send(code, sido, gugun, dong, bunji){
		let address = sido+" "+gugun+" "+ dong+" "+bunji;
		opener.document.querySelector("#zipcode").value=code;
		opener.document.querySelector("#addr").value=address;
    	window.close();
	}
</script>
</head>
<body>
<div class="container mt-3">
<b>우편번호 찾기</b>
<form action="zipCheck.jsp" id="frm">
	<table class="table table-hover">
		<tr>
			<td>동이름 입력 :
				<input type="text" name="dong" id="dong">
				<input type="button" value="검색"  onclick="dongCheck()">
				(<%=zarr.size()%>)
			</td>
		</tr>
		<%
			if ( zarr.isEmpty()){
		%>
		<tr>
			<td></td>
		<%
			}else{
		%>
			<td> * 검색 후, 아래 우편번호를 클릭하면 자동으로 입력됩니다.</td>
		<%
			}
		%>
		</tr>
		<%
			for ( ZipCode z : zarr){
				String zip = z.getZipcode();
				String sido = z.getSido();
				String gugun = z.getGugun();
				String bunji = z.getBunji();
				String d= z.getDong();
			
		%>
			<tr>
				<td><a href="javascript:send('<%=zip%>','<%=sido%>','<%=gugun %>','<%=d %>','<%= bunji %>')"><%=zip %> <%=sido %> <%=gugun %> <%=d %> <%= bunji %></a></td>
			</tr>
		<%
			}
		%>
	</table>
</form>
</div>

</body>
</html>