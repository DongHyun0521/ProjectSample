// ProjectSample - com.mbc.pro.controller - MemberController.java
package com.mbc.pro.controller;

import java.util.Date;

import javax.servlet.http.HttpServletRequest;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.mbc.pro.dto.MemberDto;
import com.mbc.pro.service.MemberService;

@Controller
public class MemberController {
	@Autowired
	MemberService service;
	
	@GetMapping("login.do")
	public String login(Model model, String moveTo) {
		System.out.println("MemberController: login() | " + new Date());
		
		model.addAttribute("moveTo", moveTo);
		model.addAttribute("content", "member/login");
		return "main";
	}
	
	@GetMapping("regi.do")
	public String regi(Model model) {
		System.out.println("MemberController: regi() | " + new Date());
		
		model.addAttribute("content", "member/regi");
		return "main";
	}
	
	@PostMapping("loginAf.do")
	public String loginAf(MemberDto dto, Model model, HttpServletRequest request, String moveTo) {
		System.out.println("MemberController: loginAf() | " + new Date());
		
		MemberDto mem = service.login(dto);
		String loginMsg = "LOGIN_NO";
		if(mem != null) {
			request.getSession().setAttribute("login", mem);
			loginMsg = "LOGIN_YES";
		}
		
		model.addAttribute("loginMsg", loginMsg);
		model.addAttribute("moveTo", moveTo);
		return "message";
	}
	
	@GetMapping("logout.do")
	public String logout(Model model, HttpServletRequest request) {
		System.out.println("MemberController: logout() | " + new Date());
		
		request.getSession().removeAttribute("login");
		return "redirect:/home.do";
	}
}
