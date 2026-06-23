function checkForm() {
    // Username validation
    var uName = document.getElementById("uName").value;
    if (!userNameOK(uName)) return false;
    // First name validation
    var fName = document.getElementById("fName").value;
    if (fName.length < 2) {
        document.getElementById("mfName").value = "Name is too short or not written";
        document.getElementById("mfName").style.display = "inline";
        return false;
    }
    else {
        document.getElementById("mfName").style.display = "none";
    }
    // Last name validation
    var lName = document.getElementById("lName").value;
    if (lName.length < 2) {
        document.getElementById("mlName").value = "Name is too short or not written";
        document.getElementById("mlName").style.display = "inline";
        return false;
    }
    else {
        document.getElementById("mlName").style.display = "none";
    }
    // Email validation
    var mail = document.getElementById("email").value;
    emailOK(mail)
    // Phone number validation
    var phone = document.getElementById("phoneNum").value;
    if (phone.length != 7) {
        document.getElementById("mPhone").value = "Phone number must be 7 digits long";
        document.getElementById("mPhone").style.display = "inline";
        return false;
    }
    else document.getElementById("mPhone").style.display = "none";
    if (isNaN(phone)) {
        document.getElementById("mPhone").value = "Phone number must contain only digits";
        document.getElementById("mPhone").style.display = "inline";
        return false;
    }
    else document.getElementById("mPhone").style.display = "none";
    // City validation
    var city = document.getElementById("city").value;
    if (city == "other") {
        msg = "Please specify your city";
        document.getElementById("mCity").value = msg;
        document.getElementById("mCity").style.display = "inline";
        msg = "";
        return false;
    }
    else document.getElementById("mCity").style.display = "none";
    // Hobbies validation
    var hobbies = document.getElementsByName("hobbies");
    var hobChecked = false;
    for (var i = 0; i < hobbies.length; i++) {
        if (hobbies[i].checked) hobChecked = true;
    }
    if (hobChecked == false) {
        document.getElementById("mHobbies").value = "Please select at least one hobby";
        document.getElementById("mHobbies").style.display = "inline";
        return false;
    }
    else document.getElementById("mHobbies").style.display = "none";
    // Password validation
    var pw = document.getElementById("pw").value;
    var pw1 = document.getElementById("rePw").value;
    if (pw.length < 6 || pw.length > 10) {
        msg = "Password must be 6-10 characters long";
        document.getElementById("mPw").value = msg;
        document.getElementById("mPw").style.display = "inline";
        return false;
    }
    else document.getElementById("mPw").style.display = "none";
    if (pw != pw1) {
        msg = "Passwords do not match";
        document.getElementById("mRePw").value = msg;
        document.getElementById("mRePw").style.display = "inline";
        msg = "";
        return false;
    }
    return true;
}
function userNameOK(name) {
    var msg = "";
    if (name.length < 6)
        msg = "Username must be at least 6 characters long";
    else if (name.length > 30)
        msg = "Username must be 6-30 characters long";
    else if (isHebrew(name))
        msg = "Username cannot contain Hebrew characters";
    else if (isQuot(name))
        msg = "Username cannot contain quotation marks";
    else if (isBadChars(name))
        msg = "Username contains invalid characters";
    if (msg != "") {
        document.getElementById("muName").value = msg;
        document.getElementById("muName").style.display = "inline";
        return false;
    }
    else {
        document.getElementById("muName").style.display = "none";
    }
    return true;
}
function emailOK(mail) {
    var msg = "";
    var atSign = mail.indexOf('@');
    var dotSign = mail.indexOf('.', atSign);
    if (mail.length < 6) {
        msg = "Email too short or doesn't exist";
    }
    else if (mail > 30) { msg = "Email must be 6-30 characters long"; }
    else if (isHebrew(mail)) { msg = "Email cannot contain Hebrew characters"; }
    else if (isQuot(mail) || isBadChars(mail)) { msg = "Email contains invalid characters"; }
    else if (atSign == -1 || atSign != mail.lastIndexOf('@')) { msg = "Email must contain exactly one @ sign"; }
    else if (dotSign == -1) { msg = "Email must contain a dot (.) after the @ sign"; }
    else if (dotSign - atSign < 2) { msg = "There must be at least two character between the @ sign and the dot (.)"; }
    else if (dotSign == mail.length - 1 || mail.indexOf(".") == 0) { msg = "Email cannot start or end with a dot (.)"; }
    else if (atSign == 0 || atSign == mail.length - 1) { msg = "Email cannot start or end with an @ sign"; }
    if (msg != "") {
        document.getElementById("mEmail").value = msg;
        document.getElementById("mEmail").style.display = "inline";
        return false;
    }
    else document.getElementById("mEmail").style.display = "none";
}
function isQuot(str) {
    var quot = "\'", quot2 = "\'";
    if (str.indexOf(quot) != -1 || str.indexOf(quot2) != -1) {
        return true;
    }
    return false;
}
function isBadChars(str) {
    var badChars = " /\\<>\"'`~!#$%^&*()-+=|{}[]:;,?<>";
    var len = badChars.length;
    var i = 0, pos, ch;
    while (i < len) {
        ch = badChars.charAt(i);
        pos = str.indexOf(ch);
        if (pos != -1) { return true; }
        i++;
    }
    return false;
}
function isHebrew(str) {
    for (var i = 0; i < str.length; i++) {
        if (str.charAt(i) >= 'א' && str.charAt(i) <= 'ת') { return true; }
    }
    return false;
}