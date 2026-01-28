<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Financial Banking - Welcome</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            min-height: 100vh;             
            display: flex;
            flex-direction: column;       
        }
        main {
            flex: 1;                      
        }
    </style>
</head>
<body class="bg-dark text-light">


    <main class="container text-center mt-5">
        <h1 class="fw-bold">Welcome to Financial Banking System</h1>
        <p class="text-secondary">Securely manage your accounts and transactions</p>


        <div class="row justify-content-center g-4 mt-4">
            <div class="col-md-4">
                <div class="card bg-secondary text-light text-center">
                    <div class="card-body">
                        <h5 class="card-title">Register</h5>
                        <form action="register1" method="get">
                            <button type="submit" class="btn btn-light">Register</button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card bg-secondary text-light text-center">
                    <div class="card-body">
                        <h5 class="card-title">Already Registered?</h5>
                         
                        <form action="login1" method="get">
                            <button type="submit" class="btn btn-dark">Login</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <footer class="bg-black text-secondary text-center py-3">
        <small>© 2026 Financial Banking System</small>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
