<%@page import="com.mbc.pro.dto.MemberDto"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
	MemberDto login = (MemberDto)session.getAttribute("login");
%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>ProjectSample: header.jsp</title>
	<style 	type="text/css">
		.header {
			background: #224941 url('./images/header.jpg') no-repeat center center/cover;
			margin: 0;
			color: white;
			height: 160px;
		}
		
		.headerLogin {
			text-align: right;
			he	ight: 60px;
			font-size: 24px;
		}
		
		.headerLogin a:hover {
			color: white;
			text-decoration: none;
		}
	</style>
</head>
<body>
	<div class="header">
		<!-- h1>ProjectSample: header.jsp</h1 -->
		<div style="height: 220px;" class="center">
			<%if (login == null) {%>
				<div class="headerLogin">
					<a href="./login.do">로그인</a>
				</div>
			<%} else {%>
				<div class="headerLogin">
					<a href="./logout.do">로그아웃</a>
				</div>
			<%}%>
		</div>
	</div>
</body>
</html>