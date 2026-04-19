package com.staffsphere.dao;

import java.sql.*;
import java.util.*;
import com.staffsphere.entity.Faculty;
import com.staffsphere.util.DBConnection;

public class FacultyDao {

    public void add(Faculty faculty) {
        String sql = "INSERT INTO staff VALUES (?,?,?,?,?,?)";
        try (Connection con = DBConnection.getDBConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, faculty.getStaffId());
            ps.setString(2, faculty.getStaffname());
            ps.setString(3, faculty.getDepartment());
            ps.setString(4, faculty.getDesignation());
            ps.setDouble(5, faculty.getSalary());
            ps.setString(6, faculty.getContactno());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public Faculty find(int staff_id) {
        Faculty f = null;
        String sql = "SELECT * FROM staff WHERE staff_id=?";
        try (Connection con = DBConnection.getDBConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, staff_id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                f = new Faculty(
                    rs.getInt("staff_id"),
                    rs.getString("staff_name"),
                    rs.getString("department"),
                    rs.getString("designation"),
                    rs.getDouble("salary"),
                    rs.getString("contact_no")
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return f;
    }

    public List<Faculty> findAll() {
        List<Faculty> list = new ArrayList<>();
        String sql = "SELECT * FROM staff";
        try (Connection con = DBConnection.getDBConnection();
             Statement stmt = con.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                list.add(new Faculty(
                    rs.getInt("staff_id"),
                    rs.getString("staff_name"),
                    rs.getString("department"),
                    rs.getString("designation"),
                    rs.getDouble("salary"),
                    rs.getString("contact_no")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void update(int staffId, String field, Object value) {
        String sql = "UPDATE staff SET " + field + " = ? WHERE staff_id = ?";
        try (Connection con = DBConnection.getDBConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setObject(1, value);
            ps.setInt(2, staffId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updateFaculty(Faculty f) {
        String sql = "UPDATE staff SET staff_name=?, department=?, designation=?, salary=?, contact_no=? WHERE staff_id=?";
        try (Connection con = DBConnection.getDBConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, f.getStaffname());
            ps.setString(2, f.getDepartment());
            ps.setString(3, f.getDesignation());
            ps.setDouble(4, f.getSalary());
            ps.setString(5, f.getContactno());
            ps.setInt(6, f.getStaffId());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void delete(int staff_id) {
        String sql = "DELETE FROM staff WHERE staff_id=?";
        try (Connection con = DBConnection.getDBConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, staff_id);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
