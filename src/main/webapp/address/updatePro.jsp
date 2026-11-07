<%@page import="com.address.Address"%>
<%@page import="com.address.AddressDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	request.setCharacterEncoding("utf-8");
	AddressDAO dao = new AddressDAO();

	Address ad =new Address();
	ad.setAddr(request.getParameter("addr"));
	ad.setZipcode(request.getParameter("zipcode"));
	ad.setName(request.getParameter("name"));
	ad.setTel(request.getParameter("tel"));
	ad.setNum(Integer.parseInt(request.getParameter("num")));
	dao.addrUpdate(ad);
	response.sendRedirect("list.jsp");
%>