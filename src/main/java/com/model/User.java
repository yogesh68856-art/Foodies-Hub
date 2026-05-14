package com.model;

public class User {
    private int id;
    private String name;
    private String email;
    private String password;
    private String mobile;
    private String role;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
}