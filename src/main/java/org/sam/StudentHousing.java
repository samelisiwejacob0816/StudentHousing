package org.sam;

import java.sql.*;
import java.util.Scanner;


public class StudentHousing {
    //database connection
    static final String URL = "jdbc:mysql://localhost:3306/shms_db";
    static final String USER = "root";
    static final String PASS = "oem";

    public static void start() {
        try {
            //MySQL JDBC driver

        Class.forName("com.mysql.cj.jdbc.Driver");

        }catch (Exception e)

        {
            //catch setup errors or driver registration
            System.err.println("An unexpected error occurred during driver setup " + e.getMessage());
            e.printStackTrace();
            return; // exit if driver fails
        }

        //open scanner in and connection with try-with-resources
        try (Connection conn = DriverManager.getConnection(URL, USER, PASS);
             Scanner scanner = new Scanner(System.in)
        ) {
            while (true) {

                //menu options
                System.out.println("\nStudent Housing Management System");
                System.out.println("1. View all students");
                System.out.println("2. View available rooms");
                System.out.println("3. Add new contract");
                System.out.println("4. Exit");
                System.out.println("Choose Option");
                int choice = scanner.nextInt();

                //switch to handle selection from user

                switch (choice) {
                    case 1:
                        viewStudents(conn);
                        break;
                    case 2:
                        viewAvailableRooms(conn);
                        break;
                    case 3:
                        addContract(conn, scanner);
                        break;
                    case 4:
                        System.out.println("Goodbye!");
                        return;

                    default:
                        System.out.println("Invalid choice");
                }
            }
        } catch (Exception e) {
            //exception for DB runtime or connection
            System.err.println("An unexpected error occurred: " + e.getMessage());
            e.printStackTrace();
        }

}
    /**
     *  Displays all students from database
     * @param conn Active database connection
     */

    static void viewStudents(Connection conn)throws SQLException{
        String query = "Select * FROM student";
        try(
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(query)
                ) {
            //loop that displays each student

            while (rs.next()) {
                System.out.println(rs.getInt("student_id") + "-" +
                        rs.getString("name") + "," +
                        rs.getString("email")
                );
            }
        }
        }

    /**
     * Shows rooms available
     * @param conn Active database connection
     */

    static void viewAvailableRooms(Connection conn)throws  SQLException {
        String query = "SELECT room_number, rent FROM Room WHERE availability = 1";
        try (
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(query)
        ) {
            //loop for displaying all rooms
            while (rs.next()) {
                System.out.println("Room " + rs.getString("room_number") +
                        " - Rent: " + rs.getDouble("rent"));
            }
        }
    }

    /**
     * adds a new contract to the contract
     * @param conn Active database connection
     * @param scanner Scanner for user input

     */

    static void addContract (Connection conn, Scanner scanner) throws SQLException{
        //collection of contract details from user input
        System.out.print("Student ID");
        int studentId = scanner.nextInt();

        System.out.print("Room ID: ");
        int roomId = scanner.nextInt();

        scanner.nextLine();

        System.out.print("Start date (YYYY-MM-DD): ");
        String startDate = scanner.nextLine();

        System.out.print("End Date (YYYY-MM-DD): ");
        String endDate = scanner.nextLine();

        System.out.println("Monthly rent");
        double rent = scanner.nextDouble();

        //prepare SQL INSERT statement using placeholders

        String insert ="INSERT INTO Contract(student_id,room_id,start_date,end_date,monthly_rent)" +
                "VALUES (?,?,?,?,?)";
        try(PreparedStatement pstmt = conn.prepareStatement(insert)){
            pstmt.setInt(1,studentId);
            pstmt.setInt(2,roomId);
            pstmt.setDate(3,Date.valueOf(startDate));
            pstmt.setDate(4,Date.valueOf(endDate));
            pstmt.setDouble(5,rent);
            pstmt.executeUpdate();
            System.out.println("Contract added successfully");

        }


}

}
