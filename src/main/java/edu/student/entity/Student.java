package edu.student.entity;

public class Student {
    private Integer id;
    private String name;
    private String gender;
    private Integer age;
    private String major;
    private String phone;

    public Student() {}

    public Student(String name, String gender, Integer age, String major, String phone) {
        this.name = name;
        this.gender = gender;
        this.age = age;
        this.major = major;
        this.phone = phone;
    }

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }
    public Integer getAge() { return age; }
    public void setAge(Integer age) { this.age = age; }
    public String getMajor() { return major; }
    public void setMajor(String major) { this.major = major; }
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
}
