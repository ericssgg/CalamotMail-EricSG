/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.calamotmail.utils;

import org.mindrot.jbcrypt.BCrypt;



/**
 *
 * @author eric
 */
public class PasswordUtils {
    
    public static String hashPassword(String password) {
        return BCrypt.hashpw(password, BCrypt.gensalt(12));
    }
    
    public static boolean verifyPassword(String passwordText, String hashedPassword) {
        try {
            return BCrypt.checkpw(passwordText, hashedPassword);
        } catch (Exception e) {
            return false;
        }
    }
}
