package com.example.complaints.service;

import com.example.complaints.model.Complaint;

import java.util.List;

public interface ComplaintService {
    void addComplaint(Complaint complaint);
    List<Complaint> getAllComplaints();
}
