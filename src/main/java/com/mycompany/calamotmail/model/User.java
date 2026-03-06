/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.calamotmail.model;

/**
 *
 * @author eric
 */
public class User {

    private String username;
    private String name;
    private String pass;
    private boolean admin;

    public User(String username, String nom, String pass, boolean admin) {
        this.username = username;
        this.name = nom;
        this.pass = pass;
        this.admin = admin;
    }
    public User(){
        
    }
    public User(String username) {
        this.username = username;
    }
    public User(String username, String name) {
        this.username = username;
        this.name = name;
    }

    public String getNom_usuari() {
        return username;
    }

    public void setNom_usuari(String username) {
        this.username = username;
    }

    public String getNom() {
        return name;
    }

    public void setNom(String name) {
        this.name = name;
    }

    public String getPass() {
        return pass;
    }

    public void setPass(String pass) {
        this.pass = pass;
    }

    public boolean isAdmin() {
        return admin;
    }

    public void setAdmin(boolean admin) {
        this.admin = admin;
    }
}
