#!/usr/bin/env python3
"""The list of photographs that need permission, with page numbers read from the finished interior."""
import re, subprocess, sys, os
from docx import Document
from docx.shared import Pt, Inches, RGBColor
from docx.oxml.ns import qn
from docx.oxml import OxmlElement
HERE = os.path.dirname(os.path.abspath(__file__))
PG = subprocess.run(["pdftotext", "-layout", HERE + "/print/Broken Wings - Print Interior.pdf", "-"], capture_output=True, text=True).stdout.split("\f")
norm = lambda s: re.sub(r"[^a-z]", "", s.lower())              # letters only, so notes, quotes and line breaks do not matter
FL = [norm(p) for p in PG]
def page(a):
    k = norm(a); hit = [i for i, p in enumerate(FL) if k in p]
    if not hit: hit = [i + 1 for i in range(len(FL) - 1) if k in re.sub(r"brokenwings$|^brokenwings", "", FL[i]) + re.sub(r"^brokenwings", "", FL[i + 1])]
    if not hit: hit = [i for i, p in enumerate(FL) if k[-24:] in p]
    assert len(hit) == 1, (a, hit); return hit[0] - 11
def photopage(c):
    return page(c)
AH = "The photographer. Open the page, and use the Contact link beside the picture."
I = [  # chapter, heading in the text, last words of the paragraph, what it shows, [(label, url)], who to ask, caption, first
("Chapter 1", "The trumpet at the runway", "public money was approved for another.", "The camel and the six foot trumpet beside a West African Airways aircraft at Kano. This is the very scene in your text.", [("Northwestern University, picture DW_05752", "https://dc.library.northwestern.edu/items/f7c17fd0-ae5f-4ca7-a46d-868abdcf8236")], "Herskovits Library of African Studies, Northwestern University, africana@northwestern.edu, telephone +1 847 491 4549. The site says the picture is in copyright and that commercial use is not allowed without leave.", "The herald on his camel, with the trumpet, beside a West African Airways aircraft at Kano. Photograph by E. H. Duckworth.", 1),
("Chapter 1", "The trumpet at the runway", "public money was approved for another.", "A second choice for the same place. The herald on his camel at Kano airport, 1959, by Eliot Elisofon.", [("Smithsonian, item EEPA EECL 14184", "https://www.si.edu/object/archives/components/sova-eepa-1973-001-ref5228")], "Eliot Elisofon Photographic Archives, elisofonarchives@si.edu. Ask whether Life magazine also has a right in it.", "The herald of the Emir of Kano at the airport in 1959.", 0),
("Chapter 1", "The trumpet at the runway", "crossed the Sudan to Kano and Lagos.", "Imperial Airways DH86 aircraft at Lagos, 1936 to 1937.", [("G-ADCN at Lagos", "https://www.airhistory.net/photo/633897/G-ADCN"), ("G-ADFF at Lagos", "https://www.airhistory.net/photo/634066/G-ADFF"), ("All the Lagos Apapa pictures", "https://www.airhistory.net/location/33124/Lagos-Apapa")], "Northwestern University again, for those credited to Edward Duckworth. You can ask for these in the same letter as the camel.", "A de Havilland DH86 of Imperial Airways at Lagos in the 1930s.", 1),
("Chapter 1", "Opening of the chapter", "the airmen had saved British prestige.", "The three RAF biplanes of the 1925 flight from Cairo to Kano. I found no picture of the flight itself online, so this is a search to request.", [("RAF Museum", "https://www.rafmuseum.org.uk/research/research-enquiries/history-of-aviation-timeline/british-military-aviation/1925-2/"), ("National Archives picture library", "https://images.nationalarchives.gov.uk/")], "RAF Museum, London. Ask for No. 47 Squadron, DH9A, Squadron Leader Coningham, October and November 1925.", "The de Havilland DH9A aircraft of the flight from Cairo to Kano, 1925.", 0),
("Chapter 1", "Four governments and one airline", "whose name was Skypower.", "West African Airways aircraft at Lagos, a Bristol Freighter and a Dove.", [("Bristol Freighter VR-NAA", "https://airhistory.net/photo/634998/VR-NAA"), ("Dove VR-NIB", "https://www.airhistory.net/photo/634323/VR-NIB")], AH, "A de Havilland Dove of the West African Airways Corporation at Lagos.", 1),
("Chapter 2", "Opening of the chapter", "It had taken eleven years to get it there.", "The VC10 that was lost at Lagos in November 1969, 5N-ABD, at London the same year.", [("5N-ABD at Heathrow", "https://www.airhistory.net/photo/782321/5N-ABD"), ("The vc10.net page", "https://www.vc10.net/History/nigeria_airways_and_the_vc10.html"), ("Before Nigeria bought it, as G-ARVA", "https://commons.wikimedia.org/wiki/File:Vickers_VC-10_BOAC_G-ARVA_0465945.jpg")], "The photographer named on each page. The G-ARVA picture is by Frederic Renaud.", "The VC10 of Nigeria Airways that crashed at Lagos on 20 November 1969.", 1),
("Chapter 2", "The elephant changes hands", "were flown on behalf of the Nigerian company.", "Passengers at Kano airport in 1961, by Harrison Forman.", [("University of Wisconsin-Milwaukee", "https://collections.lib.uwm.edu/digital/collection/agsafrica/id/8323")], "American Geographical Society Library, University of Wisconsin-Milwaukee.", "Passengers at Kano airport in 1961.", 0),
("Chapter 3", "Flight 470", "Five were hurt, among them Ogunderu.", "The hijack at Niamey, October 1993. I did not find the picture itself on an agency site.", [("Legit.ng, which prints one credited to Getty Images", "https://www.legit.ng/nigeria/1668330-why-4-young-nigerians-hijacked-lagos-abuja-flight-1993")], "Getty Images and AP. Search 25 October 1993, Niamey, Nigeria Airways.", "The Airbus on the ground at Niamey in October 1993.", 0),
("Chapter 5", "The aircraft", "Wing Commanders J. P. Alabesunu and A. S. Mamadi.", "The actual Hercules lost at Ejigbo, NAF 911, in earlier years. It should replace the general C-130 picture now on that page.", [("NAF 911 in 1985", "https://www.airhistory.net/photo/590703/NAF911"), ("NAF 911 in August 1989", "https://mail.aviation-safety.net/photos/2384/Lockheed-C-130H-Hercules%20-NAF911")], "Harry Prins Collection for the first, through the Contact link. Werner Fischdick for the second.", "NAF 911, the Hercules that was lost at Ejigbo in 1992.", 1),
("Chapter 5", "The aircraft", "compared the noise of the impact to an earthquake.", "The swamp at Ejigbo, September 1992. I found no picture online whose owner is named.", [("Archivi.ng, scanned Nigerian newspapers", "https://archivi.ng/")], "The picture desks of Vanguard, The Guardian and Punch, and Newswatch if its files survive. Ask for 27 to 30 September 1992.", "The swamp at Ejigbo after the crash of 26 September 1992.", 1),
("Chapter 6", "The best in the country", "six of its citizens were on board.", "The Boeing 727 lost near Ejirin, 5N-BBG of ADC Airlines, at Shannon in July 1995.", [("Aviation Safety Network, photo 497", "https://aviation-safety.net/photo/497/Boeing-727-231-5N-BBG")], "Joachim Bongers, through the Aviation Safety Network.", "The Boeing 727 of ADC Airlines, 5N-BBG, sixteen months before the crash.", 1),
("Chapter 7", "The borrowed engine", "had run on it for about ten hours.", "The EAS One-Eleven 5N-ESF, before the crash.", [("Record with a 1997 picture by Werner Fischdick", "https://asn.flightsafety.org/asndb/323061"), ("In Romania, by Tim Rees", "https://commons.wikimedia.org/wiki/File:British_Aerospace_BAC-111-525FT_One-Eleven,_Tarom_AN1046383.jpg")], "Werner Fischdick, or Tim Rees.", "The BAC 1-11 that crashed at Kano in 2002, photographed in earlier years.", 1),
("Chapter 7", "The takeoff", "Two teachers and two children under ten were killed there all the same.", "The wing of the aircraft on the roof of a house in Kano, 4 May 2002.", [("CNN, 4 May 2002", "https://www.cnn.com/2002/WORLD/africa/05/04/nigeria.plane/index.html")], "CNN does not make the owner clear. Ask AP, Reuters and AFP for Kano, 4 May 2002.", "The wing of the EAS aircraft on the roof of a house in Kano.", 1),
("Chapter 8", "Opening of the chapter", "and he acknowledged.", "The actual Bellview Boeing 737 lost at Lisa, 5N-BFN, in the United States in March 2003. It would replace the sister aircraft now on that page.", [("JetPhotos 5652857", "https://www.jetphotos.com/photo/5652857")], "The photographer named on the page.", "The Boeing 737 of Bellview Airlines, 5N-BFN, that was lost at Lisa.", 1),
("Chapter 8", "The search", "had placed them in the wrong part of the country.", "The crowd round the pit at Lisa on 23 October 2005.", [("Getty Images", "https://www.gettyimages.com/editorial-images/news/event/nigerian-plane-crash-kills-all-117-passengers-north-of-lagos/55921290")], "Getty Images. This is a paid licence. Ask for a book, one edition, inside page, black and white.", "People gather at the crater at Lisa on 23 October 2005.", 0),
("Chapter 8", "The culvert", "all three children of Daniel Ilabor, a boy and two girls.", "Ify Ilabor at the wreck of the Sosoliso jet, Port Harcourt, December 2005, by George Osodi for AP.", [("Alamy. Type 541883386 or 541883417 in the search box", "https://www.alamy.com/")], "Alamy or AP. This is a paid licence. It shows a bereaved mother, so I would also ask the family.", "Ify Ilabor at the wreck in which three children of the family died.", 1),
("Chapter 9", "The tail", "had run to the wreck and dragged them clear.", "A man looks through the wreck of ADC flight 053 near Abuja, 29 October 2006, by Sunday Aghaeze for AP.", [("AP Newsroom. Search Abuja, October 2006, Aghaeze", "https://newsroom.ap.org/")], "The Associated Press. Paid licence.", "A man in the wreck of flight 053 near Abuja, 29 October 2006.", 0),
("Chapter 10", "Iju Ishaga", "and the report confirmed six deaths on the ground.", "The street at Iju Ishaga on 3 and 4 June 2012.", [("Getty Images", "https://www.gettyimages.com.au/photos/iju-ishaga")], "Getty Images, for AFP. Paid licence. Choose one without victims.", "Iju Ishaga after the crash of 3 June 2012.", 0),
("Chapter 10", "Opening of the chapter", "It was the fourth", "The actual Dana MD-83, when it flew in America as N944AS.", [("Wikimedia Commons, by JetPix", "https://commons.wikimedia.org/wiki/File:McDonnell_Douglas_MD-83_(DC-9-83),_Alaska_Airlines_AN0205159.jpg")], "The photographer, JetPix. The free licence on it is awkward for a printed book, so ask for simple leave.", "The aircraft of flight 992 in its earlier life with Alaska Airlines.", 0),
("Chapter 11", "The swamp", "The navy sent sonar.", "The recovery at Igbokoda, October 2026.", [("Legit.ng, picture credited to the air force", "https://www.legit.ng/nigeria/1734604-everything-nigerian-aircraft-crashed-ondo-swamp-killing-32/")], "The Directorate of Public Relations and Information, Nigerian Air Force Headquarters, Abuja.", "Recovery work in the swamp at Igbokoda, October 2026.", 1),
("Chapter 12", "The funeral flight", "on its way home for burial.", "The Embraer of Associated Airlines, 5N-BJY, at Benin City in January 2008.", [("Wikimedia Commons, by Kenneth Iwelumo", "https://commons.wikimedia.org/wiki/File:Associated_Aviation_EMB-120.jpg")], "Kenneth Iwelumo. The free licence on it is awkward for a printed book, so ask for simple leave.", "The aircraft of the funeral flight, 5N-BJY, at Benin City in 2008.", 1),
("Chapter 16", "Farnborough", "or deciding who runs it.", "Hadi Sirika unveils Nigeria Air at Farnborough, 18 July 2018.", [("AirlineGeeks", "https://airlinegeeks.com/2018/07/18/africas-largest-nation-announces-new-national-carrier-nigeria-air")], "AirlineGeeks, for the picture by John Flett.", "The unveiling of Nigeria Air at Farnborough on 18 July 2018.", 1),
("Chapter 16", "Farnborough", "within its own rights to promote development.", "The Ethiopian Boeing 737 in the colours of Nigeria Air at Abuja, 26 May 2023.", [("ThisDay, 27 May 2023", "https://www.thisdaylive.com/2023/05/27/nigeria-air-aircraft-finally-lands-in-abuja/")], "The picture desk of ThisDay, the News Agency of Nigeria, or the Federal Ministry of Aviation.", "The aircraft of Ethiopian Airlines in the colours of Nigeria Air at Abuja on 26 May 2023.", 1),
]
d = Document(); st = d.styles["Normal"]; st.font.name = "Georgia"; st.font.size = Pt(10.5); st.paragraph_format.space_after = Pt(4)
for s in d.sections: s.left_margin = s.right_margin = Inches(1); s.top_margin = s.bottom_margin = Inches(.9)
for n in ("Heading 1", "Heading 2", "Title"):
    d.styles[n].font.name = "Georgia"; d.styles[n].font.color.rgb = RGBColor(0, 0, 0); rf = d.styles[n].element.rPr.rFonts
    for a in list(rf.attrib): del rf.attrib[a]
    rf.set(qn("w:ascii"), "Georgia"); rf.set(qn("w:hAnsi"), "Georgia")
def link(p, text, url):
    h = OxmlElement("w:hyperlink"); h.set(qn("r:id"), p.part.relate_to(url, "http://schemas.openxmlformats.org/officeDocument/2006/relationships/hyperlink", is_external=True))
    r = p.add_run(text); r.font.color.rgb = RGBColor(0x1F, 0x4E, 0x99); r.font.underline = True; h.append(r._r); p._p.append(h)
def line(k, v, keep=True):
    p = d.add_paragraph(); p.paragraph_format.left_indent = Inches(1.05); p.paragraph_format.first_line_indent = Inches(-1.05); p.paragraph_format.tab_stops.add_tab_stop(Inches(1.05)); p.paragraph_format.keep_with_next = keep; p.paragraph_format.space_after = Pt(2)
    p.add_run(k + "\t").bold = True
    if v: p.add_run(v)
    return p
d.add_heading("Broken Wings. Photographs that need permission", 0)
d.add_paragraph("Page numbers are the printed numbers in the Print Interior file of this edition. They will move a little each time a photograph is added. The words in quotation marks are the end of the paragraph that the photograph follows, so you can always find the place by searching for them.")
d.add_paragraph("Entries marked Ask first show the actual aircraft or the actual event, and add most to the book.")
last = None; rows = []
for n, (ch, hd, end, what, urls, who, cap, first) in enumerate(I, 1):
    pg = page(end); rows.append((n, ch, pg, first))
    if ch != last: d.add_heading(ch, 1); last = ch
    p = d.add_paragraph(); p.paragraph_format.space_before = Pt(8); p.paragraph_format.keep_with_next = True
    p.add_run(f"{n}. {what}").bold = True
    if first: p.add_run("  Ask first.").italic = True
    line("Page", f"{pg}")
    q = line("Place", hd + (". After the paragraph that ends " if "fourth" not in end and "sonar" not in end else ". After the paragraph that contains ")); q.add_run("\u201c" + end + "\u201d")
    q = line("Website", "")
    for i, (l, u) in enumerate(urls):
        if i: q.add_run("; ")
        link(q, l, u)
    line("Ask", who); line("Caption", cap, False)
d.add_page_break(); d.add_heading("A letter you can send", 1)
for t in ["Dear [name],", "I am the author of Broken Wings, A History of Aviation Crises in Nigeria, a work of nonfiction to be published in [month and year]. I would like to print the following photograph, of which I understand you are the owner.",
          "Photograph: [title, number and web address]", "It would appear on one inside page, in black and white, no larger than half a page, in the printed book and its electronic edition, in English, for sale throughout the world. The first printing will be [number] copies.",
          "Please tell me whether you agree, what fee you ask if any, and the exact credit line you want beside the picture. If you are not the owner, I would be grateful to know who is. If you agree, could you also send the largest copy you have, at least 1,400 pixels wide?", "Yours sincerely,", "Miebara Rommel"]: d.add_paragraph(t)
d.add_paragraph("Keep every reply. A printed or saved email that says yes is your proof. Silence is not permission.").runs[0].bold = True
d.add_heading("Photographs already in the book", 1)
d.add_paragraph("These need no further leave. The credit beside each one must stay, because the Creative Commons pictures may be used only if the photographer and the licence are named.")
import glob
rx = re.compile(r'!\[(.*)\]\(figures/photos/\S+ "(.*)"\)'); t = d.add_table(rows=1, cols=3); t.style = "Light Grid Accent 1"
for c, x in zip(t.rows[0].cells, ("Page", "Picture", "Owner and terms")): c.text = x
for f in sorted(glob.glob(HERE + "/manuscript-accessible/part-*/*.md")):
    for m in rx.finditer(open(f, encoding="utf-8").read()):
        c = t.add_row().cells; c[0].text = str(page(m[1])); c[1].text = m[1]; c[2].text = m[2]
t.autofit = False
for c, w in zip(t.columns, (.6, 3.7, 2.2)): c.width = Inches(w)
for r in t.rows:
    r._tr.get_or_add_trPr().append(OxmlElement("w:cantSplit"))
    for c, w in zip(r.cells, (.6, 3.7, 2.2)):
        c.width = Inches(w)
        for p in c.paragraphs:
            p.paragraph_format.space_after = Pt(1)
            for u in p.runs: u.font.size = Pt(9)
p = d.add_paragraph(); p.paragraph_format.space_before = Pt(8)
p.add_run("Four of them come from accident reports of the Accident Investigation Bureau, now the Nigerian Safety Investigation Bureau. The reports invite readers to copy them if the bureau is named. It is still wise to send the bureau a short letter that says you have done so. Address: Safety House, Nnamdi Azikiwe International Airport, P.M.B. 7009, Garki, Abuja. Check the address at nsib.gov.ng before you post it.")
d.save(HERE + "/Broken Wings - Photo Permissions.docx"); print(rows)
