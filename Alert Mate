package com.example.test;
import javafx.application.Application;
import javafx.geometry.Insets;
import javafx.geometry.Pos;
import javafx.scene.Scene;
import javafx.scene.control.*;
import javafx.scene.layout.*;
import javafx.stage.Stage;
import java.sql.*;
public class HelloApplication extends Application {
private Connection connection;
@Override
public void start(Stage primaryStage) {
// Initialize the database connection
initializeDatabase();
// Create the login page scene
createLoginScene(primaryStage);
}
// Initialize the database connection
private void initializeDatabase() {
try {
// Load the PostgreSQL JDBC driver
Class.forName("org.postgresql.Driver");
// Establish connection to the PostgreSQL database
connection = DriverManager.getConnection(
"jdbc:postgresql://localhost:5432/postgres", // Replace with your DB details
"postgres", // DB username
"data@123" // DB password
);
} catch (SQLException | ClassNotFoundException e) {
e.printStackTrace();
showAlert(Alert.AlertType.ERROR, "Database Error", "Error initializing the database.");
}
}
// Create Login Page
private void createLoginScene(Stage primaryStage) {
// Create the login page components
TextField usernameField = new TextField();
PasswordField passwordField = new PasswordField();
Button loginButton = new Button("Login");
Button signUpButton = new Button("Sign Up");
// Create the "ALERT MATE" title label
Label titleLabel = new Label("ALERT MATE");
titleLabel.setStyle("-fx-font-size: 30px; -fx-font-weight: bold; -fx-text-fill: #2F4F4F;");
// Action for the login button
loginButton.setOnAction(e -> handleLogin(usernameField.getText(), passwordField.getText(), primaryStage));
// Action for the sign-up button
signUpButton.setOnAction(e -> createSignUpScene(primaryStage));
// Layout for the login page
GridPane loginGrid = new GridPane();
loginGrid.setVgap(10);
loginGrid.setHgap(10);
loginGrid.setPadding(new Insets(20));
// Add the title label at the top of the GridPane
loginGrid.addRow(0, titleLabel);
loginGrid.addRow(1, new Label("Username:"), usernameField);
loginGrid.addRow(2, new Label("Password:"), passwordField);
loginGrid.addRow(3, loginButton);
loginGrid.addRow(4, signUpButton);
loginGrid.setAlignment(Pos.CENTER);
// Set scene for login page
Scene loginScene = new Scene(loginGrid, 300, 250);
primaryStage.setTitle("Login Page - ALERT MATE"); // Set window title
primaryStage.setScene(loginScene);
primaryStage.show();
}
// Create Sign-Up Page
private void createSignUpScene(Stage primaryStage) {
// Create the sign-up page components
TextField signUpUsernameField = new TextField();
PasswordField signUpPasswordField = new PasswordField();
PasswordField confirmPasswordField = new PasswordField();
Button signUpButton = new Button("Sign Up");
// Create the "ALERT MATE" title label
Label titleLabel = new Label("ALERT MATE");
titleLabel.setStyle("-fx-font-size: 30px; -fx-font-weight: bold; -fx-text-fill: #2F4F4F;");
// Action for the sign-up button
signUpButton.setOnAction(e -> handleSignUp(
signUpUsernameField.getText(),
signUpPasswordField.getText(),
confirmPasswordField.getText(),
primaryStage)
);
// Layout for the sign-up page
GridPane signUpGrid = new GridPane();
signUpGrid.setVgap(10);
signUpGrid.setHgap(10);
signUpGrid.setPadding(new Insets(20));
// Add the title label at the top of the GridPane
signUpGrid.addRow(0, titleLabel);
signUpGrid.addRow(1, new Label("Username:"), signUpUsernameField);
signUpGrid.addRow(2, new Label("Password:"), signUpPasswordField);
signUpGrid.addRow(3, new Label("Confirm Password:"), confirmPasswordField);
signUpGrid.addRow(4, signUpButton);
signUpGrid.setAlignment(Pos.CENTER);
// Set scene for sign-up page
Scene signUpScene = new Scene(signUpGrid, 300, 250);
primaryStage.setTitle("Sign-Up Page - ALERT MATE"); // Set window title
primaryStage.setScene(signUpScene);
}
// Handle Sign-Up Logic
private void handleSignUp(String username, String password, String confirmPassword, Stage primaryStage) {
// Validate if passwords match
if (!password.equals(confirmPassword)) {
showAlert(Alert.AlertType.ERROR, "Password Mismatch", "Passwords do not match.");
return;
}
try {
// SQL query to insert new user into the database
String query = "INSERT INTO userdetail (username, password) VALUES (?, ?)";
PreparedStatement stmt = connection.prepareStatement(query);
stmt.setString(1, username);
stmt.setString(2, password);
int rowsInserted = stmt.executeUpdate();
if (rowsInserted > 0) {
showAlert(Alert.AlertType.INFORMATION, "Sign Up Successful", "You can now log in with your
credentials.");
createLoginScene(primaryStage); // Redirect to the login page
} else {
showAlert(Alert.AlertType.ERROR, "Sign Up Failed", "Failed to create account.");
}
} catch (SQLException e) {
e.printStackTrace();
showAlert(Alert.AlertType.ERROR, "Database Error", "Error during sign up.");
}
}
// Handle Login Logic
private void handleLogin(String username, String password, Stage primaryStage) {
try {
// SQL query to verify user credentials
String query = "SELECT * FROM userdetail WHERE username = ? AND password = ?";
PreparedStatement stmt = connection.prepareStatement(query);
stmt.setString(1, username);
stmt.setString(2, password);
ResultSet resultSet = stmt.executeQuery();
if (resultSet.next()) {
// Successful login
showAlert(Alert.AlertType.INFORMATION, "Login Successful", "Welcome, " + username + "!");
openDashboard(username, primaryStage); // Open dashboard after login
} else {
// Invalid credentials
showAlert(Alert.AlertType.ERROR, "Login Failed", "Invalid username or password.");
}
} catch
(SQLException e) {
e.printStackTrace();
showAlert(Alert.AlertType.ERROR, "Database Error", "Error during login.");
}
}
// Show alert for success/error messages
private void showAlert(Alert.AlertType alertType, String title, String message) {
Alert alert = new Alert(alertType);
alert.setTitle(title);
alert.setHeaderText(null);
alert.setContentText(message);
alert.showAndWait();
}
/ Open the dashboard after successful login
private void openDashboard(String username, Stage primaryStage) {
// Dashboard layout
BorderPane dashboardLayout = new BorderPane();
// Create the "ALERT MATE" title label for the dashboard
Label titleLabel = new Label("ALERT MATE");
titleLabel.setStyle("-fx-font-size: 30px; -fx-font-weight: bold; -fx-text-fill: #2F4F4F;");
dashboardLayout.setTop(titleLabel);
// Left sidebar with User Details and SOS button
VBox leftSidebar = new VBox(20);
leftSidebar.setPadding(new Insets(20));
leftSidebar.setAlignment(Pos.TOP_CENTER);
Button userDetailsButton = new Button("User Details");
userDetailsButton.setStyle("-fx-background-color: blue; -fx-text-fill: white;");
userDetailsButton.setMinWidth(150);
userDetailsButton.setOnAction(e -> showUserDetailsForm(username));
leftSidebar.getChildren().add(userDetailsButton);
// Center layout with SOS button
VBox centerLayout = new VBox(20);
centerLayout.setAlignment(Pos.CENTER);
Button sosButton = new Button("SOS");
sosButton.setStyle("-fx-background-color: red; -fx-text-fill: white;");
sosButton.setMinWidth(150);
sosButton.setOnAction(e -> handleSOS());
centerLayout.getChildren().add(sosButton);
// Set the layout
dashboardLayout.setLeft(leftSidebar);
dashboardLayout.setCenter(centerLayout);
// Set the scene for dashboard
Scene dashboardScene = new Scene(dashboardLayout, 600, 400);
primaryStage.setTitle("Dashboard - ALERT MATE - " + username); // Set window title
primaryStage.setScene(dashboardScene);
}
// Handle SOS button press
private void handleSOS() {
showAlert(Alert.AlertType.WARNING, "SOS Alert", "Emergency alert sent!");
}
// Show the user details form to collect additional information
private void showUserDetailsForm(String username) {
// Create fields for user details
TextField ageField = new TextField();
ComboBox<String> genderComboBox = new ComboBox<>();
genderComboBox.getItems().addAll("Male", "Female", "Other");
TextField mobileField = new TextField();
TextField contact1Field
