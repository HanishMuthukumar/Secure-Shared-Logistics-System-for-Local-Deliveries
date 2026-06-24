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

    document.querySelector("form").addEventListener("submit", function(event) {

        event.preventDefault();

        const regId = document.getElementById("regId").value;
        const sender = document.getElementById("senderName").value;
        const receiver = document.getElementById("receiverName").value;

        alert(
            "✓ Booking Successful!\n\n" +
            "Registration ID: " + regId + "\n" +
            "Sender: " + sender + "\n" +
            "Receiver: " + receiver + "\n\n" +
            "Please save your Registration ID for tracking."
        );

        this.reset();

        document.getElementById("regId").value =
            generateRegistrationID();
    });
};