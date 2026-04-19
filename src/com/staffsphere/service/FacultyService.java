package com.staffsphere.service;

import java.util.List;
import com.staffsphere.entity.Faculty;

public interface FacultyService {
    public List<Faculty> findAll();
    public Faculty find(int staff_id);
    public void delete(int staff_id);
    public void add(Faculty faculty);
    public void update(int staffId, String field, Object value);
    public void updateFaculty(Faculty faculty);
}
