package h1;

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

@WebServlet(name = "AddRoomServlet", urlPatterns = {"/addroom"})
@MultipartConfig(maxFileSize = 16177216) // 1.5mb
public class AddRoomServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        // Retrieve parameters from the request
        String roomName = request.getParameter("roomname");
        String roomDescription = request.getParameter("roomdescription");
        String roomPrice = request.getParameter("roomprice");
        String roomPriceChild = request.getParameter("roompricechild");

        // Get the room image from the request
        Part part = request.getPart("roomimage");
        if (part != null) {
            try (Connection con = DB.getConnection();
                 PreparedStatement ps = con.prepareStatement("INSERT INTO room (roomname, roomdescription, roomprice, roompricechild, roomimage) VALUES (?, ?, ?, ?, ?)")) {

                // Get the input stream of the image
                InputStream is = part.getInputStream();
                ps.setString(1, roomName);
                ps.setString(2, roomDescription);
                ps.setString(3, roomPrice);
                ps.setString(4, roomPriceChild);
                ps.setBlob(5, is);

                // Execute the insert query
                int result = ps.executeUpdate();
                if (result > 0) {
                    // If insertion is successful, redirect to manageroom.jsp
                    response.sendRedirect("manageroom.jsp");
                } else {
                    // If insertion fails, redirect back to addroom.jsp with an error message
                    response.sendRedirect("addroom.jsp?message=Failed+to+add+room");
                }
            } catch (SQLException e) {
                // Handle database errors
                throw new ServletException("Database error", e);
            }
        } else {
            // If room image is not provided, redirect back to addroom.jsp with an error message
            response.sendRedirect("addroom.jsp?message=Room+image+not+provided");
        }
    }
}
