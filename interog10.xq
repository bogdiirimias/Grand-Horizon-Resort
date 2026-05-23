xquery version "3.1";

(: Interogare 10: Calculeaza numarul total de rezervari inregistrate in baza de date a hotelului :)
declare namespace hotel="http://127.0.0.1/hotel";

let $rezervari := doc("hotel.xml")/hotel/rezervari/rezervare
let $nr_total := count($rezervari)
return
  <statistica_rezervari>
    <total_rezervari>{$nr_total}</total_rezervari>
    <generat_la>{current-dateTime()}</generat_la>
  </statistica_rezervari>
