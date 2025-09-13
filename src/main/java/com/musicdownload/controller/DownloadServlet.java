package com.musicdownload.controller;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

import com.musicdownload.model.User;
import com.musicdownload.util.CookieUtil;

public class DownloadServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // ===== Utilities =====
    private void redirectToDownload(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        // nếu chưa có productCode trong session thì dùng mặc định "sonTungMTP"
        String productCode = (String) session.getAttribute("productCode");
        if (productCode == null || productCode.isEmpty()) {
            productCode = "sonTungMTP";
            session.setAttribute("productCode", productCode);
        }
        String ctx = request.getContextPath();
        response.sendRedirect(ctx + "/download?action=checkUser&productCode=" + productCode);
    }

    // ===== GET =====
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        if (action == null) action = "viewAlbums";

        String url = "/index.jsp";
        if ("checkUser".equals(action)) {
            url = checkUser(request, response);
        }
        getServletContext().getRequestDispatcher(url).forward(request, response);
    }

    // ===== POST =====
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        System.out.println("==> doPost action=" + action); // log debug

        if ("registerUser".equals(action)) {
            String result = registerUser(request, response);
            if ("/download.jsp".equals(result)) {
                // PRG: chuyển hẳn sang trang download sau khi đăng ký thành công
                redirectToDownload(request, response);
                return; // quan trọng: không forward nữa
            } else {
                getServletContext().getRequestDispatcher(result).forward(request, response);
                return;
            }
        }

        // mặc định
        getServletContext().getRequestDispatcher("/index.jsp").forward(request, response);
    }

    // ===== Logic =====
    private String checkUser(HttpServletRequest request, HttpServletResponse response) {
        String productCode = request.getParameter("productCode");
        HttpSession session = request.getSession();
        if (productCode != null && !productCode.isEmpty()) {
            session.setAttribute("productCode", productCode);
        } else if (session.getAttribute("productCode") == null) {
            // fallback để luôn có album mặc định
            session.setAttribute("productCode", "sonTungMTP");
        }

        User user = (User) session.getAttribute("user");
        if (user == null) {
            Cookie[] cookies = request.getCookies();
            String email = CookieUtil.getCookieValue(cookies, "emailCookie");
            if (email == null || email.isEmpty()) {
                return "/register.jsp";
            } else {
                user = new User();
                user.setEmail(email);
                session.setAttribute("user", user);
                return "/download.jsp";
            }
        } else {
            return "/download.jsp";
        }
    }

    private String registerUser(HttpServletRequest request, HttpServletResponse response) {
    try {
        String email = trimOrEmpty(request.getParameter("email"));
        String first = trimOrEmpty(request.getParameter("firstName"));
        String last  = trimOrEmpty(request.getParameter("lastName"));

        if (email.isEmpty() || first.isEmpty() || last.isEmpty()) {
            request.setAttribute("error", "Vui lòng nhập đầy đủ thông tin.");
            System.out.println("[registerUser] thiếu dữ liệu");
            return "/register.jsp";
        }

        User user = new User(email, first, last);
        request.getSession().setAttribute("user", user);

        // Ghi file: KHÔNG bắt buộc. Nếu không lấy được real path thì bỏ qua, không fail.
        String path = getServletContext().getRealPath("/WEB-INF/EmailList.txt");
        if (path != null) {
            try {
                appendUser(path, user);
            } catch (IOException io) {
                System.out.println("[registerUser] Không ghi được EmailList.txt: " + io.getMessage());
                // không throw tiếp, chỉ log thôi
            }
        } else {
            System.out.println("[registerUser] getRealPath('/WEB-INF/EmailList.txt') = null (bỏ qua ghi file)");
        }

        // cookie email 2 năm
        Cookie c = new Cookie("emailCookie", email);
        c.setMaxAge(60 * 60 * 24 * 365 * 2);
        c.setPath("/");
        response.addCookie(c);

        System.out.println("[registerUser] OK -> download.jsp");
        return "/download.jsp";
    } catch (Exception ex) {
        ex.printStackTrace();
        request.setAttribute("error", "Lỗi: " + ex.getMessage());
        return "/register.jsp";
    }
}

private static String trimOrEmpty(String s) { return s == null ? "" : s.trim(); }


    private void appendUser(String path, User u) throws IOException {
        File f = new File(path);
        File parent = f.getParentFile();
        if (parent != null) parent.mkdirs();
        try (PrintWriter out = new PrintWriter(new FileWriter(f, true))) {
            out.println(u.getEmail() + "\t" + u.getFirstName() + "\t" + u.getLastName());
        }
    }

    private static String safeTrim(String s) { return s == null ? "" : s.trim(); }
    private static boolean isEmpty(String s) { return s == null || s.isEmpty(); }
}
