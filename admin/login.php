<?php
include '../conn/connect.php';
//Inicia a verificação do login.
if ($_POST) {
    $login = $_POST['login'];
    $senha = $_POST['senha'];
    // echo base64_encode();
    $loginresult = $conn->query("SELECT * FROM usuarios WHERE login = '$login' AND senha = md5('$senha')");
    $rowLogin = $loginresult->fetch_assoc();
    // var_dump($rowLogin);
    // die();
    $numRow = $loginresult->num_rows;
    if (!isset($_SESSION)) {
        $sessionAntiga = session_name('chulettaaa');
        $session_name_new = session_name();
        session_start();
    }
    if ($numRow > 0) {
        $_SESSION['login_usuario'] = $login;
        $_SESSION['nivel_usuario'] = $rowLogin['nivel'];
        $_SESSION['nome_da_sessao'] = session_name();
        if ($rowLogin['nivel'] == 'sup') {
            echo "<script>
            var login = '" . $login . "';
            alert('Seja bem-vindo ' + login + '!');
            window.location.href = 'index.php';
        </script>";
        } else {
            echo "<script>
        alert('Erro ao tentar logar. Faça o login novamente.');
        window.location.href = 'login.php';
    </script>";
        }
    }
}

?>
<!DOCTYPE html>
<html lang="pt-BR">

<head>
    <meta charset="UTF-8">
    <meta http-equiv="refresh" content="30;URL=../index.php">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
<<<<<<< HEAD
    <link rel="stylesheet" href="../css/bootstrap.min.css">
=======
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css">
>>>>>>> a754c10b7015580679f0efb35d71ab6cfaaf9ac3
    <script src="https://kit.fontawesome.com/2495680ceb.js" crossorigin="anonymous"></script>
    <!-- Link para CSS específico -->
    <link rel="stylesheet" href="../css/estilo.css" type="text/css">

    <title>Chuleta Quente - Login</title>
</head>

<body>
    <main class="container">
        <section>
            <article>
                <div class="row">
                    <div class="col-xs-12 col-sm-6 col-sm-offset-3 col-md-4 col-md-offset-4">
                        <h1 class="breadcrumb text-info text-center">Faça seu login</h1>
                        <div class="thumbnail">
                            <p class="text-info text-center" role="alert">
                                <i class="fas fa-users fa-10x"></i>
                            </p>
                            <br>
                            <div class="alert alert-info" role="alert">
                                <form action="login.php" name="form_login" id="form_login" method="POST" enctype="multipart/form-data">
                                    <label for="login_usuario">Login:</label>
                                    <p class="input-group">
                                        <span class="input-group-addon">
                                            <span class="glyphicon glyphicon-user text-info" aria-hidden="true"></span>
                                        </span>
                                        <input type="text" name="login" id="login" class="form-control" autofocus required autocomplete="off" placeholder="Digite seu login.">
                                    </p>
                                    <label for="senha">Senha:</label>
                                    <p class="input-group">
                                        <span class="input-group-addon">
<<<<<<< HEAD
                                            <span class="glyphicon glyphicon-qrcode text-info" aria-hidden="true"></span>
=======
                                            <span class="glyphicon glyphicon-lock text-info" aria-hidden="true"></span>
>>>>>>> a754c10b7015580679f0efb35d71ab6cfaaf9ac3
                                        </span>
                                        <input type="password" name="senha" id="senha" class="form-control" required autocomplete="off" placeholder="Digite sua senha.">
                                    </p>
                                    <p class="text-right">
                                        <input type="submit" value="Entrar" class="btn btn-primary">
                                    </p>
                                </form>
<<<<<<< HEAD
=======

                                <br>
>>>>>>> a754c10b7015580679f0efb35d71ab6cfaaf9ac3
                                <p class="text-center">
                                    <small>
                                        <br>
                                        Caso não faça uma escolha em 30 segundos será redirecionado automaticamente para página inicial.
                                    </small>
                                </p>
                            </div><!-- fecha alert -->
                        </div><!-- fecha thumbnail -->
                    </div><!-- fecha dimensionamento -->
                </div><!-- fecha row -->
            </article>
        </section>
    </main>


    <!-- Link arquivos Bootstrap js -->
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
    <script src="../js/bootstrap.min.js"></script>
</body>

</html>