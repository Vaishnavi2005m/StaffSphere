package com.staffsphere.service;

import java.util.List;
import com.staffsphere.dao.FacultyDao;
import com.staffsphere.entity.Faculty;

public class FacultyServiceImpl implements FacultyService {

    private FacultyDao dao = new FacultyDao();

    @Override
    public List<Faculty> findAll() {
        return dao.findAll();
    }

    @Override
    public Faculty find(int staff_id) {
        return dao.find(staff_id);
    }

    @Override
    public void delete(int staff_id) {
        dao.delete(staff_id);
    }

    @Override
    public void add(Faculty faculty) {
        dao.add(faculty);
    }

    @Override
    public void update(int staffId, String field, Object value) {
        dao.update(staffId, field, value);
    }

    @Override
    public void updateFaculty(Faculty faculty) {
        dao.updateFaculty(faculty);
    }
}
