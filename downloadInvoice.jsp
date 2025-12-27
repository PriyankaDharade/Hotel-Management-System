<%@ page import="java.io.*" %>
<%@ page import="com.itextpdf.text.*" %>
<%@ page import="com.itextpdf.text.pdf.*" %>
<%@ page contentType="application/pdf" pageEncoding="UTF-8"%>
<%
    // Retrieve data from session
    HttpSession session2 = request.getSession();
    String name = (String) session2.getAttribute("name");
    String email = (String) session2.getAttribute("email");
    java.sql.Date checkin = (java.sql.Date) session2.getAttribute("checkin");
    java.sql.Date checkout = (java.sql.Date) session2.getAttribute("checkout");
    int adult = (Integer) session2.getAttribute("adult");
    int child = (Integer) session2.getAttribute("child");
    String roomType = (String) session2.getAttribute("roomType");
    int totalGuests = (Integer) session2.getAttribute("totalGuests");
    int price = (Integer) session2.getAttribute("price");
    // Create a PDF document
    Document document = new Document();
    ByteArrayOutputStream baos = new ByteArrayOutputStream();
    try {
        PdfWriter.getInstance(document, baos);
        document.open();
        // Add content to the PDF
        document.add(new Paragraph("Invoice Details"));
        document.add(new Paragraph("Name: " + name));
        document.add(new Paragraph("Email: " + email));
        document.add(new Paragraph("Check-in Date: " + checkin));
        document.add(new Paragraph("Check-out Date: " + checkout));
        document.add(new Paragraph("Adults: " + adult));
        document.add(new Paragraph("Children: " + child));
        document.add(new Paragraph("Room Type: " + roomType));
        document.add(new Paragraph("Total Guests: " + totalGuests));
        document.add(new Paragraph("Price: $" + price));
    } finally {
        document.close();
    }
    // Set the content type and content length for the response
    response.setContentType("application/pdf");
    response.setContentLength(baos.size());
    // Write the PDF content to the response
    OutputStream os = response.getOutputStream();
    baos.writeTo(os);
    os.flush();
    os.close();
%>
