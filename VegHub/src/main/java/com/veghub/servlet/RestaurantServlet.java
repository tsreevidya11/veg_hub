package com.veghub.servlet;

import java.io.IOException;
import java.util.List;

import com.veghub.dao.RestaurantDAO;
import com.veghub.daoimpl.RestaurantDAOImpl;
import com.veghub.dto.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/restaurants")
public class RestaurantServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest request,
	        HttpServletResponse response)
	        throws ServletException, IOException {

	    System.out.println("===== RestaurantServlet Called =====");

	    RestaurantDAO dao = new RestaurantDAOImpl();

	    List<Restaurant> restaurants = dao.getAllRestaurants();

	    System.out.println("Restaurant Count = " + restaurants.size());

	    for (Restaurant r : restaurants) {
	        System.out.println(r.getRestaurantId() + " " + r.getName());
	    }

	    request.setAttribute("restaurants", restaurants);

	    request.getRequestDispatcher("restaurants.jsp").forward(request, response);
	}
}