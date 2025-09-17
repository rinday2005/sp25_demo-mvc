package model;

import java.util.Date;
import java.text.SimpleDateFormat;

public class Employee {
    private int id;
    private String name;
    private String email;
    private String address;
    private Date dob; // ngày sinh

    public Employee(int id, String name, String email, String address, Date dob) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.address = address;
        this.dob = dob;
    }

    // Getter - Setter
    public int getId() { 
        return id; 
    }
    public void setId(int id) { 
        this.id = id; 
    }

    public String getName() { 
        return name; 
    }
    public void setName(String name) { 
        this.name = name; 
    }

    public String getEmail() { 
        return email; 
    }
    public void setEmail(String email) { 
        this.email = email; 
    }

    public String getAddress() { 
        return address; 
    }
    public void setAddress(String address) { 
        this.address = address; 
    }

    public Date getDob() { 
        return dob; 
    }
    public void setDob(Date dob) { 
        this.dob = dob; 
    }

    // tiện ích hiển thị dob dạng yyyy-MM-dd
    public String getDobString() {
        if (dob == null) return "";
        return new SimpleDateFormat("yyyy-MM-dd").format(dob);
    }

    @Override
    public String toString() {
        String dobStr = (dob != null) ? new SimpleDateFormat("yyyy-MM-dd").format(dob) : "N/A";
        return "Employee{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", email='" + email + '\'' +
                ", address='" + address + '\'' +
                ", dob=" + dobStr +
                '}';
    }
}
