package com.staffsphere.entity;

public class Faculty {

    private int staff_id;
    private String staffname;
    private String department;
    private String designation;
    private double salary;
    private String contactno;

    public Faculty() {
        super();
    }

    public Faculty(int staff_id, String staffname, String department,
                   String designation, double salary, String contactno) {
        super();
        this.staff_id = staff_id;
        this.staffname = staffname;
        this.department = department;
        this.designation = designation;
        this.salary = salary;
        this.contactno = contactno;
    }

    public int getStaffId() { return staff_id; }
    public void setStaffId(int staff_id) { this.staff_id = staff_id; }

    public String getStaffname() { return staffname; }
    public void setStaffname(String staffname) { this.staffname = staffname; }

    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }

    public String getDesignation() { return designation; }
    public void setDesignation(String designation) { this.designation = designation; }

    public double getSalary() { return salary; }
    public void setSalary(double salary) { this.salary = salary; }

    public String getContactno() { return contactno; }
    public void setContactno(String contactno) { this.contactno = contactno; }

    @Override
    public String toString() {
        return staff_id + " " + staffname + " " + department
                + " " + designation + " " + salary + " " + contactno;
    }
}
