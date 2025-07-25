<%@ page session="true" %>
<%@ include file="provider.jsp" %>
<html>
<head>
    <style>
        body {
            margin: 0;
            padding: 0;
            background: linear-gradient(to bottom right, #fffefc, #fde9d9);
            font-family: Arial, sans-serif;
        }

        .delete-container {
            max-width: 900px;
            margin: 60px auto;
            background: rgba(40, 60, 80, 0.9);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
        }

        .delete-title {
            text-align: center;
            font-size: 30px;
            margin-bottom: 40px;
            font-weight: bold;
            color: #ffffff;
            border-bottom: 2px solid #aaa;
            padding-bottom: 10px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
        }

        .form-item {
            display: flex;
            flex-direction: column;
        }

        .form-item label {
            font-weight: bold;
            color: #f0f0f0;
            margin-bottom: 8px;
            font-size: 15px;
        }

        .input-box {
            padding: 12px 15px;
            font-size: 16px;
            border-radius: 10px;
            border: 1px solid #aac3d3;
            background-color: rgba(255, 255, 255, 0.05);
            color: white;
        }

        .delete-btn {
            margin-top: 30px;
            text-align: center;
        }

        .delete-btn button {
            padding: 12px 30px;
            font-size: 16px;
            font-weight: bold;
            background-color: rgba(255, 255, 255, 0.05);
            border: none;
            border-radius: 8px;
            color: white;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .delete-btn button:hover {
            background-color: rgba(255, 255, 255, 0.1);
        }

        /* Modal styles */
        .modal {
            display: none;
            position: fixed;
            z-index: 999;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
        }

        .modal-content {
            background-color: #fff;
            color: #333;
            margin: 15% auto;
            padding: 30px;
            border-radius: 10px;
            width: 400px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        .modal-content h3 {
            margin-bottom: 20px;
        }

        .modal-content button {
            padding: 10px 20px;
            margin: 10px;
            font-weight: bold;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .confirm-btn {
            background-color: #d9534f;
            color: white;
        }

        .cancel-btn {
            background-color: #6c757d;
            color: white;
        }
    </style>
</head>
<body>

<div class="delete-container">
    <div class="delete-title">Delete Account</div>
    <form id="deleteForm" action="deletelogical.jsp" method="post">
        <div class="form-grid">
            <div class="form-item">
                <label for="id">Login ID</label>
                <input type="text" id="id" name="id" class="input-box" required>
            </div>
            <div class="form-item">
                <label for="pwd">Password</label>
                <input type="password" id="pwd" name="pwd" class="input-box" required>
            </div>
        </div>
        <div class="delete-btn">
            <button type="button" onclick="showModal()">Delete Account</button>
        </div>
    </form>
</div>

<!-- Modal -->
<div id="confirmModal" class="modal">
    <div class="modal-content">
        <h3>Are you sure you want to delete your account?</h3>
        <button class="confirm-btn" onclick="submitForm()">Yes</button>
        <button class="cancel-btn" onclick="closeModal()">Cancel</button>
    </div>
</div>

<script>
    function showModal() {
        document.getElementById("confirmModal").style.display = "block";
    }

    function closeModal() {
        document.getElementById("confirmModal").style.display = "none";
    }

    function submitForm() {
        document.getElementById("deleteForm").submit();
    }
</script>

</body>
</html>
