package Escape;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

/**
 * Servlet implementation class UpdateProfileServlet
 */
@WebServlet("/updateProfile")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
                 maxFileSize = 1024 * 1024 * 10,      // 10MB
                 maxRequestSize = 1024 * 1024 * 50)   // 50MB
public class UpdateProfileServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    private static final String UPLOAD_DIR = "img"; // Directory to save uploaded files
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateProfileServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null) {
            response.sendRedirect("sign-in.jsp");
            return;
        }

        String userEmail = (String) session.getAttribute("userEmail");
        String newEmail = request.getParameter("email");
        String newPassword = request.getParameter("password");
        String reenterPassword = request.getParameter("reenterPassword");

        if (newPassword == null || reenterPassword == null || !newPassword.equals(reenterPassword)) {
            request.setAttribute("errorMessage", "Passwords do not match.");
            request.getRequestDispatcher("Profile.jsp").forward(request, response);
            return;
        }

        // Handle profile image upload
        Part filePart = request.getPart("profileImage");
        String fileName = null;
        if (filePart != null && filePart.getSize() > 0) {
            fileName = System.currentTimeMillis() + "_" + new File(filePart.getSubmittedFileName()).getName(); // Ensure unique file name
            String uploadPath = getServletContext().getRealPath("") + File.separator + UPLOAD_DIR;
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();
            filePart.write(uploadPath + File.separator + fileName);
        }

        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = DatabaseConnection.initializeDatabase();
            String query = "UPDATE admin SET email = ?, password = ?" + (fileName != null ? ", profile_image = ?" : "") + " WHERE email = ?";
            pstmt = conn.prepareStatement(query);
            pstmt.setString(1, newEmail);
            pstmt.setString(2, newPassword);
            if (fileName != null) {
                pstmt.setString(3, fileName); // Save only the file name in the database
                pstmt.setString(4, userEmail);
            } else {
                pstmt.setString(3, userEmail);
            }
            pstmt.executeUpdate();
            session.setAttribute("userEmail", newEmail);
            request.setAttribute("successMessage", "Profile updated successfully.");
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (pstmt != null) try { pstmt.close(); } catch (SQLException ignore) {}
            if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
        }

        request.getRequestDispatcher("Profile.jsp").forward(request, response);
    }
}