<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<%@ page import="com.veghub.dto.User"%>
<%@ page import="com.veghub.dto.Menu"%>
<%@ page import="com.veghub.dto.Restaurant"%>
<%@ page import="com.veghub.dao.MenuDAO"%>
<%@ page import="com.veghub.daoimpl.MenuDAOImpl"%>
<%@ page import="com.veghub.dao.RestaurantDAO"%>
<%@ page import="com.veghub.daoimpl.RestaurantDAOImpl"%>
<%
/* =====================================================================
   VegHub Home Page - Server Side Data Preparation
   - Popular Dishes  : Top 8 highest rated items pulled live from Menu table
   - Top Restaurants : Top 6 highest rated rows pulled live from Restaurant table
   - If the database is unreachable (e.g. first run before MySQL is
     configured) we gracefully fall back to a small in-memory sample so the
     page never looks broken during a demo.
===================================================================== */

User user = (User) session.getAttribute("user");

List<Menu> popularDishes = new ArrayList<Menu>();
List<Restaurant> topRestaurants = new ArrayList<Restaurant>();

try {
    MenuDAO menuDAO = new MenuDAOImpl();
    List<Menu> allMenus = menuDAO.getAllMenus();

    Collections.sort(allMenus, new Comparator<Menu>() {
        public int compare(Menu a, Menu b) {
            return Double.compare(b.getRating(), a.getRating());
        }
    });

    int limit = Math.min(8, allMenus.size());
    for (int i = 0; i < limit; i++) {
        popularDishes.add(allMenus.get(i));
    }
} catch (Exception e) {
    e.printStackTrace();
}

try {
    RestaurantDAO restaurantDAO = new RestaurantDAOImpl();
    List<Restaurant> allRestaurants = restaurantDAO.getAllRestaurants();

    Collections.sort(allRestaurants, new Comparator<Restaurant>() {
        public int compare(Restaurant a, Restaurant b) {
            return Double.compare(b.getRating(), a.getRating());
        }
    });

    int limit = Math.min(6, allRestaurants.size());
    for (int i = 0; i < limit; i++) {
        topRestaurants.add(allRestaurants.get(i));
    }
} catch (Exception e) {
    e.printStackTrace();
}

/* ---------- Fallback sample data (used only if DB returned nothing) ---------- */
if (popularDishes.isEmpty()) {
    Object[][] fallback = {
        {"Masala Dosa", "Crispy rice crepe filled with spiced potato mash, served with coconut chutney.", 120.00, 4.7, "images/masala_dosa.png"},
        {"Paneer Butter Masala", "Cottage cheese cubes simmered in a rich, creamy tomato and butter gravy.", 280.00, 4.9, "images/paneer_butter_masala.png"},
        {"Veg Biryani", "Aromatic basmati rice cooked with fresh vegetables and a blend of exotic spices.", 250.00, 4.8, "images/veg_biryani.png"},
        {"Veg Thali", "A wholesome meal with rice, roti, dal, three subjis, curd, papad and sweet.", 300.00, 4.9, "images/veg_thali.png"},
        {"Idli Sambar", "Soft steamed rice cakes served with traditional sambar and chutney.", 90.00, 4.6, "images/idli_sambar.png"},
        {"Gobi Manchurian", "Crispy cauliflower florets tossed in a sweet, tangy Indo-Chinese sauce.", 220.00, 4.7, "images/gobi_manchurian.png"},
        {"Chole Bhature", "Spicy chickpea curry served with soft, fluffy deep-fried bread.", 150.00, 4.5, "images/chole_bhature.png"},
        {"Gulab Jamun", "Soft milk-solid dumplings soaked in warm, rose-scented sugar syrup.", 80.00, 4.8, "images/gulab_jamun.png"}
    };
    for (Object[] d : fallback) {
        Menu m = new Menu();
        m.setMenuId(0);
        m.setItemName((String) d[0]);
        m.setDescription((String) d[1]);
        m.setPrice((Double) d[2]);
        m.setRating((Double) d[3]);
        m.setImagePath((String) d[4]);
        popularDishes.add(m);
    }
}

if (topRestaurants.isEmpty()) {
    Object[][] fallbackR = {
        {"Chutneys", "South Indian, Andhra Thali", "30 mins", 4.7, "images/chutneys.png"},
        {"Minerva Coffee House", "South Indian, Tiffins", "20 mins", 4.6, "images/minerva.png"},
        {"Saravana Bhavan", "South Indian", "30 mins", 4.5, "images/saravana_bhavan.png"},
        {"Adyar Ananda Bhavan (A2B)", "Sweets & Snacks, South Indian", "35 mins", 4.4, "images/a2b.png"},
        {"Sagar Ratna", "Pure Vegetarian, Chinese", "40 mins", 4.3, "images/sagar_ratna.png"},
        {"Udupi Grand", "South Indian, North Indian", "25 mins", 4.2, "images/udupi_grand.png"}
    };
    for (Object[] r : fallbackR) {
        Restaurant rest = new Restaurant();
        rest.setRestaurantId(0);
        rest.setName((String) r[0]);
        rest.setCuisineType((String) r[1]);
        rest.setDeliveryTime((String) r[2]);
        rest.setRating((Double) r[3]);
        rest.setImagePath((String) r[4]);
        topRestaurants.add(rest);
    }
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>VegHub - Healthy Vegetarian Food Delivered Fast</title>
<meta name="description" content="VegHub - Order fresh, pure and delicious vegetarian food from the best restaurants near you.">
<link rel="stylesheet" href="css/home.css">
</head>
<body>

<!-- ===================== PRELOADER ===================== -->
<div class="preloader" id="preloader">
    <div class="loader-mark">🍃</div>
    <p>VegHub is getting your table ready...</p>
</div>

<!-- ===================== NAVBAR ===================== -->
<nav class="navbar" id="mainNavbar">
    <a href="index.jsp" class="logo">🍀 VegHub</a>

    <button class="nav-toggle" id="navToggle" aria-label="Toggle navigation menu">
        <span></span><span></span><span></span>
    </button>

    <div class="nav-links" id="navLinks">
        <a href="index.jsp" class="active">Home</a>
        <a href="restaurants">Restaurants</a>
        <a href="#popular">Menu</a>
        <a href="#reviews">Reviews</a>
        <% if (user != null) { %>
            <a href="cart">Cart</a>
            <a href="orders">My Orders</a>
            <a href="profile">Profile (<%= user.getUsername() %>)</a>
            <a href="logout" class="nav-btn">Logout</a>
        <% } else { %>
            <a href="login.html">Login</a>
            <a href="register.html" class="nav-btn">Register</a>
        <% } %>
    </div>
</nav>

<!-- ===================== HERO SECTION ===================== -->
<section class="hero" id="hero">
    <video class="hero-video" autoplay muted loop playsinline poster="images/background.png">
        <source src="videos/hero-veg-food.mp4" type="video/mp4">
        <!-- Place a vegetarian-food showcase video at webapp/videos/hero-veg-food.mp4 -->
    </video>
    <div class="hero-overlay"></div>

    <div class="hero-content fade-in">
        <h1 class="hero-title">Healthy Vegetarian Food<br><span>Delivered Fast</span></h1>
        <p class="hero-subtitle">Fresh &bull; Pure &bull; Delicious &bull; Order from the best vegetarian restaurants near you.</p>
        <div class="hero-buttons">
            <a href="restaurants" class="btn btn-primary ripple">Explore Restaurants</a>
            <a href="#popular" class="btn btn-outline ripple">Order Now</a>
        </div>
    </div>

    <a href="#popular" class="scroll-down" aria-label="Scroll to explore">
        <span class="scroll-down-arrow"></span>
    </a>
</section>

<!-- ===================== POPULAR DISHES ===================== -->
<section class="section popular-section" id="popular">
    <div class="container">
        <p class="section-tag reveal">Fan Favorites</p>
        <h2 class="section-title reveal">Popular Vegetarian Dishes</h2>
        <p class="section-subtitle reveal">Hand-picked, highly rated dishes loved by VegHub customers</p>

        <div class="dish-grid">
            <% for (Menu m : popularDishes) { %>
            <div class="dish-card reveal">
                <div class="dish-img-wrap">
                    <img src="<%= m.getImagePath() %>" alt="<%= m.getItemName() %>" loading="lazy">
                    <span class="rating-badge">&#9733; <%= String.format("%.1f", m.getRating()) %></span>
                </div>
                <div class="dish-body">
                    <h3><%= m.getItemName() %></h3>
                    <p class="dish-desc"><%= m.getDescription() %></p>
                    <div class="dish-footer">
                        <span class="price">&#8377;<%= String.format("%.0f", m.getPrice()) %></span>
                        <a href="cart?action=add&menuId=<%= m.getMenuId() %>&quantity=1&redirect=cart"
                           class="btn-cart ripple" data-menu-id="<%= m.getMenuId() %>">
                            <span>Add to Cart</span>
                        </a>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
    </div>
</section>

<!-- ===================== TOP RESTAURANTS ===================== -->
<section class="section restaurants-section" id="topRestaurants">
    <div class="container">
        <p class="section-tag reveal">Top Rated</p>
        <h2 class="section-title reveal">Top Restaurants Near You</h2>
        <p class="section-subtitle reveal">Discover the highest rated pure-veg restaurants on VegHub</p>

        <div class="restaurant-grid">
            <% for (Restaurant r : topRestaurants) { %>
            <div class="restaurant-card reveal">
                <div class="restaurant-img-wrap">
                    <img src="<%= r.getImagePath() %>" alt="<%= r.getName() %>" loading="lazy">
                    <span class="rating-badge">&#9733; <%= String.format("%.1f", r.getRating()) %></span>
                </div>
                <div class="restaurant-body">
                    <h3><%= r.getName() %></h3>
                    <p class="cuisine"><%= r.getCuisineType() %></p>
                    <div class="restaurant-meta">
                        <span>&#9200; <%= r.getDeliveryTime() %></span>
                    </div>
                    <a href="menu?restaurantId=<%= r.getRestaurantId() %>" class="btn btn-outline-sm ripple">View Menu</a>
                </div>
            </div>
            <% } %>
        </div>
    </div>
</section>

<!-- ===================== WHY CHOOSE VEGHUB ===================== -->
<section class="section why-section">
    <div class="why-bg"></div>
    <div class="container">
        <p class="section-tag light reveal">Our Promise</p>
        <h2 class="section-title light reveal">Why Choose VegHub</h2>

        <div class="why-grid">
            <div class="why-card reveal">
                <div class="why-icon">&#128640;</div>
                <h3>Fast Delivery</h3>
                <p>Hot, fresh meals delivered to your doorstep in record time.</p>
            </div>
            <div class="why-card reveal">
                <div class="why-icon">&#127811;</div>
                <h3>100% Vegetarian</h3>
                <p>Every single dish on VegHub is pure vegetarian, guaranteed.</p>
            </div>
            <div class="why-card reveal">
                <div class="why-icon">&#11088;</div>
                <h3>Top Rated Restaurants</h3>
                <p>We partner only with the highest rated vegetarian kitchens.</p>
            </div>
            <div class="why-card reveal">
                <div class="why-icon">&#128274;</div>
                <h3>Secure Payment</h3>
                <p>Encrypted, safe and hassle-free checkout, every time.</p>
            </div>
        </div>

        <div class="stats-row reveal">
            <div class="stat">
                <span class="counter" data-target="500">0</span><span class="plus">+</span>
                <p>Restaurants</p>
            </div>
            <div class="stat">
                <span class="counter" data-target="50000">0</span><span class="plus">+</span>
                <p>Happy Customers</p>
            </div>
            <div class="stat">
                <span class="counter" data-target="120000">0</span><span class="plus">+</span>
                <p>Orders Delivered</p>
            </div>
            <div class="stat">
                <span class="counter" data-target="15">0</span>
                <p>Cities Covered</p>
            </div>
        </div>
    </div>
</section>

<!-- ===================== CUSTOMER REVIEWS ===================== -->
<section class="section reviews-section" id="reviews">
    <div class="container">
        <p class="section-tag reveal">Testimonials</p>
        <h2 class="section-title reveal">What Our Customers Say</h2>

        <div class="testimonial-slider reveal" id="testimonialSlider">
            <div class="testimonial-track" id="testimonialTrack">
                <div class="testimonial-card">
                    <img src="images/profile.png" alt="Ananya Rao" class="testimonial-avatar">
                    <div class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                    <p>&ldquo;VegHub has completely changed how my family orders food. Everything is fresh, purely vegetarian and always arrives hot.&rdquo;</p>
                    <h4>Ananya Rao</h4>
                    <span>Bengaluru</span>
                </div>
                <div class="testimonial-card">
                    <img src="images/profile.png" alt="Rohit Sharma" class="testimonial-avatar">
                    <div class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                    <p>&ldquo;The variety of restaurants is amazing and the delivery is always faster than I expect. My go-to app for veg food.&rdquo;</p>
                    <h4>Rohit Sharma</h4>
                    <span>Hyderabad</span>
                </div>
                <div class="testimonial-card">
                    <img src="images/profile.png" alt="Meera Iyer" class="testimonial-avatar">
                    <div class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                    <p>&ldquo;I love that VegHub only lists pure vegetarian restaurants. No more double-checking every dish before ordering.&rdquo;</p>
                    <h4>Meera Iyer</h4>
                    <span>Chennai</span>
                </div>
                <div class="testimonial-card">
                    <img src="images/profile.png" alt="Karthik Nair" class="testimonial-avatar">
                    <div class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</div>
                    <p>&ldquo;Clean design, quick checkout and genuinely tasty food. VegHub feels premium without the premium price tag.&rdquo;</p>
                    <h4>Karthik Nair</h4>
                    <span>New Delhi</span>
                </div>
            </div>
            <div class="slider-dots" id="sliderDots"></div>
        </div>
    </div>
</section>

<!-- ===================== DOWNLOAD APP ===================== -->
<section class="download-section">
    <div class="container download-inner">
        <div class="download-text reveal">
            <h2>Get the VegHub App</h2>
            <p>Order your favorite vegetarian meals on the go, track deliveries in real time and unlock app-only offers.</p>
            <div class="store-buttons">
                <a href="#" class="store-btn ripple">
                    <span class="store-icon">&#9654;</span>
                    <span class="store-text"><small>Get it on</small>Google Play</span>
                </a>
                <a href="#" class="store-btn ripple">
                    <span class="store-icon">&#63743;</span>
                    <span class="store-text"><small>Download on the</small>App Store</span>
                </a>
            </div>
        </div>
        <div class="download-visual reveal" aria-hidden="true">
            <div class="phone-mockup">
                <div class="phone-screen">&#127811;</div>
            </div>
        </div>
    </div>
</section>

<!-- ===================== FOOTER ===================== -->
<footer class="site-footer">
    <div class="container footer-grid">
        <div class="footer-col footer-brand">
            <h3>&#127808; VegHub</h3>
            <p>Pure vegetarian food, delivered fresh and fast to your doorstep.</p>
            <div class="social-icons">
                <a href="#" aria-label="Instagram">
                    <svg viewBox="0 0 24 24"><path d="M12 2.2c3.2 0 3.6 0 4.85.07 3.25.15 4.77 1.69 4.92 4.92.06 1.25.07 1.63.07 4.81 0 3.19-.01 3.56-.07 4.81-.15 3.23-1.66 4.77-4.92 4.92-1.25.06-1.62.07-4.85.07-3.2 0-3.58-.01-4.83-.07-3.26-.15-4.77-1.7-4.92-4.92-.06-1.25-.07-1.62-.07-4.81 0-3.18.02-3.56.07-4.81.15-3.23 1.67-4.77 4.92-4.92 1.25-.06 1.63-.07 4.83-.07zM12 0C8.74 0 8.33 0 7.05.07c-4.35.2-6.78 2.62-6.98 6.98C.01 8.33 0 8.74 0 12s0 3.67.07 4.95c.2 4.35 2.62 6.78 6.98 6.98C8.33 24 8.74 24 12 24s3.67 0 4.95-.07c4.35-.2 6.78-2.62 6.98-6.98.07-1.28.07-1.69.07-4.95s0-3.67-.07-4.95c-.2-4.35-2.62-6.78-6.98-6.98C15.67 0 15.26 0 12 0z"/><path d="M12 5.84A6.16 6.16 0 1 0 12 18.16 6.16 6.16 0 0 0 12 5.84zm0 10.16A4 4 0 1 1 12 8a4 4 0 0 1 0 8z"/><circle cx="18.4" cy="5.6" r="1.44"/></svg>
                </a>
                <a href="#" aria-label="Facebook">
                    <svg viewBox="0 0 24 24"><path d="M22 12a10 10 0 1 0-11.56 9.88v-6.99H7.9V12h2.54V9.8c0-2.5 1.49-3.89 3.78-3.89 1.1 0 2.24.2 2.24.2v2.46h-1.26c-1.24 0-1.63.77-1.63 1.56V12h2.78l-.44 2.89h-2.34v6.99A10 10 0 0 0 22 12z"/></svg>
                </a>
                <a href="#" aria-label="LinkedIn">
                    <svg viewBox="0 0 24 24"><path d="M20.45 20.45h-3.56v-5.58c0-1.33-.02-3.04-1.85-3.04-1.86 0-2.14 1.45-2.14 2.95v5.67H9.34V9h3.42v1.56h.05c.48-.9 1.64-1.85 3.38-1.85 3.6 0 4.27 2.37 4.27 5.46v6.28zM5.34 7.43a2.07 2.07 0 1 1 0-4.14 2.07 2.07 0 0 1 0 4.14zM7.11 20.45H3.56V9h3.55v11.45z"/></svg>
                </a>
            </div>
        </div>
        <div class="footer-col">
            <h4>Company</h4>
            <a href="#about">About</a>
            <a href="#contact">Contact</a>
        </div>
        <div class="footer-col">
            <h4>Legal</h4>
            <a href="#privacy">Privacy Policy</a>
            <a href="#terms">Terms &amp; Conditions</a>
        </div>
        <div class="footer-col">
            <h4>Explore</h4>
            <a href="restaurants">Restaurants</a>
            <a href="#popular">Popular Dishes</a>
        </div>
    </div>
    <div class="footer-bottom">
        <p>&copy; <%= java.time.Year.now().getValue() %> VegHub. All rights reserved. | Pure Vegetarian Food Delivery</p>
    </div>
</footer>

<!-- ===================== SCROLL TO TOP ===================== -->
<button id="scrollTopBtn" class="scroll-top-btn ripple" aria-label="Scroll to top">&#8593;</button>

<script src="js/home.js"></script>
</body>
</html>
