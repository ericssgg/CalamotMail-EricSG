/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.calamotmail.model;

/**
 *
 * @author eric
 */
public class AnswerTO {
    private String status;
    private String reference;
    private String message;

    public AnswerTO(String status, String message, String reference) {
        this.status = status;
        this.message = message;
    }
    
    public String getStatus() { 
        return status; 
    }
    public void setStatus(String status) {
        this.status = status; 
    }
    public String getMessage() {
        return message; 
    }
    public void setMessage(String message) {
        this.message = message; 
    }
    public String getReference() {
        return reference; 
    }
    public void setReference(String reference) {
        this.reference = reference; 
    }
}
