xquery version "3.1";

(: Interogare 7: Afiseaza rezervările efectuate de persoane de sex feminin, cu varsta sub 30 de ani :)
declare namespace hotel="http://127.0.0.1/hotel";

for $rez in doc("hotel.xml")/hotel/rezervari/rezervare
where $rez/client/@sex = "F" 
  and xs:integer($rez/client/@varsta) < 30
order by $rez/data_checkin ascending
return
  <rezervare_clienta id="{$rez/@id}">
    <client>
      <nume>{$rez/client/nume/text()}</nume>
      <prenume>{$rez/client/prenume/text()}</prenume>
      <varsta>{$rez/client/@varsta/data()}</varsta>
    </client>
    <camera>{$rez/camera_rezervata/text()}</camera>
    <data_checkin>{$rez/data_checkin/text()}</data_checkin>
    <nopti>{$rez/nopti/text()}</nopti>
  </rezervare_clienta>
