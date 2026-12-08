# Spring MVC 회원·게시판 웹 (JSP + MyBatis)

회원가입·로그인과 게시판(글, 답글, 댓글, 검색, 페이징)을 갖춘 Spring MVC 웹 애플리케이션입니다.
같은 게시판을 JSP Model 1 → Model 2 → Spring으로 옮겨 온 실습의 마지막 단계로, [SpringSample4](https://github.com/DongHyun0521/SpringSample4)에 공통 레이아웃과 회원 흐름을 더해 하나의 사이트로 정리했습니다.

MBC 아카데미 컴퓨터 교육센터 [에스트래픽] 스마트 모빌리티 DX Academy 과정 실습입니다 (2026.01).

## 주요 기능
- **회원**: 회원가입(Ajax 아이디 중복 확인), 로그인·로그아웃(세션), 로그인 후 원래 페이지로 이동
- **게시판**
  - 글 목록: 제목 / 내용 / 작성자 검색, 10개 단위 페이징 (jQuery twbsPagination)
  - 글 쓰기, 상세 보기, 수정, 삭제 (삭제는 `del` 플래그로 처리)
  - **답글**: `ref`(글 묶음), `step`(묶음 안 순서), `depth`(들여쓰기) 구조. 답글을 달 때 같은 묶음의 뒤 글 순서를 한 칸씩 밀고 끼워 넣습니다.
  - **댓글**: 글 상세 화면에서 작성·조회
- **레이아웃**: `main.jsp` 하나에 header / menu / content / footer를 넣고, 컨트롤러가 content 화면만 바꿔 끼우는 방식

## 기술 스택
- Java, Spring MVC 5.3, JSP / JSTL
- MyBatis (SQL은 `src/main/java/sqls/*.xml` 매퍼에 작성), PostgreSQL
- jQuery, Maven, Eclipse + Tomcat

## 구조
```
src/main/java/com/mbc/pro/
├── controller/  HomeController, MemberController, BbsController
├── service/     MemberService, BbsService, BbsCommentService (+ Impl)
├── dao/         MemberDao, BbsDao, BbsCommentDao (+ Impl, SqlSession 사용)
├── dto/         MemberDto, BbsDto, BbsParam(검색·페이지), BbsComment
└── util/
src/main/java/sqls/          Member.xml, Bbs.xml, bbsComment.xml (MyBatis 매퍼)
src/main/webapp/WEB-INF/
├── spring/      applicationContext.xml(DB·MyBatis), servlet-context.xml(MVC)
└── views/       main.jsp 레이아웃, member/, bbs/
```

## 실행 방법
1. PostgreSQL에 `mydb` 데이터베이스와 테이블(member, bbs, bbsComment)을 만듭니다. 댓글 테이블 생성 SQL은 `src/main/java/sqls/bbsComment`에 있습니다.
2. `src/main/java/properties/jdbc.properties`의 접속 정보를 자기 환경에 맞게 바꿉니다. (저장된 값은 로컬 실습용 기본값입니다.)
3. Eclipse에서 Maven 프로젝트로 가져와 Tomcat에서 실행하고 `home.do`로 접속합니다.
