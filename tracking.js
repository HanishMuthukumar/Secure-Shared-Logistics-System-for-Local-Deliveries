function trackPackage() {

    const params =
        new URLSearchParams(window.location.search);

    const trackingId =
        params.get("id");

    if(trackingId){

        document.getElementById("trackingId").value =
            trackingId;

        document.getElementById("showId").innerText =
            trackingId;

        document.getElementById("result").style.display =
            "block";
    }
}

window.onload = trackPackage;