<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Document</title>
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
        	
        </style>
        <script>
	        function zipFinder(){
	        	window.open("zipCheck.jsp","","width=700 height=400")
	        }
        </script>
    </head>

    <body>
        <div class="container mt-3">
	        <form action="insertPro.jsp" method="POST">
	            <table class="table table-hover">
	            <thead>
	            	   <tr>
					<th colspan="2" style="background-color:rgb(240,240,240);height:40px;position:relative;">
						<div style="width:100%;height:100%;position:relative;">
							<div style="display:inline-block;position:absolute;left:0;top:0;">
								<span style="color:rgb(240,40,40)">●</span>
								<span style="color:rgb(240,150,0)">●</span>
								<span style="color:rgb(20,240,20)">●</span>
							</div>
							<div style="display:inline-block;position:absolute;left:100px;top:0;">
								[ 주소록 등록하기 ]
							</div>
							<div style="display:inline-block;position:absolute;right:0;top:0;">
								_&nbsp;&nbsp;□&nbsp;&nbsp;X&nbsp;
							</div>
						</div>
					</th>
				</tr>
	            </thead>
	              <tbody style="border:1px solid rgb(240,240,240)">
	              <tr>
	                    <td>이름</td>
	                    <td><input type="text" name="name"></td>
	                </tr>
	                <tr>
	                    <td>우편번호</td>
	                    <td><input type="text" name="zipcode" id="zipcode" size="10"  style="border:1px solid lightgray" readonly="readonly"><button type="button" onclick="zipFinder()">검색</button></td>
	                </tr>
	                <tr>
	                    <td>주소</td>
	                    <td><input type="text" name="addr" id="addr" size="80"  style="border:1px solid lightgray" readonly="readonly"></td>
	                </tr>
	                <tr>
	                    <td>전화번호</td>
	                    <td><input type="text" name="tel"></td>
	                </tr>
	                <tr>
	                	<td colspan="2" align="right">
	                	<button type="submit">등록</button> <button type="reset">취소</button>
        					<button type="button" onclick="location.href='list.jsp'">전체 리스트</button>
       					</td>
	                </tr>
	              </tbody>
	            </table>
	        </form>
        </div>
    </body>

</html>