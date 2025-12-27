<%@ page import="java.util.Date" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.io.*" %>
<%@ page import="com.itextpdf.text.*" %>
<%@ page import="com.itextpdf.text.pdf.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Invoice</title>
    <style>
        /* Your CSS styles here */
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f5f5f5;
        }

        .invoice {
            max-width: 800px;
            margin: 20px auto;
            padding: 20px;
            background-color: lightseagreen;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h1 {
            text-align: center;
            color: black;
        }

        .section {
            margin-top: 20px;
        }

        .section h2 {
            color: black;
            border-bottom: 2px solid #0077b6;
            padding-bottom: 5px;
            margin-bottom: 10px;
        }

        .info {
            font-size: 18px;
            margin-bottom: 10px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }

        th {
            background-color: #f2f2f2;
        }

        tr:hover {
            background-color: #f5f5f5;
        }

        .thank-you {
            text-align: center;
            margin-top: 30px;
            font-size: 20px;
            color: black;
        }

        .download-button {
    display: block;
    width: 200px;
    margin: 20px auto;
    padding: 10px;
    text-align: center;
    background-color: #0077b6;
    color: #fff;
    text-decoration: none;
    border-radius: 5px;
    cursor: pointer; /* Add a cursor pointer on hover */
}

.download-button:hover {
    background-color: #00568d;
}

    </style>
</head>
<body>
    <%-- Retrieve data from session2 --%>
    <%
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
    %>
    
    <div class="invoice">
        <h1>~~INVOICE~~</h1>

        <!-- Booking Information Section -->
        <div class="section">
            <h2><center>BOOKING INFORMATION</center></h2>
            <table>
                <tr>
                    <th>Field</th>
                    <th>Value</th>
                </tr>
                <tr>
                    <td>Name</td>
                    <td><%= name %></td>
                </tr>
                <tr>
                    <td>Email</td>
                    <td><%= email %></td>
                </tr>
                <tr>
                    <td>Check-in Date</td>
                    <td><%= checkin %></td>
                </tr>
                <tr>
                    <td>Check-out Date</td>
                    <td><%= checkout %></td>
                </tr>
                <tr>
                    <td>Adults</td>
                    <td><%= adult %></td>
                </tr>
                <tr>
                    <td>Children</td>
                    <td><%= child %></td>
                </tr>
                <tr>
                    <td>Room Type</td>
                    <td><%= roomType %></td>
                </tr>
                <!-- Include totalGuests and price in the invoice -->
                <tr>
                    <td>Total Guests</td>
                    <td><%= totalGuests %></td>
                </tr>
                <tr>
                    <td>Price</td>
                    <td>Rs. <%= price %></td>
                </tr>
            </table>
        </div>

        <!-- Thank You Section -->
        <div class="section">
            <div class="thank-you">Thank you for your booking!</div>
            <div class="thank-you">Invoice generated on <%= new Date() %></div>
        </div>

        <!-- Download Button Section -->
        <button onclick="downloadPDF()" class="download-button">Download PDF</button>

    </div>
</body>
<script src="https://cdnjs.cloudflare.com/ajax/libs/html2pdf.js/0.9.2/html2pdf.bundle.min.js"></script>
    <script>
     function downloadPDF() {
        const element = document.querySelector('.invoice'); // Select the container to be converted to PDF
        const opt = {
            margin:       0,
            filename:     'invoice.pdf',
            image:        { type: 'jpeg', quality: 0.98 },
            html2canvas:  { scale: 2 },
            jsPDF:        { unit: 'in', format: 'letter', orientation: 'portrait' }
        };

        // Generate PDF
        html2pdf().from(element).set(opt).save(); // Save the PDF with the specified options
    }
    </script>
</html>
