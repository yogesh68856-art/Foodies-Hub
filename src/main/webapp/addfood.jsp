<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add New Food - Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { background: #f4f7f6; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .form-box { background: white; padding: 30px; border-radius: 12px; box-shadow: 0 5px 20px rgba(0,0,0,0.1); width: 450px; }
        h2 { text-align: center; color: #333; margin-bottom: 20px; }
        input, select, textarea { width: 100%; padding: 12px; margin: 10px 0; border: 1px solid #ddd; border-radius: 6px; }
        .btn-save { background: #2ecc71; color: white; border: none; padding: 12px; width: 100%; border-radius: 6px; font-weight: 600; cursor: pointer; font-size: 16px; }
        .btn-save:hover { background: #27ae60; }
        .back-link { display: block; text-align: center; margin-top: 15px; color: #ff4757; text-decoration: none; font-size: 14px; }
    </style>
</head>
<body>

<div class="form-box">
    <h2>Add Food Item</h2>
    <form action="AddFoodServlet" method="post">
        <input type="text" name="name" placeholder="Item Name (e.g. Shahi Paneer)" required>
        
        <select name="category">
            <option value="Starter">Starter</option>
            <option value="Main Course">Main Course</option>
            <option value="Pizza">Pizza</option>
            <option value="Dessert">Dessert</option>
            <option value="Beverage">Beverage</option>
        </select>

        <input type="number" step="0.01" name="price" placeholder="Price (₹)" required>
        
        <textarea name="description" rows="3" placeholder="Description (Optional)"></textarea>

        <button type="submit" class="btn-save">Add to Menu</button>
    </form>
    <a href="ViewFoodServlet" class="back-link">← Back to Food List</a>
</div>

</body>
</html>