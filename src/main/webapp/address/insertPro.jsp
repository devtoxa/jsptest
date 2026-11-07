<%@page import="com.address.AddressDAO"%>
<%@page import="com.address.Address"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%
	request.setCharacterEncoding("utf-8");
	String name = request.getParameter("name");
	String tel = request.getParameter("tel");
	String addr = request.getParameter("addr");
	String zipcode = request.getParameter("zipcode");
	AddressDAO dao = new AddressDAO();
	Address address = new Address();
	address.setAddr(addr);
	address.setName(name);
	address.setTel(tel);
	address.setZipcode(zipcode);
	dao.addrInsert(address);
	response.sendRedirect("list.jsp");
%>