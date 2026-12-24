package com.zyberbite.util;

import org.mindrot.jbcrypt.BCrypt;

/** BCrypt hashing - SRS security requirement (cost factor 12). */
public class PasswordUtil {

    private static final int COST = 12;

    public static String hash(String plain) {
        return BCrypt.hashpw(plain, BCrypt.gensalt(COST));
    }

    public static boolean verify(String plain, String hash) {
        if (hash == null || !hash.startsWith("$2")) return false;
        return BCrypt.checkpw(plain, hash);
    }
}
