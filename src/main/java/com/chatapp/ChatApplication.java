
package com.chatapp;

import com.chatapp.gui.LoginFrame;
import com.chatapp.rmi.RMIServer;

import javax.swing.*;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Main application class
 */
public class ChatApplication {
    
    public static void main(String[] args) {
        // Set system look and feel
        try {
            UIManager.setLookAndFeel(UIManager.getSystemLookAndFeelClassName());
        } catch (Exception e) {
            e.printStackTrace();
        }
        

        // Start client UI
        SwingUtilities.invokeLater(() -> {
            new LoginFrame();
        });
    }
}
