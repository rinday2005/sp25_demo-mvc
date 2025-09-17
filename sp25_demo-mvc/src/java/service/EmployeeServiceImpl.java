package service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Date;
import java.text.SimpleDateFormat;
import model.Employee;

public class EmployeeServiceImpl implements EmployeeService {
    private static Map<Integer, Employee> employees = new HashMap<>();

    static {
        try {
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            employees.put(1, new Employee(1, "John Doe", "john@example.com", "New York", sdf.parse("1990-05-20")));
            employees.put(2, new Employee(2, "Jane Doe", "jane@example.com", "California", sdf.parse("1992-08-15")));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Employee> findAll() {
        return new ArrayList<>(employees.values());
    }

    @Override
    public void save(Employee emp) {
        employees.put(emp.getId(), emp);
    }

    @Override
    public Employee findById(int id) {
        return employees.get(id);
    }

    @Override
    public void update(int id, Employee emp) {
        employees.put(id, emp);
    }

    @Override
    public void remove(int id) {
        employees.remove(id);
    }
}
