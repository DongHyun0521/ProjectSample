<%@page import="com.mbc.pro.dto.MemberDto"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	MemberDto login = (MemberDto)session.getAttribute("login");
	if (login == null) {
		%><script type="text/javascript">
		alert("[ 글을 작성하려면 로그인이 필요합니다 ]");
		location.href = "login.do?moveTo=bbsWrite.do";
		</script><%
		return;
	}
%>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
	<title>ProjectSample: bbsWrite.jsp</title>
	<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
	<style type="text/css">
		table {
			width: 430px;
		}
		table, th, td {
			border: 2px solid black;
			border-collapse: collapse;
		}
	</style>
</head>
<body>
	<!-- h1>ProjectSample: bbsWrite.jsp</h1 -->
	<form action="bbsWriteAf.do" method="post">
    	<input type="hidden" name="param" value="bbsWriteAf">
		<table>
		<tr>
			<th>아이디</th>
			<td>
				<input id="id" name="id" type="text" value="<%=login.getId()%>" readonly="readonly"/>
			</td>
		</tr> <tr>
			<th>제목</th>
			<td>
				<input id="title" name="title" type="text" placeholder="제목..."/>
			</td>
		</tr>
		<tr>
			<th>내용</th>
			<td>
				<textarea id="content" name="content" rows="20" cols="50" placeholder="내용..."></textarea>
			</td>
		</tr>
		</table>
		<button type="submit" value="글 작성">작성 완료</button>
	</form>
</body>
</html>