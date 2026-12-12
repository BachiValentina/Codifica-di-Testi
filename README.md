# Codifica-di-Testi
Progetto e esercizi di Valentina Bachi, mat.675590
Codifica di Testi, a.a. 25/26

# Saxon
java -jar "SaxonHE12-5J/saxon-he-12.5.jar" -s:Farfalla_1879_10_10_Verismo.xml -xsl:stile_farfalla.xsl -o:index.html

# Xerces
java -cp "xercesImpl.jar:xercesSamples.jar" sax.Counter -v *.xml

Risultato: 
coverlessListOrganization.xml: 318 ms (55 elems, 59 attrs, 1275 spaces, 3449 chars)
coverlesslistPerson.xml: 153 ms (175 elems, 234 attrs, 2841 spaces, 10304 chars)
coverlesslistPlace.xml: 133 ms (93 elems, 101 attrs, 2499 spaces, 7737 chars)
coverlessListWork.xml: 106 ms (58 elems, 75 attrs, 968 spaces, 6694 chars)
coverlessTassonomia.xml: 117 ms (74 elems, 60 attrs, 1591 spaces, 1969 chars)
Farfalla_1877_3_5_Bibliografia.xml: 116 ms (306 elems, 776 attrs, 2175 spaces, 5594 chars)
Farfalla_1879_10_10_Verismo.xml: 126 ms (420 elems, 1232 attrs, 2683 spaces, 7833 chars)
Farfalla_1879_9_6_Emiliozola.xml: 125 ms (441 elems, 1327 attrs, 3546 spaces, 12311 chars)
