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

@WebServlet(name = "UpdaterRoomServlet", urlPatterns = {"/updateroom"})
@MultipartConfig
public class UpdaterRoomServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        try (Connection con = DB.getConnection();
             PreparedStatement ps = con.prepareStatement("UPDATE room SET roomdescription=?, roomprice=?, roompricechild=?, roomimage=? WHERE roomname=?")) {

            String roomDescription = request.getParameter("roomDescription");
            String roomPrice = request.getParameter("roomPrice");
            String roomPriceChild = request.getParameter("roomPriceChild");
            String roomName = request.getParameter("roomName");

            ps.setString(1, roomDescription);
            ps.setString(2, roomPrice);
            ps.setString(3, roomPriceChild);

            Part part = request.getPart("roomImage");
            if (part != null && part.getSize() > 0) {
                InputStream is = part.getInputStream();
                ps.setBlob(4, is);
            } else {
                ps.setNull(4, java.sql.Types.BLOB);
            }

            ps.setString(5, roomName);

            int result = ps.executeUpdate();
            if (result > 0) {
                response.sendRedirect("manageroom.jsp"); // Redirect to manageroom.jsp after successful update
            } else {
                response.sendRedirect("updateroom.jsp?message=No+Rows+Updated");
            }

        } catch (SQLException e) {
            throw new ServletException("Database error", e);
        } catch (NumberFormatException e) {
            response.sendRedirect("updateroom.jsp?message=Invalid+Price");
        }
    }
}
