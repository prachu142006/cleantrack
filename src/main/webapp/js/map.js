function getLocation() {
    if (!navigator.geolocation) {
        alert('Geolocation is not supported by this browser.');
        return;
    }

    navigator.geolocation.getCurrentPosition(
        function(position) {
            document.getElementById('latitude').value = position.coords.latitude;
            document.getElementById('longitude').value = position.coords.longitude;
        },
        function(error) {
            alert('Unable to retrieve location: ' + error.message);
        },
        { enableHighAccuracy: true }
    );
}

function initMap(markers) {
    var center = { lat: 20.5937, lng: 78.9629 };
    if (markers && markers.length > 0) {
        var firstLat = parseFloat(markers[0].lat);
        var firstLng = parseFloat(markers[0].lng);
        if (!isNaN(firstLat) && !isNaN(firstLng)) center = { lat: firstLat, lng: firstLng };
    }

    var map = new google.maps.Map(document.getElementById('map'), {
        zoom: 11,
        center: center,
    });

    if (!markers || markers.length === 0) return;

    markers.forEach(function(m) {
        var lat = parseFloat(m.lat);
        var lng = parseFloat(m.lng);
        if (isNaN(lat) || isNaN(lng)) return;

        var marker = new google.maps.Marker({
            position: { lat: lat, lng: lng },
            map: map,
            title: m.loc || 'Unknown location',
        });

        var infoContent = '<b>' + escapeHtml(m.loc) + '</b><br/>' +
                          escapeHtml(m.desc) + '<br/><small>Priority: ' + escapeHtml(m.pri) + '</small>';

        var infowindow = new google.maps.InfoWindow({ content: infoContent });
        marker.addListener('click', function() {
            infowindow.open(map, marker);
        });
    });
}

function escapeHtml(text) {
    if (!text) return '';
    return text.replace(/&/g, '&amp;')
               .replace(/</g, '&lt;')
               .replace(/>/g, '&gt;')
               .replace(/"/g, '&quot;')
               .replace(/'/g, '&#039;');
}
