import h1.DB;
import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet(name = "AddFacilityServlet", urlPatterns = {"/addfacility"})
@MultipartConfig(maxFileSize = 16177216) // 1.5mb
public class AddFacilityServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        // Retrieve parameters from the request
        String facilityName = request.getParameter("facilityname");

        // Get the facility image from the request
        Part part = request.getPart("facilityimage");
        if (part != null) {
            try (Connection con = DB.getConnection();
                 PreparedStatement ps = con.prepareStatement("INSERT INTO facility (facilityname, facilityimage) VALUES (?, ?)")) {

                // Get the input stream of the image
                InputStream is = part.getInputStream();
                ps.setString(1, facilityName);
                ps.setBlob(2, is);

                // Execute the insert query
                int result = ps.executeUpdate();
                if (result > 0) {
                    // If insertion is successful, redirect to managefacility.jsp
                    response.sendRedirect("managefacility.jsp");
                } else {
                    // If insertion fails, redirect back to addfacility.jsp with an error message
                    response.sendRedirect("addfacility.jsp?message=Failed+to+add+facility");
                }
            } catch (SQLException e) {
                // Handle database errors
                throw new ServletException("Database error", e);
            }
        } else {
            // If facility image is not provided, redirect back to addfacility.jsp with an error message
            response.sendRedirect("addfacility.jsp?message=Facility+image+not+provided");
        }
    }
}
