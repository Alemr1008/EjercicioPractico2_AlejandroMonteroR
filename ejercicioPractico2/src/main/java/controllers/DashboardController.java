/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package controllers;

import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class DashboardController {

    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        String rol = auth.getAuthorities().iterator().next().getAuthority();
        
        model.addAttribute("usuario", auth.getName());
        model.addAttribute("rol", rol);
        
        // Redirigir según el rol
        switch (rol) {
            case "ADMIN":
                return "redirect:/admin/dashboard";
            case "PROFESOR":
                return "redirect:/profesor/dashboard";
            case "ESTUDIANTE":
                return "redirect:/estudiante/dashboard";
            default:
                return "redirect:/login";
        }
    }
    
    @GetMapping("/admin/dashboard")
    public String adminDashboard(Model model) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        model.addAttribute("titulo", "Panel de Administrador");
        model.addAttribute("usuario", auth.getName());
        model.addAttribute("rol", "ADMIN");
        return "admin/dashboard";
    }
    
    @GetMapping("/profesor/dashboard")
    public String profesorDashboard(Model model) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        model.addAttribute("titulo", "Panel de Profesor");
        model.addAttribute("usuario", auth.getName());
        model.addAttribute("rol", "PROFESOR");
        return "profesor/dashboard";
    }
    
    @GetMapping("/estudiante/dashboard")
    public String estudianteDashboard(Model model) {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        model.addAttribute("titulo", "Panel de Estudiante");
        model.addAttribute("usuario", auth.getName());
        model.addAttribute("rol", "ESTUDIANTE");
        return "estudiante/dashboard";
    }
}
