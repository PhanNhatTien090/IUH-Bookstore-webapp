package iuh.fit.bai4.servlet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/thanhtoan")
public class ThanhToanServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Object cartObj = session.getAttribute("cart");

        double total = 0;
        if (cartObj != null && cartObj instanceof iuh.fit.bai4.beans.CartBean) {
            iuh.fit.bai4.beans.CartBean cart = (iuh.fit.bai4.beans.CartBean) cartObj;
            total = cart.getTotal();
        }

        req.setAttribute("total", total);
        RequestDispatcher dispatcher = req.getRequestDispatcher("/thanhtoan.jsp");
        dispatcher.forward(req, resp);
    }
}
