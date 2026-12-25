#!/usr/bin/env python3
"""The plan for the proposed chapter on the private airlines."""
import os
from docx import Document
from docx.shared import Pt, Inches, RGBColor
from docx.oxml.ns import qn
from docx.oxml import OxmlElement
H = os.path.dirname(os.path.abspath(__file__))
d = Document(); st = d.styles["Normal"]; st.font.name = "Georgia"; st.font.size = Pt(10.5); st.paragraph_format.space_after = Pt(6)
for s in d.sections: s.left_margin = s.right_margin = Inches(1); s.top_margin = s.bottom_margin = Inches(.9)
for n in ("Heading 1", "Heading 2", "Title"):
    x = d.styles[n]; x.font.name = "Georgia"; x.font.color.rgb = RGBColor(0, 0, 0); rf = x.element.rPr.rFonts
    for a in list(rf.attrib): del rf.attrib[a]
    rf.set(qn("w:ascii"), "Georgia"); rf.set(qn("w:hAnsi"), "Georgia")
d.styles["Title"].font.size = Pt(20)
P = lambda t: d.add_paragraph(t)
def B(t): d.add_paragraph(t, style="List Bullet").paragraph_format.space_after = Pt(3)
def L(k, t):
    p = d.add_paragraph(); p.add_run(k + ". ").bold = True; p.add_run(t); p.paragraph_format.space_after = Pt(4)
def T(head, rows, w):
    t = d.add_table(rows=1, cols=len(head)); t.style = "Table Grid"; t.autofit = False
    for c, h in zip(t.columns, w): c.width = Inches(h)
    for c, h in zip(t.rows[0].cells, head): c.text = ""; c.paragraphs[0].add_run(h).bold = True
    t.rows[0]._tr.get_or_add_trPr().append(OxmlElement("w:tblHeader"))
    for r in rows:
        for c, v in zip(t.add_row().cells, r): c.text = v
    for r in t.rows:
        r._tr.get_or_add_trPr().append(OxmlElement("w:cantSplit"))
        for c, h in zip(r.cells, w):
            c.width = Inches(h)
            for p in c.paragraphs:
                p.paragraph_format.space_after = Pt(1)
                for u in p.runs: u.font.size = Pt(9)
    d.add_paragraph()
d.add_heading("Plan for the new Chapter 13. The Airlines That Disappeared", 0)
d.add_heading("The question", 1)
P("Nigeria Airways died in the hands of government. The private airlines were supposed to be the cure. Why did so many of them die too, some of them within a few years, and who paid for it?")
P("The answer the chapter will test is this. Many owners ran an airline as a family business. They earned naira and owed dollars. When they were in trouble, public money came, and much of it seems to have gone to the banks and not to the aircraft. The workers were paid last, or never. This is a view to be tested in your interviews, and the chapter must change if the evidence does not support it.")
P("It should run to between 2,800 and 3,400 words. It goes between the regulator, Chapter 12, and the economics of maintenance, the present Chapter 13. The reader first sees who was watching, then why the airlines were weak, then what weakness does to an aircraft.")
d.add_heading("The story, part by part", 1)
S = [
("1. The march to the regulator", "Open on Monday 10 June 2013. About 53 workers of Chanchangi Airlines walk from the ticket counters at Lagos airport to the office of the Nigerian Civil Aviation Authority. They say they have had no pay for 36 months. The station manager says they were not sacked and the matter will be settled soon.",
 "The Eagle Online, from the News Agency of Nigeria, 11 June 2013.", "Were they ever paid? Find two or three who marched. Ask for a photograph, a payslip and the letter they carried."),
("2. The first owners", "Go back to Kano and Benin. Kabo flew from 1981 and Okada from 1983. By 1989 private airlines carried about three quarters of domestic passengers, and by 1993 Okada was credited with 32 aircraft. Then it was gone.",
 "Already in Chapter 3. Wikipedia and Historical Nigeria add details.", "Nobody credible explains why Okada stopped. One source says 1997 and another says 2002. Ask the Igbinedion family, a former pilot and a former engineer."),
("3. Seven that missed the date", "The government told airlines to raise new capital by 30 April 2007 or stop. About seven failed. Vanguard names ADC, Fresh Air, Sosoliso, Albarka, Chrome, Dasab and Space World. ADC and Sosoliso had also crashed. Others on the list closed with no famous crash.",
 "Vanguard, 29 July 2022.", "The amount of capital demanded, from the regulation itself. Which of the seven were already on the ground before the date."),
("4. The rescue", "This is the centre of the chapter. In 2010 the Central Bank set up a fund for power and airlines. About 120 billion naira went to ten airlines. Air Nigeria is listed at 35.5 billion, Aero at 20, Arik at 15, Kabo at 6.66, and IRS and Chanchangi at 3.4 each. By September 2016 only 39.5 billion had been recovered. Three of the ten had closed and Aero had stopped its flights. The head of AMCON, Ahmed Kuru, later called the fund a fraud. The airlines said that most of the money was never theirs, because old bank loans were only moved to the Bank of Industry at a lower rate.",
 "Central Bank of Nigeria. Aviation Metric, 13 September 2016 and 15 October 2018.", "The full list of who got what. The amounts I found add up to about 87 billion, so about 33 billion is not explained. Ask the Bank of Industry and the Central Bank in writing."),
("5. The case of Air Nigeria", "One airline, told closely. A bank official tells the Senate that Jimoh Ibrahim asked the bank to apply for the fund, and shows a letter of 9 July 2010. Ibrahim says he did not benefit from it. The airline closes in September 2012. In January 2016 the National Industrial Court rules that the dismissal of more than 800 workers was illegal.",
 "BusinessDay, 22 January and 23 June 2016. National Daily, 21 January 2016. Also Chapters 14 and 16.", "The judgment, suit NICN/LA/481/2012. Was it paid? Was there an appeal? Meet Livinus Olisakwe and the other four who sued. Offer Ibrahim a full reply."),
("6. Nine of thirty", "Arik and Aero under AMCON. This moves here from the present Chapter 13. The new fact is that nine years later, in February 2026, ThisDay reported that Arik was down to two aircraft in use. State control did not save it.",
 "Present Chapter 13. ThisDay, 6 February 2026.", "The Arik trial goes on. The founder and AMCON disagree on the debt and on the number of aircraft handed over, so print both."),
("7. Who was at the table", "What the airlines had in common. The spokesman of the regulator and the head of AMCON both described boards made up of husband, wife and children. The operators answer with the dollar, the price of fuel and loans at 24 to 30 percent. Set the two sides against each other and let the reader judge.",
 "Nairametrics, 26 April 2021. Aviation Metric, 2018. Arise News, 2026.", "One founder who will admit a mistake. This would be the best interview in the chapter."),
("8. The aircraft at Benin", "End at Benin airport, where the old jets of Okada were left. If they are still there, describe what you see and who remembers them. Close on a worker or an engineer who once looked after them. The last line should lead to the fuel tube that opens the next chapter.",
 "Only a social media post so far, so nothing can be printed yet.", "Your own visit and your own photographs, with leave from the airport.")]
for h, t, src, gap in S:
    d.add_heading(h, 2); L("What it tells", t); L("Source so far", src); L("What you must bring back", gap)
d.add_heading("What moves, so that nothing is repeated", 1)
T(("Now in", "What happens to it"), [
 ("Chapter 3, the private airlines", "Stays as it is, because it explains the start. The new chapter gives it one sentence and goes on."),
 ("Chapter 13, Nine of thirty", "Arik, Aero and Air Nigeria move to the new chapter. The figure of 79 aircraft out of 123 stays in the old one."),
 ("Chapter 13, The register", "The fall from 150 airlines to 28 moves. The line on the airline that must choose which bill can wait stays, as the bridge."),
 ("Chapter 14, John Nnorom", "Stays, because it is about the danger of speaking. The money dispute that follows it moves to part 5."),
 ("Chapter 16, Air Nigeria", "Keeps its place among the national carriers in two or three sentences. The end of the workers moves to part 5."),
 ("Present Chapter 13", "Loses close to half its length. The engineers you interview should fill the space, since the book says itself that they are hardly heard.")], (2, 4.5))
d.add_heading("Facts that do not agree", 1)
T(("Fact", "What the sources say", "What to do"), [
 ("How many airlines have died", "Vanguard counted 131 by 2022. Allen Onyema says more than 100. A Wikipedia list has about 130 names, some of them the same company under a new name.", "Make one list from the regulator and the company registry"),
 ("How long they lived", "From the dates in the Wikipedia list, half of those that started from 1981 lasted about four years or less.", "Do not print until the list is checked"),
 ("The size of the fund", "300 billion on the page of the Central Bank, 500 billion in most newspapers. The start is given as 2009 or 2010.", "Use the Central Bank and explain the rest"),
 ("The loan to Air Nigeria", "The bank says it was from the fund. Ibrahim said it was an ordinary loan from UBA Capital. A Senate committee was reported to have cleared him.", "Print all three. No court ruling was found"),
 ("The court award", "475.3 million naira and 309,270 dollars. One paper says for five people, but the five also sued for the others.", "Read the judgment"),
 ("Workers dismissed at Air Nigeria", "The book says more than 500. The court report says more than 800.", "Settle it from the judgment, then correct Chapter 16"),
 ("The end of Kabo and Okada", "Kabo stopped in 2016 or 2017, or before September 2016. Okada stopped in 1997 or 2002.", "Ask the families and the regulator")], (1.5, 3.4, 1.6))
d.add_heading("Rules for this chapter", 1)
for t in ["Do not say that debt causes crashes. Most of the airlines that closed never had a famous crash, and the reports do not show the link.",
 "Never call an owner a thief. Say who made the charge, where, and what the owner answered.",
 "Write to Jimoh Ibrahim, Ahmed Kuru, the founder of Arik, the Chanchangi family and the Bank of Industry before you print. Allow 21 days.",
 "Give credit too. These airlines carried most of the passengers and employed thousands of people when the national airline could not.",
 "A media lawyer must read parts 4, 5 and 6."]: B(t)
d.add_heading("Add these to your field trip", 1)
P("Entries 39 and 40 of the field guide already cover the owners and the workers. Add the following.")
for t in ["Workers of Chanchangi who marched in 2013. When was the last day you were paid? What did the regulator do after it promised to help? What became of the others?",
 "Livinus Olisakwe, Roland Ahmed, Christopher Odunukwe, Israel Awonga and Dandison Jaja, who sued Air Nigeria. Spellings differ in the press, so confirm them. How did you learn that you had lost your job? What has been paid since the judgment? Where is your pension money?",
 "The Bank of Industry and the Central Bank. Which airlines received money, how much, on what date, through which bank, and what is still owed?",
 "A banker who lent to airlines. What did you accept as security? Did you ever visit the hangar?",
 "An aircraft lessor or a fuel dealer. When did you know that an airline was about to fail? What was the first sign?",
 "Benin airport. Ask who owns the old aircraft now, and what is owed for parking them."]: B(t)
d.add_heading("What it does to the book", 1)
for t in ["The text grows by about 6 to 10 pages, because some of the chapter is moved and not new. I said 10 to 14 before, and this is a better estimate.",
 "The present Chapters 13 to 17 become 14 to 18. The references between chapters, the glossary, the notes, the contents page and the photo list all change with them.",
 "The printer needs pages in groups of eight, so the book will probably be 240 pages with a spine of 0.60 inches. The cover must be made again.",
 "One new figure is possible, a line for each airline from its first year to its last. It needs the checked list.",
 "Two photographs of old private airlines may be free to use. Your own pictures at Benin would be better."]: B(t)
d.add_heading("Is there enough to write it now?", 1)
P("There is enough for a sound draft of parts 1, 3, 4, 5 and 6 from published sources. Parts 2, 7 and 8 need your interviews. My advice is to wait and write the chapter once, after the trip, because a draft with no founder and no worker in it would read like the newspapers it came from.")
d.add_heading("Sources to open again", 1)
for t in ["theeagleonline.com.ng/chanchangi-airline-workers-protest-non-payment-of-salary-arrears", "vanguardngr.com/2022/07/how-nigeria-lost-131-airlines-to-poor-management-accidents-investigation. It has some wrong dates, so check each one.",
 "cbn.gov.ng/DFD/energy/paif.html", "aviationmetric.com/aviation-funds-pill-fails-cure", "aviationmetric.com/aviation-intervention-fund-fraudulent-says-amcon", "businessday.ng/companies/article/court-orders-jimoh-ibrahim-to-pay-ex-air-nigeria-workers-n475m-nullifies-sack",
 "nationaldailyng.com/court-orders-jimoh-ibrahim-to-pay-n475-280-492-48-to-5-ex-air-nigeria-staff", "businessday.ng/banking/article/we-gave-n35bn-aviation-loan-to-jimoh-ibrahim-uba-insists", "nairametrics.com/2021/04/26/why-airlines-fail-in-nigeria", "thisdaylive.com/2026/02/06/as-arik-air-continue-to-decline", "en.wikipedia.org/wiki/List_of_defunct_airlines_of_Nigeria"]: B(t)
d.save(H + "/Broken Wings - Private Airlines Chapter Plan.docx")
