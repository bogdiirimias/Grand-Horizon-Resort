xquery version "3.1";

(: Interogare 9: Afiseaza numele, prenumele, telefonul si numarul camerei pentru clientii care au rezervat camere de tip 'apartament' :)
declare namespace hotel="http://127.0.0.1/hotel";

for $rez in doc("hotel.xml")/hotel/rezervari/rezervare
let $cam_id := $rez/camera_rezervata/text()
let $camera := doc("hotel.xml")/hotel/camere/camera[@id = $cam_id]
where $camera/@tip = "apartament"
return
  <client_apartament rezervare="{$rez/@id}">
    <nume>{$rez/client/nume/text()}</nume>
    <prenume>{$rez/client/prenume/text()}</prenume>
    <telefon>{$rez/client/telefon/text()}</telefon>
    <numar_camera>{$camera/numar/text()}</numar_camera>
    <data_checkin>{$rez/data_checkin/text()}</data_checkin>
  </client_apartament>
