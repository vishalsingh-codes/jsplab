package com.lab;

import java.io.Serializable;

/**
 * Topic 7: JSP with Beans
 * JavaBean rules:
 *   1. Must be in a package
 *   2. Public no-arg constructor
 *   3. Private fields with public getters/setters
 *   4. Implements Serializable (best practice)
 */
public class Student implements Serializable {
    private static final long serialVersionUID = 1L;

    private int    id;
    private String name;
    private String course;
    private double marks;

    // Required public no-arg constructor
    public Student() {}

    // --- Getters ---
    public int    getId()     { return id; }
    public String getName()   { return name; }
    public String getCourse() { return course; }
    public double getMarks()  { return marks; }

    // --- Setters ---
    public void setId(int id)        { this.id = id; }
    public void setName(String name) { this.name = name; }
    public void setCourse(String c)  { this.course = c; }
    public void setMarks(double m)   { this.marks = m; }

    // Business logic - computed property (read-only)
    public String getGrade() {
        if (marks >= 75) return "A";
        if (marks >= 60) return "B";
        if (marks >= 40) return "C";
        return "F";
    }
}
