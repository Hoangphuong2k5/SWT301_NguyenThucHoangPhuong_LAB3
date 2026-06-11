package traltb.example;

import java.util.logging.Logger;

public class InsecureLoginCorrected {

    private static final Logger logger = Logger.getLogger(InsecureLoginCorrected.class.getName());

    public static void login(String username, String password) {
        // Safe comparison avoids NullPointerException if username is null
        // Hardcoded password is replaced by environment variable ADMIN_PASSWORD
        if ("admin".equals(username) && password != null && password.equals(System.getenv("ADMIN_PASSWORD"))) {
            logger.info("Login successful");
        } else {
            logger.warning("Login failed");
        }
    }

    public void printUserInfo(String user) {
        if (user != null && !user.isEmpty()) {
            logger.info(() -> "User: " + user);
        }
    }
}
