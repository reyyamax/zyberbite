package com.zyberbite.util;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;

import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

/** Helper for JSON responses consumed by the Fetch API frontend. */
public class JsonUtil {

    private static final Gson GSON = new GsonBuilder().setPrettyPrinting().create();

    public static void write(HttpServletResponse resp, Object data) throws IOException {
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        PrintWriter out = resp.getWriter();
        out.print(GSON.toJson(data));
        out.flush();
    }

    public static void error(HttpServletResponse resp, int status, String message) throws IOException {
        resp.setStatus(status);
        write(resp, new ErrorMsg(message));
    }

    public static Gson gson() { return GSON; }

    private static class ErrorMsg {
        boolean success = false;
        String error;
        ErrorMsg(String e) { this.error = e; }
    }
}
