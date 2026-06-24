function generateRegistrationID() {
    const today = new Date();

    const datePart =
        today.getFullYear() +
        String(today.getMonth() + 1).padStart(2, "0") +
        String(today.getDate()).padStart(2, "0");

    const randomPart =
        Math.floor(1000 + Math.random() * 9000);

    return "REG" + datePart + randomPart;
}

window.onload = function () {
    document.getElementById("regId").value =
        generateRegistrationID();
};