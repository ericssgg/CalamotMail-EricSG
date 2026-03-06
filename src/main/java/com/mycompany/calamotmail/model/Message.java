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
public class Message {
    private int id;
    private User emisor;
    private User receptor;
    private String assumpte;
    private String cos;
    private LocalDateTime dataHora;
    private boolean llegit;
    
    public Message(User emisor, User receptor, String assumpte, String cos) {
        this.emisor = emisor;
        this.receptor = receptor;
        this.assumpte = assumpte;
        this.cos = cos;
    }
    public Message(User receptor, String assumpte, String cos, LocalDateTime dataHora) {
        this.emisor = emisor;
        this.receptor = receptor;
        this.assumpte = assumpte;
        this.cos = cos;
        this.dataHora = dataHora;
    }
    public Message(int id, User emisor, User receptor, String assumpte, String cos, LocalDateTime dataHora, boolean llegit) {
        this.id = id;
        this.emisor = emisor;
        this.receptor = receptor;
        this.assumpte = assumpte;
        this.cos = cos;
        this.dataHora = dataHora;
        this.llegit = llegit;
    }
    public Message(int id, User emisor, String assumpte, String cos, LocalDateTime dataHora, boolean llegit) {
        this.id = id;
        this.emisor = emisor;
        this.receptor = receptor;
        this.assumpte = assumpte;
        this.cos = cos;
        this.dataHora = dataHora;
        this.llegit = llegit;
    }
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public User getEmisor() {
        return emisor;
    }

    public void setEmisor(User emisor) {
        this.emisor = emisor;
    }

    public User getReceptor() {
        return receptor;
    }

    public void setReceptor(User receptor) {
        this.receptor = receptor;
    }

    public String getAssumpte() {
        return assumpte;
    }

    public void setAssumpte(String assumpte) {
        this.assumpte = assumpte;
    }

    public String getCos() {
        return cos;
    }

    public void setCos(String cos) {
        this.cos = cos;
    }

    public LocalDateTime getDataHora() {
        return dataHora;
    }

    public void setDataHora(LocalDateTime dataHora) {
        this.dataHora = dataHora;
    }

    public boolean isLlegit() {
        return llegit;
    }

    public void setLlegit(boolean llegit) {
        this.llegit = llegit;
    }
    
}
