package com.example.complaints.controller;

import com.example.complaints.model.Complaint;
import com.example.complaints.service.ComplaintService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;

@Controller
public class ComplaintController {

    @Autowired
    private ComplaintService complaintService;

    @GetMapping("/")
    public String root(Model model) {
        model.addAttribute("complaint", new Complaint());
        return "complaintForm";
    }

    @GetMapping("/complaint")
    public String showForm(Model model) {
        model.addAttribute("complaint", new Complaint());
        return "complaintForm";
    }

    @PostMapping("/submitComplaint")
    public String submitComplaint(@ModelAttribute Complaint complaint, Model model) {
        complaintService.addComplaint(complaint);
        model.addAttribute("complaints", complaintService.getAllComplaints());
        return "complaintList";
    }

    @GetMapping("/complaints")
    public String viewComplaints(Model model) {
        model.addAttribute("complaints", complaintService.getAllComplaints());
        return "complaintList";
    }
}
