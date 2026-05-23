xquery version "3.1";

(: Interogare 6: Gaseste camerele de tip 'dubla' disponibile, cu pretul sub 300 RON, ordonate crescator dupa pret :)
declare namespace hotel="http://127.0.0.1/hotel";

for $camera in doc("hotel.xml")/hotel/camere/camera
where $camera/@tip = "dubla" 
  and $camera/@disponibila = "da" 
  and xs:decimal($camera/pret) < 300
order by xs:decimal($camera/pret) ascending
return 
  <camera_disponibila numar="{$camera/numar}">
    <pret>{$camera/pret/text()}</pret>
    <suprafata>{$camera/suprafata/text()}</suprafata>
    <vedere>{$camera/vedere/text()}</vedere>
  </camera_disponibila>
