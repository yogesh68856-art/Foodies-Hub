<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>FoodiesHub - Best Online Food Delivery</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { background-color: #f8f9fa; }

        /* Navbar Style */
        .navbar { background: #ff4757; padding: 15px 50px; display: flex; justify-content: space-between; align-items: center; color: white; position: sticky; top: 0; z-index: 1000; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .logo { font-size: 24px; font-weight: 700; cursor: pointer; }
        .nav-links a { color: white; text-decoration: none; margin-left: 25px; font-weight: 400; font-size: 15px; }

        /* Hero Section */
        .hero { height: 80vh; background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), url('https://images.unsplash.com/photo-1504674900247-0877df9cc836?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80'); background-size: cover; background-position: center; display: flex; flex-direction: column; justify-content: center; align-items: center; text-align: center; color: white; padding: 20px; }
        .hero h1 { font-size: 50px; font-weight: 700; margin-bottom: 20px; text-shadow: 2px 2px 10px rgba(0,0,0,0.5); }
        .hero p { font-size: 20px; margin-bottom: 30px; max-width: 600px; }
        .btn-main { background: #ff4757; color: white; padding: 15px 40px; border-radius: 50px; text-decoration: none; font-weight: 600; font-size: 18px; transition: 0.3s; box-shadow: 0 5px 15px rgba(255, 71, 87, 0.4); }
        .btn-main:hover { background: #ff6b81; transform: translateY(-3px); }

        /* Features Section */
        .features { padding: 80px 50px; display: flex; justify-content: space-around; background: white; text-align: center; }
        .feature-box { max-width: 300px; }
        .feature-box i { font-size: 40px; color: #ff4757; margin-bottom: 20px; }
        .feature-box h3 { margin-bottom: 15px; color: #2d3436; }
        .feature-box p { color: #636e72; font-size: 14px; }

        /* Popular Categories */
        .categories { padding: 80px 50px; text-align: center; }
        .categories h2 { margin-bottom: 40px; font-size: 32px; color: #2d3436; }
        .cat-list { display: flex; justify-content: center; gap: 30px; flex-wrap: wrap; }
        .cat-card { background: white; padding: 20px; border-radius: 20px; width: 150px; transition: 0.3s; cursor: pointer; box-shadow: 0 5px 15px rgba(0,0,0,0.05); }
        .cat-card:hover { transform: scale(1.1); box-shadow: 0 10px 20px rgba(0,0,0,0.1); }
        .cat-card img { width: 80px; height: 80px; margin-bottom: 10px; border-radius: 50%; object-fit: cover; }
        .cat-card p { font-weight: 600; color: #333; }

        /* Footer */
        .footer { background: #2d3436; color: white; padding: 40px 50px; text-align: center; font-size: 14px; }
    </style>
</head>
<body>

    <div class="navbar">
        <div class="logo">FoodiesHub <i class="fas fa-hamburger"></i></div>
        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="MenuServlet">Menu</a>
            <a href="UserOrdersServlet">My Orders</a>
            <% if(session.getAttribute("user") == null) { %>
                <a href="login.jsp" style="background: white; color: #ff4757; padding: 8px 20px; border-radius: 20px;">Login</a>
            <% } else { %>
                <a href="logout.jsp">Logout</a>
            <% } %>
        </div>
    </div>

    <div class="hero">
        <h1>Hungry? We’ve Got You Covered!</h1>
        <p>Delicious meals from your favorite restaurants delivered straight to your doorstep.</p>
        <a href="MenuServlet" class="btn-main">Order Now <i class="fas fa-arrow-right"></i></a>
    </div>

    <div class="features">
        <div class="feature-box">
            <i class="fas fa-truck"></i>
            <h3>Free Delivery</h3>
            <p>On all orders above ₹499. Super fast service to keep your food hot.</p>
        </div>
        <div class="feature-box">
            <i class="fas fa-utensils"></i>
            <h3>Best Quality</h3>
            <p>We partner only with the top-rated restaurants in your city.</p>
        </div>
        <div class="feature-box">
            <i class="fas fa-headset"></i>
            <h3>24/7 Support</h3>
            <p>Our team is always here to help you with your cravings.</p>
        </div>
    </div>

    <div class="categories">
        <h2>What's on your mind?</h2>
        <div class="cat-list">
            <div class="cat-card">
                <img src="https://images.unsplash.com/photo-1513104890138-7c749659a591?w=200" alt="Pizza">
                <p>Pizza</p>
            </div>
            <div class="cat-card">
                <img src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=200" alt="Burger">
                <p>Burgers</p>
            </div>
            <div class="cat-card">
                <img src="https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=200" alt="Fast Food">
                <p>French Fries</p>
            </div>
            <div class="cat-card">
                <img src="https://images.unsplash.com/photo-1551024601-bec78aea704b?w=200" alt="Dessert">
                <p>Donuts</p>
            </div>
            <div class="cat-card">
                <img src="https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=200" alt="Ice Cream">
                <p>Ice Cream</p>
            </div>
        </div>
    </div>

    <div class="footer">
        <p>© 2026 FoodiesHub Management System. Made with <i class="fas fa-heart" style="color:#ff4757"></i> for Food Lovers.</p>
    </div>

</body>
</html>