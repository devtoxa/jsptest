<%@page import="com.address.Address"%>
<%@page import="com.address.AddressDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	request.setCharacterEncoding("utf-8");
	AddressDAO dao = new AddressDAO();
	int num = Integer.parseInt(request.getParameter("num"));
	int result = dao.addrDelete(num);
	response.sendRedirect("list.jsp");
%>