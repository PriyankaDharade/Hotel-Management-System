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

@WebServlet(name = "UpdaterFacilityServlet", urlPatterns = {"/updatefacility"})
@MultipartConfig
public class UpdaterFacilityServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {
    response.setContentType("text/html;charset=UTF-8");

    try (Connection con = DB.getConnection();
         PreparedStatement ps = con.prepareStatement("UPDATE facility SET facilityimage=? WHERE facilityname=?")) {

        String facilityName = request.getParameter("facilityName");

        Part part = request.getPart("facilityImage");
        InputStream is = null;
        if (part != null && part.getSize() > 0) { // Check if facilityImage is provided and has content
            is = part.getInputStream();
        }

        // Set parameters
        if (is != null) {
            ps.setBlob(1, is);
        } else {
            // If facility image is not provided, set the parameter to null
            ps.setNull(1, java.sql.Types.BLOB);
        }
        ps.setString(2, facilityName);

        int result = ps.executeUpdate();
        if (result > 0) {
            response.sendRedirect("managefacility.jsp");
        } else {
            response.sendRedirect("updatefacility.jsp?facilityName=" + facilityName + "&message=No+Rows+Updated");
        }

    } catch (SQLException e) {
        throw new ServletException("Database error", e);
    } catch (NumberFormatException e) {
        response.sendRedirect("updatefacility.jsp?message=Invalid+Facility+Name");
    }
}
}