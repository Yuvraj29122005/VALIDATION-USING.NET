<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Professional Validation Demo</title>
    
    <!-- Google Fonts: Poppins for a stylish, modern look -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome for Icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        :root {
            --primary: #6366f1; /* Indigo */
            --primary-hover: #4f46e5;
            --accent: #ec4899; /* Pink accent */
            --bg-dark: #0f172a;
            --surface: rgba(255, 255, 255, 0.9);
            --text-main: #1e293b;
            --text-secondary: #64748b;
            --error: #ef4444;
            --success: #10b981;
            --border: #cbd5e1;
            --focus-ring: rgba(99, 102, 241, 0.3);
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background-color: var(--bg-dark);
            background-image: 
                radial-gradient(at 0% 0%, hsla(253,16%,7%,1) 0, transparent 50%), 
                radial-gradient(at 50% 0%, hsla(225,39%,30%,1) 0, transparent 50%), 
                radial-gradient(at 100% 0%, hsla(339,49%,30%,1) 0, transparent 50%);
            background-size: cover;
            padding: 20px;
            overflow-x: hidden;
        }

        /* Ambient Background Glow */
        .glow-effect {
            position: absolute;
            width: 600px;
            height: 600px;
            background: radial-gradient(circle, rgba(99,102,241,0.15) 0%, rgba(0,0,0,0) 70%);
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            z-index: -1;
            pointer-events: none;
        }

        /* Main Card */
        .card {
            width: 100%;
            max-width: 520px; /* Increased Width */
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(25px);
            -webkit-backdrop-filter: blur(25px);
            border-radius: 28px;
            padding: 50px; /* Increased Padding */
            box-shadow: 
                0 4px 6px -1px rgba(0, 0, 0, 0.1), 
                0 2px 4px -1px rgba(0, 0, 0, 0.06),
                0 20px 50px -10px rgba(0, 0, 0, 0.3),
                inset 0 0 0 1px rgba(255, 255, 255, 0.5);
            position: relative;
            transform: translateY(0);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 25px 60px -12px rgba(0, 0, 0, 0.4);
        }

        .header {
            text-align: center;
            margin-bottom: 40px;
        }

        .header h2 {
            font-size: 36px; /* Larger Title */
            font-weight: 700;
            background: linear-gradient(135deg, #1e293b 0%, #4f46e5 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 10px;
            letter-spacing: -1px;
        }

        .header p {
            color: var(--text-secondary);
            font-size: 16px;
            font-weight: 400;
        }

        .form-group {
            margin-bottom: 28px;
            position: relative;
        }

        .form-group label {
            display: block;
            font-size: 14px;
            font-weight: 600;
            color: var(--text-main);
            margin-bottom: 10px;
            margin-left: 4px;
        }

        .input-wrapper {
            position: relative;
        }

        /* Icon Styling */
        .input-wrapper i {
            position: absolute;
            left: 20px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 20px; /* Larger Icons */
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            z-index: 2;
        }

        /* Input Styling */
        input[type="text"],
        input[type="password"],
        input[type="number"] {
            width: 100%;
            padding: 18px 20px 18px 60px; /* Larger padding for taller inputs */
            border: 2px solid transparent;
            border-radius: 16px;
            font-size: 16px;
            font-weight: 500;
            color: var(--text-main);
            background: #f1f5f9;
            transition: all 0.3s ease;
            box-shadow: inset 0 2px 4px rgba(0,0,0,0.02);
        }

        /* Focus State */
        input:focus {
            background: #ffffff;
            border-color: var(--primary);
            box-shadow: 0 0 0 5px var(--focus-ring);
            outline: none;
        }

        input:focus + i {
            color: var(--primary);
            transform: translateY(-50%) scale(1.1);
        }

        /* Error State (applied via JS) */
        input.error-border {
            border-color: var(--error) !important;
            background: #fef2f2 !important;
        }
        
        .input-wrapper i.error-icon {
            color: var(--error) !important;
        }

        /* Validator Message */
        .validator {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--error);
            font-size: 13px;
            font-weight: 500;
            margin-top: 8px;
            margin-left: 4px;
            opacity: 0;
            transform: translateY(-8px);
            transition: all 0.3s ease;
            max-height: 0;
            overflow: hidden;
        }

        .validator.visible {
            opacity: 1;
            transform: translateY(0);
            max-height: 30px;
            margin-top: 10px;
        }

        /* Submit Button */
        .btn-submit {
            width: 100%;
            padding: 20px; /* Larger Button */
            border: none;
            border-radius: 16px;
            background: linear-gradient(135deg, var(--primary), #818cf8);
            color: #fff;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            box-shadow: 0 10px 25px -5px rgba(79, 70, 229, 0.4);
            margin-top: 10px;
            letter-spacing: 0.5px;
            position: relative;
            overflow: hidden;
        }

        .btn-submit::after {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(rgba(255,255,255,0.2), transparent);
            opacity: 0;
            transition: opacity 0.3s;
        }

        .btn-submit:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px -5px rgba(79, 70, 229, 0.5);
            background: linear-gradient(135deg, #4f46e5, #6366f1);
        }

        .btn-submit:active {
            transform: translateY(-1px);
        }

        /* Validation Summary */
        .summary-box {
            background: #fff5f5;
            border-left: 4px solid var(--error);
            border-radius: 8px;
            padding: 16px 20px;
            margin-top: 30px;
            display: none;
            animation: slideDown 0.4s ease;
        }

        @keyframes slideDown {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .summary-box h4 {
            color: #991b1b;
            font-size: 14px;
            margin-bottom: 8px;
        }

        .summary-box ul {
            list-style: none;
        }

        .summary-box li {
            color: #b91c1c;
            font-size: 13px;
            margin-bottom: 4px;
            display: flex;
            align-items: center;
        }
        
        .summary-box li i {
            margin-right: 8px;
            font-size: 12px;
        }

    </style>
</head>
<body>

    <div class="glow-effect"></div>

    <form id="simulationForm" onsubmit="return validateForm(event)">
        <div class="card">
            <div class="header">
                <h2>Create Account</h2>
                <p>Join our community today</p>
            </div>

            <!-- NAME -->
            <div class="form-group">
                <label>Full Name</label>
                <div class="input-wrapper">
                    <input type="text" id="name" placeholder="John Doe" autocomplete="off">
                    <!-- Icon: User Circle for identity -->
                    <i class="fa-regular fa-id-badge"></i>
                </div>
                <div id="valName" class="validator">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    <span>Name is required</span>
                </div>
            </div>

            <!-- AGE -->
            <div class="form-group">
                <label>Age</label>
                <div class="input-wrapper">
                    <input type="number" id="age" placeholder="25">
                    <!-- Icon: Hourglass or User Clock -->
                    <i class="fa-solid fa-hourglass-half"></i>
                </div>
                <div id="valAge" class="validator">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    <span>Age must be between 10 and 50</span>
                </div>
            </div>

            <!-- EMAIL -->
            <div class="form-group">
                <label>Email Address</label>
                <div class="input-wrapper">
                    <input type="text" id="email" placeholder="john@company.com">
                    <!-- Icon: Envelope Open Text -->
                    <i class="fa-regular fa-envelope-open"></i>
                </div>
                <div id="valEmail" class="validator">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    <span>Invalid email format</span>
                </div>
            </div>

            <!-- PASSWORD -->
            <div class="form-group">
                <label>Password</label>
                <div class="input-wrapper">
                    <input type="password" id="pass" placeholder="••••••••">
                    <!-- Icon: Lock Keyhole -->
                    <i class="fa-solid fa-key"></i>
                </div>
                <div id="valPass" class="validator">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    <span>Password is required</span>
                </div>
            </div>

            <!-- CONFIRM PASSWORD -->
            <div class="form-group">
                <label>Confirm Password</label>
                <div class="input-wrapper">
                    <input type="password" id="cf_pass" placeholder="••••••••">
                    <!-- Icon: Shield Check -->
                    <i class="fa-solid fa-shield-halved"></i>
                </div>
                <div id="valCompare" class="validator">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    <span>Passwords do not match</span>
                </div>
            </div>

            <!-- Button -->
            <button type="submit" class="btn-submit">
                Create Account <i class="fa-solid fa-chevron-right" style="margin-left: 10px; font-size: 14px;"></i>
            </button>

            <!-- Summary -->
            <div id="summary" class="summary-box">
                <h4><i class="fa-solid fa-triangle-exclamation"></i> Please fix the following errors:</h4>
                <ul id="summaryList"></ul>
            </div>
        </div>
    </form>

    <!-- JS to simulate ASP.NET Validation logic -->
    <script>
        function validateForm(e) {
            e.preventDefault();

            let isValid = true;
            let errors = [];

            // Helper to show/hide error with enhanced styling
            const setError = (id, show, msg) => {
                const el = document.getElementById(id);
                const input = el.previousElementSibling.querySelector('input');
                const icon = el.previousElementSibling.querySelector('i');

                if (show) {
                    el.classList.add('visible');
                    errors.push(msg);
                    input.classList.add('error-border');
                    icon.classList.add('error-icon');
                } else {
                    el.classList.remove('visible');
                    input.classList.remove('error-border');
                    icon.classList.remove('error-icon');
                }
            };

            // 1. Name Required
            const name = document.getElementById('name').value;
            if (!name) { setError('valName', true, "Name is required"); isValid = false; }
            else setError('valName', false);

            // 2. Age Range (10-50)
            const age = parseInt(document.getElementById('age').value);
            if (isNaN(age) || age < 10 || age > 50) { setError('valAge', true, "Age must be between 10 and 50"); isValid = false; }
            else setError('valAge', false);

            // 3. Email Regex
            const email = document.getElementById('email').value;
            const emailRegex = /^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$/;
            if (!emailRegex.test(email)) { setError('valEmail', true, "Invalid email format"); isValid = false; }
            else setError('valEmail', false);

            // 4. Password Required
            const pass = document.getElementById('pass').value;
            if (!pass) { setError('valPass', true, "Password is required"); isValid = false; }
            else setError('valPass', false);

            // 5. Compare Password
            const cf_pass = document.getElementById('cf_pass').value;
            if (cf_pass !== pass || !cf_pass) { setError('valCompare', true, "Passwords do not match"); isValid = false; }
            else setError('valCompare', false);

            // Summary Logic
            const summary = document.getElementById('summary');
            const summaryList = document.getElementById('summaryList');
            summaryList.innerHTML = '';

            if (!isValid) {
                summary.style.display = 'block';
                errors.forEach(err => {
                    const li = document.createElement('li');
                    li.innerHTML = `<i class="fa-solid fa-xmark"></i> ${err}`;
                    summaryList.appendChild(li);
                });

                // Shake animation
                const card = document.querySelector('.card');
                card.animate([
                    { transform: 'translateX(0)' },
                    { transform: 'translateX(-6px)' },
                    { transform: 'translateX(6px)' },
                    { transform: 'translateX(0)' }
                ], { duration: 300 });

            } else {
                summary.style.display = 'none';
                const btn = document.querySelector('.btn-submit');
                btn.innerHTML = 'Account Created! <i class="fa-solid fa-check"></i>';
                btn.style.background = 'var(--success)';
            }

            return false;
        }
    </script>
</body>
</html>