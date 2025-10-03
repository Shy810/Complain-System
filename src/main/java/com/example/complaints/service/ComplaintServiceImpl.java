package com.example.complaints.service;

import com.example.complaints.model.Complaint;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

@Service
public class ComplaintServiceImpl implements ComplaintService {

    private final List<Complaint> complaints = new CopyOnWriteArrayList<>();

    @Override
    public void addComplaint(Complaint complaint) {
        if (complaint == null) {
            return;
        }
        if (complaint.getSubmittedAt() == null) {
            complaint.setSubmittedAt(LocalDateTime.now());
        }
        complaints.add(complaint);
    }

    @Override
    public List<Complaint> getAllComplaints() {
        return new ArrayList<>(complaints);
    }
}


