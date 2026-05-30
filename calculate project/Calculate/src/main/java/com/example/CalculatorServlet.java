package com.example;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


public class CalculatorServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            double first =
                    Double.parseDouble(request.getParameter("first"));

            double second =
                    Double.parseDouble(request.getParameter("second"));

            String operation =
                    request.getParameter("operation");

            double result = 0;
            String symbol = "";

            switch (operation) {

                case "add":
                    result = first + second;
                    symbol = "+";
                    break;

                case "subtract":
                    result = first - second;
                    symbol = "-";
                    break;

                case "multiply":
                    result = first * second;
                    symbol = "×";
                    break;

                case "divide":

                    if (second == 0) {
                        request.setAttribute(
                                "error",
                                "Division by zero is not allowed!"
                        );

                        request.getRequestDispatcher("result.jsp")
                               .forward(request, response);
                        return;
                    }

                    result = first / second;
                    symbol = "÷";
                    break;
            }

            request.setAttribute("first", first);
            request.setAttribute("second", second);
            request.setAttribute("symbol", symbol);
            request.setAttribute("result", result);

            request.getRequestDispatcher("result.jsp")
                   .forward(request, response);

        } catch (Exception e) {

            request.setAttribute(
                    "error",
                    "Invalid Input!"
            );

            request.getRequestDispatcher("result.jsp")
                   .forward(request, response);
        }
    }
}