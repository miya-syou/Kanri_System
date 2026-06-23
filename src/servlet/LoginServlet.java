package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import util.DBConnection;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // ログイン画面を表示する処理（URLを直接叩いたときなど）
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    // ログインボタンを押したときの処理（POST送信）
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 画面からの入力値を取得（JSPのinputタグのname属性と合わせています）
        String userId = request.getParameter("userId");
        String password = request.getParameter("password");

        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            conn = DBConnection.getConnection();
            
            // ⚠️データベースのテーブル名やカラム名は、ご自身の環境（users、user_idなど）に合わせて調整してください
            String sql = "SELECT * FROM TEACHERS WHERE LOGIN_ID = ? AND PASSWORD = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, userId);
            pstmt.setString(2, password);
            
            rs = pstmt.executeQuery();

            if (rs.next()) {
                // ⭕ ログイン成功：セッションにユーザー情報を保存して、生徒一覧Servletへ進む
                HttpSession session = request.getSession();
                session.setAttribute("userId", userId);
                
                response.sendRedirect("StudentServlet");
            } else {
                // ❌ ログイン失敗：エラーメッセージを持ってログイン画面に戻る
                request.setAttribute("error", "ユーザーIDまたはパスワードが違います。");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "データベースエラーが発生しました。");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (pstmt != null) pstmt.close(); } catch (SQLException e) {}
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
    }
}