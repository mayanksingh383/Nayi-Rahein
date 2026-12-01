
function init() {
    var mapElement = document.getElementById('map');
    if (!mapElement || typeof google === 'undefined' || !google.maps) {
        return;
    }
    var myLatlng = new google.maps.LatLng(28.4398, 77.3178);
    var mapOptions = {
        zoom: 13,
        center: myLatlng,
        scrollwheel: false
    };
    var map = new google.maps.Map(mapElement, mapOptions);
    new google.maps.Marker({
        position: myLatlng,
        map: map,
        title: 'Nayi Rahein NGO - Sector 46, Faridabad'
    });
}
if (typeof google !== 'undefined' && google.maps && google.maps.event) {
    google.maps.event.addDomListener(window, 'load', init);
}