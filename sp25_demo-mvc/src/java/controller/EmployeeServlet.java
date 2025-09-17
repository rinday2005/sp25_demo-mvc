package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import model.Employee;
import service.EmployeeService;
import service.EmployeeServiceImpl;

@WebServlet(name = "EmployeeServlet", urlPatterns = {"/employees"})
public class EmployeeServlet extends HttpServlet {

    private EmployeeService employeeService = new EmployeeServiceImpl();
    private SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");

    // ================= GET =================
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String action = request.getParameter("action");
        if (action == null) action = "";

        switch (action) {
            case "editForm":
                showEditForm(request, response);
                break;
            case "deleteForm":
                showDeleteForm(request, response);
                break;
            case "createForm":
                showCreateForm(request, response);
                break;
            default:
                listEmployees(request, response);
                break;
        }
    }

    // ================= POST =================
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        String action = request.getParameter("action");
        if (action == null) action = "";

        switch (action) {
            case "create":
                createEmp(request, response);
                break;
            case "update":
                updateEmp(request, response);
                break;
            case "delete":
                deleteEmp(request, response);
                break;
            default:
                response.sendRedirect("employees");
                break;
        }
    }

    // ================= CRUD Methods =================

    // ---------- List ----------
    private void listEmployees(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Employee> emplist = employeeService.findAll();
        request.setAttribute("employees", emplist);
        request.getRequestDispatcher("/employee/listEmp.jsp").forward(request, response);
    }

    // ---------- Show create form ----------
    private void showCreateForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/employee/createEmp.jsp").forward(request, response);
    }

    // ---------- Create ----------
    private void createEmp(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String address = request.getParameter("address");
            String dobStr = request.getParameter("dob");

            // Chuyển string sang java.util.Date
            Date dob = sdf.parse(dobStr);

            // Check trùng ID
            if (employeeService.findById(id) != null) {
                request.setAttribute("error", "Employee ID already exists!");
                request.getRequestDispatcher("/employee/createEmp.jsp").forward(request, response);
                return;
            }

            Employee newEmp = new Employee(id, name, email, address, dob);
            employeeService.save(newEmp);

            response.sendRedirect("employees");
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid Employee ID!");
            request.getRequestDispatcher("/employee/createEmp.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Invalid date format!");
            request.getRequestDispatcher("/employee/createEmp.jsp").forward(request, response);
        }
    }

    // ---------- Show edit form ----------
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Employee emp = employeeService.findById(id);
        request.setAttribute("emp", emp);
        request.getRequestDispatcher("/employee/editEmp.jsp").forward(request, response);
    }

    // ---------- Update ----------
    private void updateEmp(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String name = request.getParameter("name");
            String email = request.getParameter("email");
            String address = request.getParameter("address");
            String dobStr = request.getParameter("dob");

            Date dob = sdf.parse(dobStr);

            Employee updatedEmp = new Employee(id, name, email, address, dob);
            employeeService.update(id, updatedEmp);

            response.sendRedirect("employees");
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid Employee ID!");
            request.getRequestDispatcher("/employee/editEmp.jsp").forward(request, response);
        } catch (Exception e) {
            request.setAttribute("error", "Invalid date format!");
            request.getRequestDispatcher("/employee/editEmp.jsp").forward(request, response);
        }
    }

    // ---------- Show delete form ----------
    private void showDeleteForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Employee emp = employeeService.findById(id);
        request.setAttribute("emp", emp);
        request.getRequestDispatcher("/employee/deleteEmp.jsp").forward(request, response);
    }

    // ---------- Delete ----------
    private void deleteEmp(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        employeeService.remove(id);
        response.sendRedirect("employees");
    }
}
