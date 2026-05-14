<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Dish - FoodiesHub Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        
        body { 
            background: linear-gradient(45deg, #ff9a9e 0%, #fad0c4 99%, #fad0c4 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        .edit-card { 
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            padding: 40px; 
            border-radius: 25px; 
            width: 100%;
            max-width: 500px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.1);
            border: 1px solid rgba(255, 255, 255, 0.5);
        }

        h2 { color: #2d3436; margin-bottom: 25px; text-align: center; font-weight: 600; }
        
        .form-group { margin-bottom: 20px; }
        label { display: block; margin-bottom: 8px; font-size: 14px; font-weight: 600; color: #636e72; }
        
        input, select, textarea { 
            width: 100%; padding: 12px 15px; border-radius: 12px; 
            border: 1.5px solid #dfe6e9; outline: none; transition: 0.3s;
            background: #fdfdfd;
        }

        input:focus { border-color: #ff4757; box-shadow: 0 0 8px rgba(255, 71, 87, 0.1); }

        .btn-update { 
            background: #ff4757; color: white; padding: 14px; border: none; 
            border-radius: 50px; width: 100%; font-weight: 600; cursor: pointer; 
            font-size: 16px; transition: 0.4s; margin-top: 10px;
        }

        .btn-update:hover { background: #e84118; transform: translateY(-2px); box-shadow: 0 5px 15px rgba(232, 65, 24, 0.3); }

        .back-link { display: block; text-align: center; margin-top: 15px; text-decoration: none; color: #7f8c8d; font-size: 13px; }
    </style>
</head>
<body>

<div class="edit-card">
    <h2><i class="fas fa-utensils" style="color: #ff4757;"></i> Edit Dish Details</h2>
    
    <form action="UpdateFoodServlet" method="post">
        <input type="hidden" name="id" value="${id}">

        <div class="form-group">
            <label>Dish Name</label>
            <input type="text" name="name" value="${name}" required>
        </div>

        <div class="form-group">
            <label>Category</label>
            <select name="category">
                <option value="Veg" ${category == 'Veg' ? 'selected' : ''}>Pure Veg</option>
                <option value="Non-Veg" ${category == 'Non-Veg' ? 'selected' : ''}>Non-Veg</option>
                <option value="Dessert" ${category == 'Dessert' ? 'selected' : ''}>Desserts & Sweets</option>
            </select>
        </div>

        <div class="form-group">
            <label>Price (₹)</label>
            <input type="number" name="price" step="0.01" value="${price}" required>
        </div>

        <div class="form-group">
            <label>Description</label>
            <textarea name="description" rows="3">${description}</textarea>
        </div>

        <button type="submit" class="btn-update">Update Item</button>
    </form>
    
    <a href="ViewFoodServlet" class="back-link">Cancel & Go Back</a>
</div>

</body>
</html>