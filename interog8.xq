xquery version "3.1";

(: Interogare 8: Identifica camera cu suprafata minima dintre cele care sunt in prezent disponibile :)
declare namespace hotel="http://127.0.0.1/hotel";

let $camere_disponibile := doc("hotel.xml")/hotel/camere/camera[@disponibila = "da"]
let $min_suprafata := min($camere_disponibile/suprafata)
for $c in $camere_disponibile
where xs:integer($c/suprafata) = xs:integer($min_suprafata)
return
  <camera_minima numar="{$c/numar}" tip="{$c/@tip}">
    <suprafata>{$c/suprafata/text()}</suprafata>
    <pret>{$c/pret/text()}</pret>
    <vedere>{$c/vedere/text()}</vedere>
  </camera_minima>
