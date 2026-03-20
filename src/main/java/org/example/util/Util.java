package org.example.util;

public class Util {
    public static int obtenerNumeroAleatorio(){
        int random = (int) (Math.random()*200);
        return random;


    }

    public static String obtenerNumeroCaso(){
        int random = (int) (Math.random()*100);
        String resp = "TRA20" + String.format("%03d" , random);
        return resp;

    }
}
