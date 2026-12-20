const signupForm = document.querySelector('.signup-form');

if (signupForm) {
    const userLogin = document.querySelector('#user_login');
    const userPass = document.querySelector('#user_pass');
    const userName = document.querySelector('#user_name');
    const userTel = document.querySelector('#user_tel');
    const userMail = document.querySelector('#user_mail');

    signupForm.addEventListener('submit', function(event) {
        event.preventDefault();
        if (userLogin.value && userPass.value && userName.value && userTel.value && userMail.value) {
            alert(`Регистрация прошла успешно, ${userName.value}!`);
            let clientData = {
                "Логин": userLogin.value,
                "Пароль": userPass.value,
                "ФИО": userName.value,
                "Телефон": userTel.value,
                "Почта": userMail.value
            };
            console.log(clientData);
        }
    });
}

const signinForm = document.querySelector('.signin-form');

if (signinForm) {
    const authLogin = document.querySelector('#auth_login');
    const authPass = document.querySelector('#auth_pass');

    signinForm.addEventListener('submit', function(event) {
        event.preventDefault();
        if (authLogin.value && authPass.value) {
            alert(`Добро пожаловать, ${authLogin.value}!`);
            console.log({ "Логин": authLogin.value, "Пароль": authPass.value });
        }
    });
}
