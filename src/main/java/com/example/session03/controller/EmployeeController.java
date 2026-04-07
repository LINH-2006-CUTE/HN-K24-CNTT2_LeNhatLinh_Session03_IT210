package com.example.session03.controller;
import com.example.session03.model.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.ArrayList;
import java.util.List;

@Controller
public class EmployeeController {

    @GetMapping("/employees")
    public String listEmployees(Model model) {
        List<Employee> employees = new ArrayList<>();
        employees.add(new Employee(1, "Nguyễn Văn A", "Hợp tác", 10000));
        employees.add(new Employee(2, "Trần Thị B", "Thích ứng", 20000));
        employees.add(new Employee(3, "Lê Văn C", "Kinh doanh", 500));

        model.addAttribute("employeeList", employees);

        return "employee-list";

    }
}


