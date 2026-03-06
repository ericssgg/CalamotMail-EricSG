/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.calamotmail.model;

import java.time.LocalDateTime;

/**
 *
 * @author eric
 */
public class Log {
    private int id;
    private String username;
    private String type;
    private LocalDateTime dateEvent;
    
    public Log(String nom_usuari, String type, LocalDateTime dateEvent){
        this.username = nom_usuari;
        this.type = type;
        this.dateEvent = dateEvent;
        
    }
    public LocalDateTime getDateEvent() { 
        return dateEvent; 
    }
    
    public void setDateEvent(LocalDateTime dateEvent) {
        this.dateEvent = dateEvent;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUser() {
        return username;
    }

    public void setUser(String user) {
        this.username = user;
    }

    

    public String getType() {
        return type;
    }

    public void setType(String type) {
        this.type = type;
    }
    
    
}
