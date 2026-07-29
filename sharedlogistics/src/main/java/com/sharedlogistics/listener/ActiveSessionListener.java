package com.sharedlogistics.listener;

import java.util.concurrent.atomic.AtomicInteger;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;

public class ActiveSessionListener implements HttpSessionListener {

    private static final AtomicInteger activeSessions = new AtomicInteger(0);

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        int count = activeSessions.incrementAndGet();
        se.getSession().getServletContext().setAttribute("activeUserCount", count);
        System.out.println("[ActiveSessionListener] Session created. Active users: " + count);
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        int count = activeSessions.decrementAndGet();
        if (count < 0) {
            count = 0;
            activeSessions.set(0);
        }
        se.getSession().getServletContext().setAttribute("activeUserCount", count);
        System.out.println("[ActiveSessionListener] Session destroyed. Active users: " + count);
    }

    public static int getActiveSessions() {
        return activeSessions.get();
    }
}
