<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>学生管理システム - 学生一覧</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>
<body>
    <div style="padding: 20px; max-width: 800px; margin: 0 auto;">
        <h2>学生一覧</h2>
        <p>ようこそ、先生（ログインスキップ中）</p>
        
        <div style="margin-bottom: 20px;">
            <button class="btn" style="background-color: #dc3545; color: white; border: none; padding: 8px 16px; border-radius: 4px;">ログアウト</button>
        </div>
        
        <table border="1" style="border-collapse: collapse; width: 100%; text-align: left;">
            <tr style="background-color: #f2f2f2;">
                <th style="padding: 10px;">学生ID</th>
                <th style="padding: 10px;">氏名</th>
                <th style="padding: 10px;">クラス</th>
            </tr>
            
            <%
                // ログインを無視して、JSPから直接H2データベースを読みに行く処理
                String url = "jdbc:h2:tcp://localhost/~/test"; // ※環境に合わせて変更してください
                String user = "sa";
                String password = "";
                
                try {
                    Class.forName("org.h2.Driver");
                    try (Connection conn = DriverManager.getConnection(url, user, password);
                         Statement stmt = conn.createStatement();
                         ResultSet rs = stmt.executeQuery("SELECT * FROM STUDENTS")) {
                        
                        while (rs.next()) {
            %>
                            <tr>
                                <td style="padding: 10px;"><%= rs.getInt("STUDENT_ID") %></td>
                                <td style="padding: 10px;"><%= rs.getString("NAME") %></td>
                                <td style="padding: 10px;"><%= rs.getString("CLASS_NAME") %></td>
                            </tr>
            <%
                        }
                    }
                } catch (Exception e) {
            %>
                    <tr>
                        <td colspan="3" style="padding: 10px; color: red;">
                            データ読み込みエラー: <%= e.getMessage() %> <br>
                            （H2データベースが起動しているか、接続URLが合っているか確認してください）
                        </td>
                    </tr>
            <%
                }
            %>
        </table>
    </div>
</body>
</html>