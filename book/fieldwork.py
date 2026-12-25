#!/usr/bin/env python3
"""The interview and data guide for the field work. Page numbers are read from the finished interior."""
import re, subprocess, os
from docx import Document
from docx.shared import Pt, Inches, RGBColor
from docx.oxml.ns import qn
from docx.oxml import OxmlElement
HERE = os.path.dirname(os.path.abspath(__file__))
PG = subprocess.run(["pdftotext", "-layout", HERE + "/print/Broken Wings - Print Interior.pdf", "-"], capture_output=True, text=True).stdout.split("\f")
norm = lambda s: re.sub(r"[^a-z]", "", s.lower())
FL = [norm(p) for p in PG]
def page(a):
    k = norm(a); hit = [i for i, p in enumerate(FL) if k in p]
    if not hit: hit = [i for i, p in enumerate(FL) if k[:22] in p or k[-22:] in p][:1]
    if not hit: raise SystemExit("not on any page: " + a)
    return hit[0] - 11
# (part, who, first?, how to reach and what I know, the gap, words on the page, questions)
P = [
("Families and survivors", "The widows and children of the Ejigbo officers. Folake Lasisi, Risikat Mukoro, Adebukunola Oshodi, and the four who went to the Oputa commission, Hadizar Pindar, Doshima Adaa, Franca Odache and Nwano Eze-Ukagha", 1, "Ask the widows association, the Nigerian Legion and the Command and Staff College at Jaji, which holds a memorial. Folake Lasisi spoke in public in January 2024.", "The report they were promised in 2001 was never given to them. The book has their petition but hardly their voices.", "given our entitlements after 31", [
 "Tell me about your husband. What did he like, and what was he hoping to become?",
 "When did you last speak to him, and what did he say about the journey?",
 "Who told you about the crash, and at what hour? What did they say?",
 "Did anybody ever tell you that some of the men were alive after the crash? Who said it, and how did they know?",
 "What exactly was promised at the graveside? What did you sign on 19 September 2001, and do you have a copy?",
 "What have you received since then, with the dates and the amounts?",
 "Were you put out of your quarters? How long after the burial?",
 "Were you ever told that remarriage would cost you your benefits? Was that in writing?",
 "Has anybody in uniform ever offered to show you the report?",
 "What would you want the book to say that nobody has written?"]),
("Families and survivors", "The families of the pilgrims lost at Jeddah in July 1991", 1, "Start in Sokoto. Ask the state pilgrims agency, the emirate council, the mosques and the older staff of the former Nigeria Airways office. Take a Hausa speaker who is trusted there.", "247 pilgrims died and not one is named in the book. The official report made no attempt to identify them. If you can bring back even twenty names, that will be new.", "I have not been able to name one of them", [
 "Who did you lose? Please give me the full name, the age, the town and the work they did.",
 "How was the money for the pilgrimage raised?",
 "How did you hear? Did anybody from the government or the airline come to the house?",
 "Were you told where they were buried? Has anybody from the family visited the grave?",
 "Did you receive any payment? From whom, how much and when?",
 "Did you know that the aircraft was Canadian and not from Nigeria Airways?",
 "Do you have a photograph, a passport copy, a ticket or a letter that you would let me copy?",
 "Who else in this area lost somebody on that aircraft?"]),
("Families and survivors", "Paul Okwulehie, chairman of the Dana families, Safer Skies Nigeria", 1, "Through Safer Skies Nigeria. The last public statement I found was from 2021.", "The airline said in 2013 that most families had been paid something. Families said otherwise. There is no final count.", "became chairman of the families", [
 "Tell me about Maria. What did the girls at Bwari say about her?",
 "How were you chosen as chairman, and what did it cost you?",
 "How many families were paid in full, how many in part, and how many got nothing? May I see your list?",
 "What did you want from the final report, and what was missing when it came?",
 "The report found that the first engine failed soon after Abuja. When were the families told?",
 "Were you ever shown the audits you asked for in 2016?",
 "What did the airline ask families to sign before it paid them?",
 "What has changed in Nigerian flying because of the families?"]),
("Families and survivors", "People of Iju Ishaga. Daniel Omowunmi, Chioma Ogbonnaya, James Okafor, Grace Adekunle and the woman who lives beside the memorial", 0, "Go to the street and the memorial garden. Ask at the churches and the residents association.", "The ground victims were counted as six, and some of them said they were hardly paid.", "seven families lost their homes", [
 "Where were you standing when it fell? What did you hear first?",
 "Who came to help, and how long did it take them?",
 "What did you lose? What did you claim, and what were you paid?",
 "Did anybody die here whose name is not on the memorial?",
 "Did you see people taken out alive?",
 "Who looks after the garden now, and who pays for it?",
 "The report says there was looting. What did you see?"]),
("Families and survivors", "Kechi Okwuchi and Bunmi Amusan, the two survivors of Sosoliso flight 1145", 1, "Kechi Okwuchi through her public website or agent. She spoke in December 2025. Ask her before you approach Bunmi Amusan, who has stayed private. Accept a no at once.", "All we have is what was said to other reporters. Bunmi Amusan is reported to remember everything.", "burdened of the two", [
 "How are you now?",
 "What do you wish reporters would stop asking you?",
 "Is there anything in the chapter about you that is wrong? I have brought it for you to read.",
 "What do you remember of the lounge in Abuja that morning?",
 "Did anybody in the cabin say anything before the noise?",
 "Who reached you first on the grass, and how long do you think you waited?",
 "Did an investigator ever ask for your account?",
 "Who paid for your treatment, and what did the airline or the government pay?"]),
("Families and survivors", "The 1012 Parents. Isaac Okemini, Daniel Ilabor, Ify Ilabor, Valentina Chigbo and the family of Beatrice Ofoegbu", 1, "Through Loyola Jesuit College in Abuja and the Jesuit school in Port Harcourt.", "The payment was reported as 35,000 dollars each. One body was claimed by two families and I could not find out how it ended. The court file has not been seen.", "We only got $35,000 each", [
 "Tell me about your child on an ordinary day.",
 "Where were you at 2.08 that afternoon?",
 "What did you see the fire service do?",
 "Who identified your child, and how? Only answer this if you want to.",
 "Which court was it, what was the suit number, and who was the lawyer?",
 "Who asked for the adjournments? Do you have the papers?",
 "What did you sign in return for the 35,000 dollars?",
 "When did you first see the accident report?"]),
("Families and survivors", "Survivors of ADC flight 053. Esther Jeyibo, Esther Longe, Peter Onuka and Aisha Ilyasu Kaoje", 1, "Esther Longe spoke to the press in October 2026. She may help you reach the others. Meet each one alone.", "The survivors say help took about an hour. The official times say minutes. The two Esthers remember the same moment differently.", "The survivors and the official account do not agree", [
 "What time was it when you first looked at a watch or a phone?",
 "Who reached you first? Were they farmers, firemen or police?",
 "Were other people alive? What did you hear, and for how long?",
 "When did the fire or explosion come? How do you know the time?",
 "Before takeoff, did you see or hear anything about the weather?",
 "Did an investigator take a statement from you? Did they ask about the rescue?",
 "The other survivor remembers it in another way. I will print both. Is there anything you want to add?"]),
("Families and survivors", "Survivors of the Kano crash of 2002. B. A. Adeshina, Najeeb Ibrahim and Emmanuel Ikegwuoha", 0, "Ikegwuoha was a retired brigadier general, so try the veterans offices and Jos. Find out first who is still living.", "Everything we know of the cabin comes from the report. The report does not explain why the pilots did not stop.", "Adeshina stayed in the seat", [
 "What did the takeoff feel like compared with other flights?",
 "Did you hear any change in the sound of the engines, and on which side?",
 "Did anybody from the cockpit speak to the cabin?",
 "Who were the boys who helped you? Did you ever see them again?",
 "Did the airline or its insurer pay you?"]),
("Families and survivors", "People of Gwammaja, Kano. The bereaved households, the teachers of the Islamic school, Alhaji Malamai and the family of the two boys who led the survivors down", 1, "Through the ward head. Take a Hausa speaker. Look also for M. Kabir and the other authors of the 2004 survey.", "The dead on the ground are given as 30 in one place, 35 in another and 74 in another. Nobody has settled it.", "Nobody can say for certain how many people were killed", [
 "Who died in this house or this street? Please give me names and ages.",
 "Was a list made at the mosque or by the ward head? May I see it?",
 "How did people decide who was buried in the mass graves?",
 "The president announced ten million naira. What reached this street, when, and who shared it?",
 "Did anybody from the airline or the insurance company come here?",
 "How long was it before water arrived for the fire?"]),
("Families and survivors", "The families of the Lisa and ADC 1996 dead. Esther Ekene, the family of Captain Imasuen, Uloma Jide-Afonja and Lai Are", 0, "The Imasuen family through the lawyers in the National Industrial Court case. Uloma Jide-Afonja and Lai Are repaired the memorial at Itoikin in 2021.", "The families of dead pilots are rarely asked for their side. The result of the Imasuen case is not known.", "ruled that it could hear the case", [
 "What do you think the public has got wrong about them?",
 "What did they say at home about the airline, the aircraft and the hours they worked?",
 "Do you have a logbook, a payslip or a roster that shows the hours?",
 "Did the investigators speak to you before they published?",
 "How did the court case end, and what was paid?",
 "What did your children ask, and what did you tell them?"]),
("Families and survivors", "The families of Igbokoda, October 2026, and of the King Air crashes of 2021", 1, "Wait. It is less than three months since Igbokoda. Write a short letter first and let the family choose the time. Serving widows and widowers may need leave from the air force to speak.", "The promises of a flat and 100 million naira were made in November 2026. Nobody has reported whether they were kept.", "promised a flat to each of the 25", [
 "How are you now, and who is with you?",
 "Tell me about them. What should people know?",
 "Who from the air force told you, and what did they say?",
 "What has been returned to you, and what have you been told about the recovery?",
 "What was promised, and what has arrived?",
 "Have you been told when the report will be ready, and whether you will see it?"]),
("The former workers of Nigeria Airways", "Chris Aligbe, former spokesman of the airline", 1, "Active in the press and in the campaign for the pensioners in June 2026.", "The book leans on this one witness for Air Nigeria, for Nigerian Global and for the leasing story. The claims need papers.", "Aligbe was not in the room", [
 "You wrote that Air Wing Aerospace had a capital of one pound. Do you have the company papers?",
 "Which six properties were pledged? Who signed?",
 "Who told you what was said at the last cabinet meeting of May 2003? May I speak to them?",
 "Which minister overruled the inspectors, on which aircraft and on what date?",
 "You were the spokesman. What did you say in public then that you would not say now?",
 "What did the managers and the unions do wrong, apart from the ministers?",
 "Who would disagree with your account, and why?"]),
("The former workers of Nigeria Airways", "The pensioners and their leaders. Sam Nzene, Ibekwe Festus Ezeala, Ore Salako, Ayuba Kyari, Prex Porbeni, Josephine Iwasomi, Seun Wright and, if living, Eunice Nwanosike and Godwin Jibodu", 1, "At the verification centre at Lagos airport and through the unions.", "The number still waiting is given as anything from 4,000 to more than 6,000. The dead are given as 600 to over 3,000. There is no official count.", "There is no official count", [
 "When did you join, what was your work, and what was your last salary?",
 "What did you do on the day you heard that the airline had closed?",
 "Please show me your letter of employment and your payment record. What were you owed, and what have you received, with dates?",
 "Has your union a list of members who died while they waited? Who checked it?",
 "How did you live in the years between?",
 "What did you see inside the airline that explains why it failed?",
 "In 2021 the matter was called closed. Who agreed to that, and were you asked?"]),
("The former workers of Nigeria Airways", "Former pilots, engineers and cabin crew of the airline, above all from the 1970s and 1980s, and Chinyere Kalu, former rector of the college at Zaria", 0, "The pensioners will know them. Try also the National Association of Aircraft Pilots and Engineers.", "The rise and fall of the fleet is told in the book by numbers and by one historian.", "can be told in numbers of aircraft", [
 "Which aircraft did you know best? When was it last looked after properly?",
 "Tell me of one flight that should not have left.",
 "When did parts begin to be taken from one aircraft for another? Who gave the order?",
 "Who travelled without a ticket, and who allowed it?",
 "What did KLM do well, and what did it do badly?",
 "To Chinyere Kalu. When did the training of pilots stop at Zaria, and why?"]),
("The former workers of Nigeria Airways", "The people of flight 470. Richard Ogunderu, the other hijackers, Jerry Yusuf, passenger Obi Ozoemena and the family of Ethelbert Igwe", 0, "Ogunderu has given long interviews, one in 2020. Speak to the Igwe family first, so that the dead man is not a footnote to the man who caused it.", "The four served their sentence in Niger. The family of the only person who died is hardly heard.", "the assistant purser, Ethelbert", [
 "To the family. Who was Ethelbert, and what were you told about how he died?",
 "To the family. Did Nigeria Airways or the government pay anything?",
 "To Ogunderu. What do you say to the family of Ethelbert Igwe?",
 "To Ogunderu. Who gave you the money, the toy gun and the petrol?",
 "To Ogunderu. What did you know about the Ejigbo crash, and why was it on your list?",
 "To Ozoemena. Where did the shots come from, and what did you see?"]),
("Engineers, pilots and controllers", "Licensed engineers who sign for aircraft, at least six, from different airlines and from the workshops", 1, "Through the National Association of Aircraft Pilots and Engineers, the retired engineers and the alumni of the college at Zaria. Many will ask not to be named. Agree the terms before you start.", "This is the largest gap in the book. The notes at the back say so. Hardly any engineer is heard.", "Hardly any of the engineers who sign", [
 "Take me through one night shift from start to finish.",
 "What does your signature mean, in law and to you?",
 "Have you ever been asked to sign for work that was not done? What happened?",
 "Have you refused? What did it cost you?",
 "What is written in the log, and what is only said aloud?",
 "How long has an aircraft waited for a part, and what was done in the meantime?",
 "Which rule is broken most often, and why?",
 "When an inspector comes, what does the inspector look at, and what do they miss?",
 "Would you use the confidential reporting system? Has anybody you know used it?",
 "What does a good airline do that a bad one does not?"]),
("Engineers, pilots and controllers", "Former pilots and engineers of Dana Air", 1, "The report says former pilots told investigators that defects were left out of the log. Look for them through the pilots association.", "Why did a captain with 18,000 hours fear the regulator more than a dead engine? The report calls the fear unexplained.", "unexplained fear", [
 "Did you fly with or meet Captain Waxtan? What was he like in the cockpit?",
 "What happened to a pilot who wrote a defect in the log?",
 "What happened to a pilot who landed somewhere else because of a fault?",
 "Why would a captain fear an investigation by the regulator?",
 "Did crews know about the fuel tube in those engines?",
 "Did you report any of this at the time? To whom?",
 "What do you wish you had done?"]),
("Engineers, pilots and controllers", "The radar controller of 7 November 1996 and colleagues on duty", 1, "The report does not give the name, and you must not print it without consent. Approach through the Nigerian Air Traffic Controllers Association.", "The controller has been blamed for thirty years and has not been heard in public.", "does not give the name of the controller", [
 "Would you like to be named, or not? I will do as you say.",
 "How many aircraft were you handling, and how long had you been at the position?",
 "What was wrong with the equipment that day?",
 "What did you see on the screen in the last minute?",
 "What do you think of the way the report described you?",
 "What happened to you afterwards? Did anybody offer help?",
 "It has been alleged that your details were removed from the record. What do you know about that?"]),
("Engineers, pilots and controllers", "Controllers on duty at Lagos on 22 October 2005 and at the time of the tower fire of 23 February 2026", 0, "Through the Nigerian Air Traffic Controllers Association. Serving staff may need leave to speak.", "There are three accounts of why nobody watched a radar screen on the night of Bellview. They cannot all be true.", "The three cannot all be true", [
 "Was the radar at Lagos switched on that Saturday night? How do you know?",
 "Was there a roster? Who has it?",
 "Who first said that the aircraft had been lost over the sea, and why?",
 "Who first said Kishi?",
 "In February 2026, how long were you trapped, and how did you hand over the aircraft you were talking to?",
 "How often does the radar or the radio fail now? What do you do when it does?"]),
("Engineers, pilots and controllers", "Firefighters and airport staff who worked at Port Harcourt in December 2005", 0, "Through the unions of the airports authority. Many will have retired.", "The report says the fire service arrived in about a minute. The American consulate reported that only one truck worked and that it had no water.", "nothing that reconciles the two", [
 "How many fire trucks were at the airport that day, and how many could move?",
 "How much water and foam was in them?",
 "Who went first, and what did they find?",
 "Were the runway lights on? Who decided that they should be off by day?",
 "When was the emergency plan last tested before that day?",
 "What was changed afterwards, and when was the drain covered?"]),
("People who ran the airlines", "Augustine Okon and Utibe Ukim of ADC Airlines", 1, "Captain Okon gave interviews in February 2026 as former chief executive. Ukim has written about the crash.", "They must be asked about both crashes, 1996 and 2006. In the second the storm page in the manual was blank.", "It was blank", [
 "What did you learn after 1996, and what did you change?",
 "Who told you that the report was being held back, and by whom?",
 "What proof is there that the name of the controller was removed?",
 "Who wrote the operations manual, and why was the page on dangerous weather empty in 2006?",
 "Who approved the training device in Brussels?",
 "How much was paid to each family in 1996 and in 2006?",
 "How did the airline end, and what is still owed?"]),
("People who ran the airlines", "Idris Wada, managing director of EAS Airlines in 2002", 1, "Later governor of Kogi State. He spoke at an aviation event in Lagos in 2026.", "The flight recorder was called a placebo. The logbook entry was called fraudulent. No engineer was named and no insurance payment was made public.", "fictitious and fraudulent", [
 "Who decided to take the engine from one aircraft and put it in the other?",
 "When did you learn that the flight recorder was not a working one?",
 "Who made the logbook entry, and what happened to that person?",
 "You said a voice recorder was fitted. What makes you sure?",
 "How much did the insurers pay, to whom, and how much went to the people of Gwammaja?",
 "Do you accept the finding that the pilots caused it?",
 "What would you do differently?"]),
("People who ran the airlines", "Kayode Odukoya and the former managers of Bellview Airlines", 1, "Later head of First Nation Airways. A newspaper reported that a fraud case about a bank loan was dismissed in 2023. That case is not about the crash. Do not mix the two.", "Bellview rejected the report and said politics had shaped it. Its reasons have not been set out in full.", "shaped by politics", [
 "Why do you reject the report? Please show me your written reply to it.",
 "The report says three defects should have kept the aircraft on the ground. What do you say to each one?",
 "The captain was given command with 47 hours on the type. The company rule was 500. Who approved it?",
 "The report counts 1,864 hours in ten months. What do your rosters show?",
 "What do you believe brought it down?",
 "What was paid to the passengers and to the family of the captain?"]),
("People who ran the airlines", "The former owners and managers of Sosoliso Airlines", 1, "Find the directors through the Corporate Affairs Commission.", "Parents say the airline was not properly insured. No reply from the company is in the book.", "not properly insured", [
 "What insurance was in force on 10 December 2005? May I see the certificate?",
 "How much was paid out, to how many families?",
 "Were the pilots trained for a sudden change of wind?",
 "What did the airport tell you about its lights?",
 "Have you spoken to the parents since?"]),
("People who ran the airlines", "Jacky Hathiramani and the managers of Dana Air", 1, "Write to the company secretary and to the lawyers. Give them time and send the questions in advance.", "Newspapers say the airline did not answer them. It must have a fair chance to answer here.", "despite several calls", [
 "How many claims were made, how many were settled, and how much was paid in all?",
 "Who checked the references of Captain Waxtan? Who passed him after the bad training reports?",
 "Why was one engine still fitted with the old fuel tube?",
 "Former pilots said defects were left out of the log. What did you find when you looked into it?",
 "What did the audit find before the suspension of April 2024? Will you release it?",
 "What happened to the families on the ground?"]),
("People who ran the airlines", "Allen Onyema, Air Peace, and one other serving airline chief", 0, "Through the Airline Operators of Nigeria.", "He said that 79 of 123 aircraft in the country were grounded. I have not seen the list.", "I have not seen the list", [
 "May I see the list of the 79 aircraft, with the reason for each?",
 "What does a C check cost you today, in dollars, and where is it done?",
 "What do you pay to borrow, and what does an airline abroad pay?",
 "Which bill do you pay first when there is not enough?",
 "What do you owe the regulator from the five percent charge?",
 "What do you say to a passenger who asks if debt makes flying less safe?"]),
("Government, regulators and investigators", "Harold Demuren, former head of the Civil Aviation Authority", 1, "Spoke at a conference in Lagos late in 2026.", "He said that a minister pressed him to take decisions that could have harmed safety. He did not name the minister.", "He did not name the minister", [
 "What did the minister ask you to do, on which aircraft or airline, and when?",
 "Is there a letter? Who else was in the room?",
 "Will you name the minister? If not, why not?",
 "The licence of the Dana captain carried a stamp and no signature. How did that happen under you?",
 "Who told you that you were removed, and how?",
 "Which airline should you have grounded and did not?",
 "How much of the quiet since 2012 was your work, and how much was luck?"]),
("Government, regulators and investigators", "The other heads of the authority. Fidelis Onyeyiri, Joyce Nkemakolam, Folayele Akinkuotu, Muhtar Usman, Musa Nuhu, and Chris Najomo, who holds the post now", 1, "Najomo through the public affairs office of the authority. For Nuhu, go through the lawyers.", "Almost none of these removals was explained. Nobody has asked them all the same questions.", "none was explained in public", [
 "Ask every one of them the same six questions, so that the answers can be compared.",
 "Who told you that you were appointed, and who told you that you were removed?",
 "Were you ever told to ground an airline, or not to ground one? By whom?",
 "How many inspectors did you have, how many did you need, and what were they paid?",
 "Which report or audit did you want to publish and could not?",
 "What did you find when you arrived, and what did you leave behind?",
 "To Nkemakolam. Who asked for the two armoured cars, and who used them?",
 "To Najomo. Has the concrete at Benin been removed? On what date?"]),
("Government, regulators and investigators", "The engineer who inspected the Dana aircraft and whom the House of Representatives wanted dismissed", 1, "The name was printed in the press. The book leaves it out until there is a reply. Write to the person privately, through a lawyer if you can.", "This is a matter of fairness. The person has been accused in public and has not been heard.", "I leave it out because I have traced no reply", [
 "The House said you were not qualified for the inspection. What is your answer?",
 "What licences and ratings did you hold at the time?",
 "What did you see when you inspected the aircraft, and what did you write?",
 "Were you invited to speak before the House made its finding?",
 "What happened to your work afterwards?",
 "Do you want to be named in the book, or not?"]),
("Government, regulators and investigators", "Former heads of the accident bureau. Akin Olateru, Sam Oduselu and Yusuf Lawal, and the present head, Alex Badeh", 1, "Badeh through the public affairs office of the Nigerian Safety Investigation Bureau in Abuja.", "Reports were finished and then kept in a drawer. The military investigation of 2021 was stopped for want of information.", "put the findings in a drawer", [
 "Between 2009 and 2013, who exactly held back the Bellview and ADC reports? Is there a letter?",
 "Did a minister or a president ever ask for a report to be changed?",
 "To Olateru. What did the air force refuse to give you after the crash that killed General Attahiru?",
 "To Olateru. What did the 27 findings say, in general terms?",
 "To Badeh. What is the bureau allowed to do on Igbokoda, and will you publish your part?",
 "Which recommendations have not been carried out? May I have the full list?",
 "What did you conclude in private that you could not prove in a report?"]),
("Government, regulators and investigators", "Investigators who worked on Kano 2002, Bellview 2005 and Sosoliso 2005", 0, "Retired staff of the old ministry bureau. The names are in the reports.", "In the Kano report the tests on the left engine were never answered. At Port Harcourt nobody asked how more people could have lived.", "The report gives no answer", [
 "Did the laboratories in Germany ever answer about the left engine? What did they say?",
 "Were you all agreed on the cause? Who was not?",
 "What evidence was lost before you reached the site?",
 "What did the FBI tell you about the burnt piece at Lisa?",
 "What would you investigate again today?"]),
("Government, regulators and investigators", "Former ministers of aviation. Kema Chikwe, Isa Yuguda, Femi Fani-Kayode, Fidelia Njeze, Stella Oduah and Hadi Sirika, and Festus Keyamo, who holds the post now", 1, "In writing, with the questions and the pages. Sirika is on trial, so write to the lawyers and ask nothing about the evidence. Give every one of them at least 21 days.", "Several are criticised in the book. For two of the criticisms I found no published reply from Chikwe.", "no published reply from her", [
 "To Chikwe. Aligbe says Air Wing had one pound of capital and that the regulator certified an airline with no aircraft. What is your answer?",
 "To Chikwe. Who leased the Airbus that came to Lagos in 2003, and who paid?",
 "To Fani-Kayode. You said American findings on Bellview pointed beyond the airline. What did you read, and can you show it?",
 "To Oduah. Why were the reports of the crashes of 2005 and 2006 held back, and who gave the approval to release them?",
 "To Oduah. Why was Demuren removed, and did you ask for it?",
 "To Sirika. What did Nigeria Air cost in full from 2017 to 2023? What was planned for 29 May 2023 and after?",
 "To Keyamo. Will you publish the audit of Dana Air that you spoke of in 2024?",
 "To all. Did you ever tell the regulator what to do about a named airline?"]),
("Government, regulators and investigators", "Nasir El-Rufai, Atiku Abubakar, Theophilus Danjuma and Jerry Gana, who were in the government of 2002 and 2003", 0, "Through their offices. One honest witness from that room would be enough.", "The scene in the last cabinet meeting comes from a man who was not there.", "had been sitting with his head bent", [
 "Were you in the cabinet when Nigerian Global was presented? What do you remember being said?",
 "Is the account in my book correct? I have brought the page.",
 "Why was the airline closed with no plan for the workers?",
 "What did you know about Air Wing Aerospace?"]),
("Government, regulators and investigators", "The Attorney General or Ministry of Aviation officer who can speak on ADC 1996, and Justice Charles Archibong", 0, "Judges seldom discuss their rulings. Ask only for a certified copy and the result of any appeal.", "The ruling of 2009 has been read only in a newspaper column.", "I do not know whether it was", [
 "What is the suit number, and may I have a certified copy?",
 "Was there an appeal? What was the result?",
 "Was the payment or the order ever carried out?"]),
("The armed forces", "Ibrahim Babangida, former president", 1, "Through the office in Minna. Keep the request to one page. The former president is in the eighties, so ask soon.", "In the memoir he says there were two investigations and gives their findings. He does not say why the families were not told.", "two significant factors", [
 "Who showed you the two reports, and in what month?",
 "Where are they now? Do you have a copy?",
 "Why were they not given to the families in 1993?",
 "Did Britain or the United States offer help on the first night, and was it refused? By whom?",
 "Newswatch said the aircraft had moved your cars four days before. Is that true?",
 "Newswatch said the weight was within limits. You said it was too heavy. Which figures did you see?",
 "What would you like to say to the widows?"]),
("The armed forces", "Kayode Are, who made the telephone call from Jaji, and officers who missed or gave up the flight", 1, "Through retired officers associations and the Staff College old boys. The book says some officers bought airline tickets or went home.", "Our account of the night comes from one historian, who died in 2021. The people who were there can still confirm it or correct it.", "he took a long distance call", [
 "At what time did you expect them, and when did you begin to worry?",
 "Who did you call, in what order, and what did each one say?",
 "Why did you not board? What had you heard about the aircraft?",
 "How many people were on board? Did anybody ever show you a list?",
 "Did you hear, that week, that men were alive in the wreck? From whom?",
 "Were you called before the panel?"]),
("The armed forces", "Retired air force engineers and pilots who worked on the Hercules fleet, and any living member of the Ejigbo panel", 1, "The panel was led by a rear admiral named Elegbede. A Rear Admiral Babatunde Elegbede was shot dead in Lagos in June 1994. Confirm that this is the same person, then look for the secretary and members.", "Two causes have been published, engine failure and dirty fuel. The report itself is still closed.", "contaminated with water and bacteria", [
 "What was the state of the Hercules fleet in 1992? How many could fly?",
 "What was done to engine number two on the day it flew?",
 "Who signed the release on 25 September?",
 "Was the fuel tested? What was found?",
 "Who sat on the panel, when did it report, and to whom?",
 "Would you agree to be quoted by name? If not, how may I describe you?"]),
("The armed forces", "The Nigerian Air Force today. The chief of the air staff, Sunday Aneke, and the director of public relations", 1, "By letter to the directorate of public relations at headquarters in Abuja. Send the questions with the letter.", "No full report on any Nigerian military crash has been found that the public can read.", "I have found no public reply from the air force", [
 "Will the report on Igbokoda be published, and when?",
 "Will the air force release the report on NAF 911 to the families, after 34 years?",
 "What happened to the 27 findings of 2021? Which were carried out?",
 "Why was the civilian bureau not given the information it asked for?",
 "How many aircraft and how many people has the air force lost since 1992?",
 "What did the cockpit voice recorder of the ATR 42 tell you?"]),
("The private airlines, for the possible new chapter", "Founders, families and managers of the private airlines that closed. Okada, Kabo, Chanchangi, Arik, Aero Contractors and Air Nigeria", 0, "Start with the Airline Operators of Nigeria and the Corporate Affairs Commission. On Arik there is a trial, so write to the lawyers of both sides and ask nothing about the evidence. Jimoh Ibrahim led Air Nigeria.", "The book gives the numbers of the collapse but no founder tells the story from the inside.", "there were about 150 airlines on its books", [
 "Why did you start an airline? What did people warn you about?",
 "How many aircraft did you begin with, how were they paid for, and what was the interest?",
 "In which year did it make its best profit? What was different then?",
 "Tell me about the month when you knew it was lost.",
 "Which unpaid bill stopped you in the end? Fuel, the bank, the workshop, the insurer or the government?",
 "What part of the failure was yours?",
 "When money was short, what did you do about maintenance? Who told you no?",
 "What was owed to workers on the last day, and has it been paid?"]),
("The private airlines, for the possible new chapter", "People who worked for them. John Nnorom, formerly of Air Nigeria, and engineers, crews and ticket staff of three closed airlines", 0, "Through the unions of the air transport workers and the pilots. Ask for people from one airline that crashed and two that never did.", "Nnorom wrote in public the day after the Dana crash. The airline denied what was said and a criminal charge was later struck out.", "a public letter began to circulate from him", [
 "When was the first month that salaries came late?",
 "What went missing first, the parts, the training, the fuel or the people?",
 "Were you asked to work or fly when you thought it was not safe?",
 "Did you tell the regulator? What happened?",
 "What are you still owed? What papers do you have?",
 "Where are the people you worked with now?"]),
("Outside Nigeria", "Nationair people and investigators. The former crew of the Toronto base, Lina Colacci, and the Canadian and Saudi investigators of 1991", 0, "The former crew keep a memorial page. Interviews can be done by video.", "Two people wrote in the form that was changed. No motive has been proved.", "They did not claim to know the motive", [
 "Did crews talk about the tyres before that morning?",
 "What pressure was there to keep the flights going?",
 "To Lina Colacci. What did Dolores write in the journal? May I quote it?",
 "To the investigators. Is there a list of the pilgrims anywhere, in Jeddah, Montreal or Ottawa?",
 "Was anybody ever charged or disciplined for the changed figures?"]),
("Outside Nigeria", "Millenium Engine Associates of Miami, Pratt and Whitney, and Lockheed Martin", 0, "In writing only. Expect a short answer or none. Print what they say, or that they did not answer.", "No public reply from the workshop has been traced. The government said in 2001 that it was waiting for a report from the maker of the Hercules.", "No public reply from Millenium", [
 "To the workshop. What is your reply to the report on the fuel tubes?",
 "To Pratt and Whitney. Why was the bulletin not made an alert?",
 "To Lockheed Martin. Did you examine NAF 911 or its engines? When was your report sent, and to whom?"]),
]
D = [  # part, what, holder, why, page anchor
("The dead and the paid", [
 ("Names of the 247 pilgrims of 1991", "Sokoto State pilgrims agency, the National Hajj Commission, Saudi civil aviation, families", "4", "No list has ever been published"),
 ("Names of those on NAF 911, with rank and service", "Defence Headquarters, Staff College at Jaji, the national cemetery in Abuja", "5", "The total is given as 159, 163 and 186"),
 ("Names of the dead at Gwammaja", "Ward heads, the mosque, Murtala Muhammed hospital records, the 2004 survey", "7", "Counts run from 30 to 74"),
 ("What each family was paid after each crash, with dates", "Family associations, insurers, the regulator, the National Insurance Commission", "4 to 11", "You could print a table that nobody has ever made"),
 ("Former Nigeria Airways workers. Total, paid, unpaid, dead", "Ministry of Finance, the Presidential Initiative on Continuous Audit, the unions", "3", "No official figure exists"),
 ("Payment to the Ejigbo widows since 2001", "Ministry of Defence, Military Pensions Board, the widows", "5", "To test the settlement clause by clause")]),
("Reports and court papers", [
 ("Report of the Ejigbo panel, 1992 to 1993, and the report of the manufacturer", "Ministry of Defence, Air Force Headquarters, the State House archive, families", "5", "The most important paper in the book"),
 ("Newswatch, 17 May 1993, the original pages", "National Library, university libraries, Archivi.ng", "5", "Seen only in a summary"),
 ("Accident reports on the VC10 of 1969 and the Boeing 707 of 1973", "National Archives at Ibadan and Kaduna, the safety bureau, the archives of the United Kingdom", "2", "Neither could be opened"),
 ("Interim report with 27 findings, 2021", "The safety bureau, Air Force Headquarters", "11", "Never published"),
 ("Certified copy of the 2009 ADC judgment and any appeal", "Federal High Court, Lagos", "6", "Read only in a newspaper column"),
 ("Certified copy of the Nigeria Air judgment of 5 August 2024 and any appeal", "Federal High Court, Lagos", "16", "Not known if it was appealed"),
 ("Court files of the 1012 Parents and of the Imasuen family", "Federal High Court, National Industrial Court", "8", "The endings are unknown"),
 ("Report of the House of Representatives on the Dana crash, December 2012", "Clerk of the House, the National Assembly library", "12", "Known only from the press"),
 ("Report of the judicial commission on Nigeria Airways, and the white paper", "Cabinet Secretariat, Ministry of Justice", "3", "One press report says the government rejected it")]),
("Safety and the regulator", [
 ("Number of inspectors, vacancies and pay, each year from 2000", "Nigerian Civil Aviation Authority", "12 and 17", "Shows whether the watchers grew with the traffic"),
 ("Serious incidents each year from 2000. Engine failures, runway excursions, air returns", "The regulator and the safety bureau", "12", "The quiet since 2012 may hide near misses"),
 ("Recommendations made, accepted, carried out and still open", "The safety bureau", "14", "The figure of 62 percent is from 2019"),
 ("Reports made to the confidential system since 2022", "The regulator, numbers only", "14", "Nobody knows if it is used"),
 ("Full 2023 and 2026 results of the international audit, area by area", "The regulator, the International Civil Aviation Organization", "17", "Only two areas are in the press"),
 ("Dates of every removal at the head of the regulator, with the letters", "Secretary to the Government, the Senate", "12", "To show the pattern with proof")]),
("Aircraft and money", [
 ("Every aircraft on the register, with age, airline and whether it can fly", "The regulator, checked against the airlines", "13", "Tests the claim of 79 grounded out of 123"),
 ("Cost of A, C and D checks now, with where they are done", "Airlines and workshops", "13", "The figure in the book is from 2016"),
 ("Debts of airlines to the regulator, the airports and the banks", "The three agencies, the Asset Management Corporation", "13", "Links money to safety"),
 ("Every private airline licensed since 1981. Start, end, fleet, reason for closing, workers unpaid", "The regulator, the Corporate Affairs Commission, the unions, old newspapers", "3 and 13", "The backbone of a new chapter on the private airlines"),
 ("Money voted and money spent on Nigeria Air, 2017 to 2023", "Budget Office, Auditor General, Ministry of Aviation", "16", "3.8, 5 and 85 billion naira have all been claimed")]),
("Airports, radar and rescue", [
 ("Fire trucks, water, foam and staff at each airport, needed and present", "Federal Airports Authority", "8 and 17", "Port Harcourt and Kano ran out of water"),
 ("Concrete, drains and other hazards near runways, and the date each was removed", "Federal Airports Authority, your own visit", "8 and 17", "The last line of the book depends on it"),
 ("Radar and radio failures each month since 2020", "Nigerian Airspace Management Agency, the controllers", "17", "Both sides claim the sky is as they say"),
 ("Time from each crash to first rescuer and to first ambulance", "Reports, survivors, hospital records", "5 to 11", "A second table that nobody has made")]),
]
V = [("Ejigbo", "The canal, the swamp and any memorial. Ask residents over fifty what they heard that night. Funke Akanni and Bola Arije were quoted at the time."),
 ("Itoikin and Oriba", "The memorial of the 1996 crash. Ask for the family of Ogungbamila, the fisherman."),
 ("Lisa, Ogun State", "The garden, the farmers, Okanlawon Muyideen, and the ruler of the town. Note which stones have fallen."),
 ("Iju Ishaga", "The memorial and the houses beside it."),
 ("Gwammaja, Kano", "The street, the mosque, the school and the mass graves near the airport."),
 ("Port Harcourt airport", "Ask for leave to see where the drain was. Is it covered?"),
 ("Benin airport", "Are the two concrete blocks still there? Ask for leave, and do not walk near a runway without it."),
 ("Tungar Madaki, near Abuja", "The farmers who reached ADC 053 first."),
 ("Igbokoda", "The landing place and the naval base. Speak to the fishermen, and tell the navy that you are there."),
 ("National cemetery, Abuja", "Count and copy the names on the Ejigbo graves.")]
d = Document(); st = d.styles["Normal"]; st.font.name = "Georgia"; st.font.size = Pt(10.5); st.paragraph_format.space_after = Pt(5)
for s in d.sections: s.left_margin = s.right_margin = Inches(1); s.top_margin = s.bottom_margin = Inches(.9)
for n in ("Heading 1", "Heading 2", "Heading 3", "Title"):
    d.styles[n].font.name = "Georgia"; d.styles[n].font.color.rgb = RGBColor(0, 0, 0); rf = d.styles[n].element.rPr.rFonts
    for a in list(rf.attrib): del rf.attrib[a]
    rf.set(qn("w:ascii"), "Georgia"); rf.set(qn("w:hAnsi"), "Georgia")
f = d.sections[0].footer.paragraphs[0]; r = f.add_run()
for t, x in (("begin", 0), (None, "PAGE"), ("end", 0)):
    e = OxmlElement("w:fldChar" if t else "w:instrText"); 
    if t: e.set(qn("w:fldCharType"), t)
    else: e.text = x
    r._r.append(e)
para = lambda t, b=False: setattr(d.add_paragraph().add_run(t), "bold", b)
def bul(t, style="List Bullet"):
    p = d.add_paragraph(t, style=style); p.paragraph_format.space_after = Pt(2); return p
def lab(k, v):
    p = d.add_paragraph(); p.paragraph_format.space_after = Pt(3); p.paragraph_format.keep_with_next = True
    p.add_run(k + ". ").bold = True; p.add_run(v)
def table(head, rows, widths, size=9):
    t = d.add_table(rows=1, cols=len(head)); t.style = "Table Grid"; t.autofit = False
    for c, w in zip(t.columns, widths): c.width = Inches(w)
    for c, x in zip(t.rows[0].cells, head): c.text = ""; c.paragraphs[0].add_run(x).bold = True
    h = OxmlElement("w:tblHeader"); t.rows[0]._tr.get_or_add_trPr().append(h)
    for row in rows:
        for c, x in zip(t.add_row().cells, row): c.text = str(x)
    for r in t.rows:
        r._tr.get_or_add_trPr().append(OxmlElement("w:cantSplit"))
        for c, w in zip(r.cells, widths):
            c.width = Inches(w)
            for p in c.paragraphs:
                p.paragraph_format.space_after = Pt(1)
                for u in p.runs: u.font.size = Pt(size)
    d.add_paragraph()
d.add_heading("Broken Wings. Field guide for interviews and data", 0)
para("This guide was made from the book itself. Each entry starts from a place where the text says that something is not known, that two accounts disagree, or that a person criticised has not been heard. Page numbers are the printed numbers in the present Print Interior.")
d.add_heading("Start with these twelve", 1)
para("If time or money is short, do these first. Several of the people are old, and each one could add something that no other book has.")
for t in ["The widows and children of Ejigbo, and their copy of the settlement of 2001.",
 "Ibrahim Babangida, on the two investigations he describes in his memoir.",
 "Kayode Are and the officers who missed the Ejigbo flight.",
 "Families in Sokoto who can name the pilgrims of 1991.",
 "Six licensed engineers, named or unnamed.",
 "Harold Demuren, on the minister he has not named.",
 "The radar controller of 1996, who has not been heard.",
 "The engineer named by the House of Representatives, who has a right to reply.",
 "Paul Okwulehie and the list of Dana families paid and unpaid.",
 "The people of Gwammaja, for the names of the dead.",
 "The survivors of ADC flight 053, on the hour they say they waited.",
 "The Nigeria Airways pensioners, with their letters and payment records."]: bul(t, "List Number")
d.add_heading("Before you go", 1)
for t in ["Test two or three interviews in Lagos first. Then improve the questions.",
 "Read the pages about each person again the night before. Carry a printed copy and let them correct it.",
 "Record every interview if they agree, and take notes as well. Say the name, date and place at the start of the recording. Copy the file to two places the same day.",
 "Ask for papers and photographs. A dated letter is stronger than a memory of thirty years. Copy it and give the original back.",
 "Agree the terms before the first question. On the record means the name may be printed. Unnamed means you may use the words and describe the person only as agreed. Off the record means you may not print it.",
 "Do not pay for an interview. You may pay for transport and food, and you should write down what you paid.",
 "Two sources for every serious charge. One of them should be a paper if possible.",
 "Never promise a family that the book will bring money or justice.",
 "See a media lawyer before you interview soldiers, before you accept any paper marked secret, and before you print a new charge against a living person.",
 "When a person is on trial, write to the lawyer. Do not ask about the evidence, and do not write as if the case were decided."]: bul(t)
d.add_heading("With the bereaved and the survivors", 2)
for t in ["Write or send word first. Never arrive at the door with a recorder.", "Let them choose the place, the day and who sits with them. Tell them they can stop at any time or refuse any question.",
 "Do not say that you know how they feel. Do not ask how they felt. Ask how they are now, or what they remember.",
 "Begin with the person who died and not with the crash. End with the present, so that you do not leave them inside the worst day.",
 "Do not show pictures of a crash site unless they ask.", "Speak to children only with a parent in the room and with consent in writing.", "Telephone a few days later to thank them, and read back the words you plan to quote.",
 "Look after yourself too. Do not do two of these interviews on one day."]: bul(t)
d.add_heading("The interviews", 1)
para("Ask first means that the book needs this person most. The questions are in the order I would ask them, with the easy ones at the front. Where I say how a person can be reached, I have checked only what was in the press. Confirm that each person is living and willing before you travel.")
last = None; idx = []
for n, (part, who, first, how, gap, anchor, qs) in enumerate(P, 1):
    if part != last: d.add_heading(part, 2); last = part
    pg = page(anchor); idx.append((n, pg, first, who[:50]))
    p = d.add_heading(f"{n}. {who}", 3)
    if first: p.add_run("   Ask first").italic = True
    lab("How to reach", how); lab("What is missing", f"{gap} See page {pg}.")
    k = 0
    for q in qs:
        if q.startswith("Ask every one"): d.add_paragraph(q).paragraph_format.keep_with_next = True; continue
        k += 1; x = d.add_paragraph(f"{k}.\t{q}"); x.paragraph_format.left_indent = Inches(.35); x.paragraph_format.first_line_indent = Inches(-.35); x.paragraph_format.tab_stops.add_tab_stop(Inches(.35)); x.paragraph_format.space_after = Pt(2)
d.add_heading("Six questions for everybody", 2)
for q in ["What did you see yourself, and what were you told by others?", "Who else was there, and may I speak to them?", "Do you have anything on paper from that time?", "Who will disagree with you, and what will they say?", "Is there a question I should have asked?", "May I use your name, and may I call you again?"]: bul(q)
d.add_heading("Data to collect", 1)
para("Collect each item from the office that holds it and then check it against somebody who has no reason to agree with that office. Write down the date and the name of the person who gave it to you.")
for h, rows in D:
    d.add_heading(h, 2); table(("What", "Who has it", "Chapter", "Why it matters"), rows, (2.0, 1.95, .85, 1.7))
d.add_heading("Places to visit", 1)
table(("Place", "What to do there"), V, (1.6, 4.9))
para("Take the date, the time and wide photographs of each place. They will be your own photographs, so the book can print them with no permission from anybody. Ask people before you photograph them.")
d.add_heading("A sensible order", 1)
for t in ["First. Send all the letters for data, and all the letters to officials and airlines. They are slow, so they should be waiting while you travel.",
 "Second. Lagos and Ogun. The pensioners, the engineers, the controllers, Iju Ishaga, Ejigbo, Lisa and Itoikin. Most of the people are here.",
 "Third. Abuja and Kaduna. The widows, the bureau, the regulator, the air force, the cemetery, Jaji and the National Assembly.",
 "Fourth. Kano and Sokoto. Go in the dry season, and check the state of the roads and of security with people who live there.",
 "Fifth. Port Harcourt and Benin. Loyola parents, the airports and the Jesuit school. Igbokoda only when the families and the navy have been told.",
 "Last. Go back to every person criticised with the exact words you plan to print. Do this after everything else, so that they answer the final version."]: bul(t, "List Bullet")
d.add_heading("People you can no longer ask", 1)
para("Nowa Omoigui, the historian of Ejigbo, died in April 2021. Captain Anthony Makpo of flight 470 died in March 2024. General Owoye Azazi died in the Navy helicopter in December 2012. From my own memory, and not checked in the press this week, Alex Ekwueme and the former aviation minister Babalola Borishade both died in 2017. Ask their families and colleagues for papers, diaries and letters.")
d.add_page_break(); d.add_heading("Papers to carry", 1)
d.add_heading("1. What to say at the start", 2)
para("My name is Miebara Rommel. I am writing a book on the air crashes of Nigeria and the people who lived through them. I would like to ask you about [subject]. It will take about an hour. You may stop at any time and you may refuse any question. May I record it, so that I quote you correctly? Before we begin, may I use your name?")
d.add_heading("2. Consent form", 2)
for t in ["I agree to be interviewed by Miebara Rommel for the book Broken Wings, A History of Aviation Crises in Nigeria.",
 "The interview may be recorded.   Yes [  ]   No [  ]", "My name may be printed.   Yes [  ]   No, describe me only as ______________________________", "My photograph may be printed.   Yes [  ]   No [  ]", "Papers and pictures I lend may be copied and printed.   Yes [  ]   No [  ]",
 "I want my words read back to me before they are printed.   Yes [  ]   No [  ]", "I have not been paid for this interview. I may change my mind until the date ________________.", "Name ____________________   Telephone ____________________   Date ____________", "Signature or thumbprint ____________________   Witness or interpreter ____________________"]: para(t)
d.add_heading("3. Letter for public records", 2)
for t in ["[Date]", "The Head, Freedom of Information Unit, [agency and address]", "Request under the Freedom of Information Act 2011", "I ask for a copy of the following records.",
 "[Name one record on each line, with the title, the date and the number if you know it.]", "I would accept electronic copies. If any part is refused, please release the rest, and tell me in writing the section of the Act on which the refusal rests. If you do not hold the record, please tell me which office does.",
 "The Act asks for an answer within seven days. I can be reached at [telephone and email].", "Yours faithfully, Miebara Rommel"]: para(t)
para("Deliver it by hand and get a stamped copy. The Act has an exemption for defence and international affairs, so expect a refusal from the military and send the letter all the same, because a written refusal can be printed. There is a short limit, given in legal commentary as thirty days, for a challenge in court. I could not open the text of the Act from here, so let a lawyer confirm the time limits and the section numbers.")
d.add_heading("4. Letter to a person who is criticised", 2)
for t in ["Dear [name],", "I am the author of a book on the air crashes of Nigeria. It will say the following about you.", "[Copy the exact words, and say where the information came from.]", "I want to print your side fairly. Is any of this wrong? What would you like readers to know? You may answer in writing, by telephone or in person, before [a date at least 21 days away].",
 "If I do not hear from you, the book will say that I wrote to you and had no answer.", "Yours sincerely, Miebara Rommel"]: para(t)
d.add_heading("5. Record sheet. Fill one for each interview", 2)
table(("Item", "Your note"), [(x, "") for x in ("Interview number, date, place", "Name, role, telephone", "Terms. Named, unnamed, off the record", "Recording file name", "Papers and pictures copied", "Three strongest quotations, word for word", "New facts, and who can confirm each one", "What contradicts the book, with the page", "Who to see next", "Promises I made, and the date kept")], (2.6, 3.9), 10)
d.add_heading("When you come back", 1)
para("Send me the record sheets, the transcripts and the papers, a chapter at a time. I will place each fact and quotation where it belongs, with a source note that gives the name of the person and the date of the interview. Until then no interview will be written into the book.")
para("One page must change as soon as the first interview goes in. A Note from the Author, on page ix, now tells readers that you did not interview anyone. After your field work it should say whom you interviewed, how many, between which dates, and who refused.")
d.save(HERE + "/Broken Wings - Field Interview Guide.docx")
for x in idx: print(*x)
print(sum(len(x[6]) for x in P), "questions", sum(len(r) for _, r in D), "data items")
