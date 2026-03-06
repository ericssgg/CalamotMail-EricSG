/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.calamotmail.model;

/**
 *
 * @author eric
 */
public class RankingTO {

    private String nomReal;
    private String nomUsuari;
    private int totalMissatges;

    public RankingTO(String nomReal, String nomUsuari, int totalMissatges) {
        this.nomReal = nomReal;
        this.nomUsuari = nomUsuari;
        this.totalMissatges = totalMissatges;
    }

    public String getNomReal() {
        return nomReal;
    }

    public String getNomUsuari() {
        return nomUsuari;
    }

    public int getTotalMissatges() {
        return totalMissatges;
    }
}
