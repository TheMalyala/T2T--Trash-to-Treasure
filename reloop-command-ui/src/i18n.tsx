import React, { createContext, useContext, useEffect, useState } from 'react';
import { Globe, Moon, Sun } from 'lucide-react';

export type Lang = 'en' | 'te' | 'hi';
export type ThemeMode = 'dark' | 'light';

const DICT: Record<string, [string, string]> = {
  Home: ['హోమ్', 'होम'],
  'Live Network': ['లైవ్ నెట్‌వర్క్', 'लाइव नेटवर्क'],
  'How It Loops': ['ఎలా పనిచేస్తుంది', 'यह कैसे काम करता है'],
  Features: ['ఫీచర్లు', 'सुविधाएँ'],
  Dashboard: ['డాష్‌బోర్డ్', 'डैशबोर्ड'],
  'Admin Console': ['నిర్వాహక ప్యానెల్', 'प्रशासन पैनल'],
  'My Dashboard': ['నా డాష్‌బోర్డ్', 'मेरा डैशबोर्ड'],
  Enter: ['ప్రవేశించండి', 'प्रवेश करें'],
  'Demo Mode': ['డెమో మోడ్', 'डेमो मोड'],
  'Switch Role': ['పాత్ర మార్చండి', 'भूमिका बदलें'],
  'Sign Out': ['సైన్ అవుట్', 'साइन आउट'],
  'Reset Demo Data': ['డెమో డేటా రీసెట్', 'डेमो डेटा रीसेट'],
  Producer: ['ఉత్పత్తిదారు', 'उत्पादक'],
  Consumer: ['కొనుగోలుదారు', 'खरीदार'],
  Collector: ['సేకరణదారు', 'संग्राहक'],
  Admin: ['నిర్వాహకుడు', 'प्रशासक'],
  Exchange: ['మార్పిడి', 'विनिमय'],
  Operations: ['కార్యకలాపాలు', 'संचालन'],
  Oversight: ['పర్యవేక్షణ', 'निगरानी'],
  'Buy / Sell': ['కొనండి / అమ్మండి', 'खरीदें / बेचें'],
  'Explore Heatmap': ['పటం చూడండి', 'मानचित्र देखें'],
  'Reverse Request': ['కొనుగోలు అభ్యర్థన', 'खरीद अनुरोध'],
  'Bargaining & Plans': ['ధరలు & ప్రణాళికలు', 'मोलभाव और योजनाएँ'],
  'Rental & Repair': ['అద్దె & మరమ్మతు', 'किराया और मरम्मत'],
  'QR & AI Scan': ['QR & AI స్కాన్', 'QR और AI स्कैन'],
  'AI Waste Lab & XAI': ['AI వ్యర్థ ల్యాబ్ & XAI', 'AI कचरा लैब और XAI'],
  'Ask T2T AI': ['T2T AI ని అడగండి', 'T2T AI से पूछें'],
  'Live Tracking': ['ప్రత్యక్ష ట్రాకింగ్', 'लाइव ट्रैकिंग'],
  'Scrap Collection': ['స్క్రాప్ సేకరణ', 'कबाड़ संग्रह'],
  'Bio Waste': ['జీవ వ్యర్థాలు', 'जैविक कचरा'],
  'Construction & Bulk': ['నిర్మాణ & బల్క్', 'निर्माण और थोक'],
  'Orders & Pools': ['ఆర్డర్లు & పూల్స్', 'ऑर्डर और पूल'],
  'Quality Assessment': ['నాణ్యత అంచనా', 'गुणवत्ता मूल्यांकन'],
  'Quality & Security': ['నాణ్యత & భద్రత', 'गुणवत्ता और सुरक्षा'],
  'Evidence Ledger': ['ఆధారాల చిట్టా', 'प्रमाण बहीखाता'],
  'Stats & Ratings': ['గణాంకాలు & రేటింగ్', 'आँकड़े और रेटिंग'],
  'Issues & Municipal': ['సమస్యలు & మున్సిపల్', 'समस्याएँ और नगर निगम'],
  'Policy Library': ['విధానాల గ్రంథాలయం', 'नीति पुस्तकालय'],
  'Full Workspace Directory': ['పూర్తి కార్యస్థల జాబితా', 'पूर्ण कार्यस्थल निर्देशिका'],
  'Every tool, one click away': ['ప్రతి సాధనం ఒకే క్లిక్ దూరంలో', 'हर उपकरण एक क्लिक दूर'],
  'Open QR & AI Scan': ['QR & AI స్కాన్ తెరవండి', 'QR और AI स्कैन खोलें'],
  'Light mode': ['లైట్ మోడ్', 'लाइट मोड'],
  'Dark mode': ['డార్క్ మోడ్', 'डार्क मोड'],
  // Landing Hero & Network
  'Live Circular Economy Network': ['లైవ్ సర్క్యులర్ ఎకానమీ నెట్‌వర్క్', 'लाइव सर्कुलर इकोनॉमी नेटवर्क'],
  'No': ['ఏ', 'कोई'],
  'left behind': ['వదిలివేయబడదు', 'पीछे नहीं छूटेगा'],
  'The Reason We Exist? We Love the Planet.': ['మేము ఉన్న కారణం? మాకు ఈ భూగ్రహం అంటే ప్రేమ.', 'हमारे अस्तित्व का कारण? हमें इस ग्रह से प्यार है।'],
  'Material supply': ['మెటీరియల్ సరఫరా', 'सामग्री आपूर्ति'],
  'Transit & sort': ['రవాణా & విభజన', 'परिवहन और छंटाई'],
  'Recycling demand': ['రీసైక్లింగ్ డిమాండ్', 'रीसाइक्लिंग माँग'],
  'All Flows': ['అన్ని ప్రవాహాలు', 'सभी प्रवाह'],
  'Carton': ['కార్టన్', 'कार्टन'],
  'Paper': ['కాగితం', 'कागज़'],
  'E-Waste': ['ఇ-వ్యర్థాలు', 'ई-कचरा'],
  'Plastic': ['ప్లాస్టిక్', 'प्लास्टिक'],
  'Metal': ['లోహం', 'धातु'],
  'Glass': ['గాజు', 'कांच'],
  waste: ['వ్యర్థం', 'कचरा'],
  'paper waste': ['కాగిత వ్యర్థాలు', 'कागज़ कचरा'],
  'e-waste': ['ఇ-వ్యర్థాలు', 'ई-कचरा'],
  'plastic waste': ['ప్లాస్టిక్ వ్యర్థాలు', 'प्लास्टिक कचरा'],
  'carton waste': ['కార్టన్ వ్యర్థాలు', 'कार्टन कचरा'],
  'metal scrap': ['లోహ స్క్రాప్', 'धातु स्क्रैप'],
  'glass waste': ['గాజు వ్యర్థాలు', 'कांच कचरा'],
  // How It Loops
  'Every kilogram traceable, from your door to the factory': ['మీ ఇంటి నుండి ఫ్యాక్టరీ వరకు ప్రతి కిలోగ్రామ్ ట్రాక్ చేయబడుతుంది', 'आपके घर से फ़ैक्टरी तक हर किलोग्राम ट्रैक करने योग्य'],
  'Open T2T Workspace': ['T2T కార్యస్థలం తెరవండి', 'T2T कार्यस्थल खोलें'],
  'Your scrap': ['మీ స్క్రాప్', 'आपका कबाड़'],
  'Picked up': ['సేకరించబడింది', 'उठाया गया'],
  'Sorted': ['విభజించబడింది', 'छांटा गया'],
  'Recycled': ['రీసైకిల్ చేయబడింది', 'रीसायकल किया गया'],
  'Made new': ['కొత్తగా తయారైంది', 'नया बनाया गया'],
  // Features Directory
  'Core Operations & Field Tools': ['ప్రధాన కార్యకలాపాలు & ఫీల్డ్ సాధనాలు', 'मुख्य संचालन और फ़ील्ड उपकरण'],
  'Exchange & Circular Market': ['మార్పిడి & సర్క్యులర్ మార్కెట్', 'विनिमय और सर्कुलर बाज़ार'],
  'Oversight, Security & Policy': ['పర్యవేక్షణ, భద్రత & విధానం', 'निगरानी, सुरक्षा और नीति'],
  'Jump straight into QR & AI screening, Quality Assessment, Policy Library, live maps, pooling, security watchdogs, or role dashboards — no login wall required.': ['లాగిన్ అవసరం లేకుండా నేరుగా QR & AI స్క్రీనింగ్, నాణ్యత అంచనా, విధానాల గ్రంథాలయం, లైవ్ మ్యాప్‌లు, పూలింగ్ లేదా డాష్‌బోర్డ్‌లను తెరవండి.', 'बिना लॉगिन के सीधे QR और AI स्क्रीनिंग, गुणवत्ता मूल्यांकन, नीति पुस्तकालय, लाइव मैप, पूलिंग या डैशबोर्ड खोलें।'],
  // AI Waste Lab & XAI
  'Multimodal Waste Recognition · Segregation · Explainable AI': ['మల్టీమోడల్ వ్యర్థ గుర్తింపు · విభజన · వివరించగల AI', 'मल्टीमोडल कचरा पहचान · पृथक्करण · व्याख्यात्मक AI'],
  'AI Waste Lab & XAI Audit Studio': ['AI వ్యర్థ ల్యాబ్ & XAI ఆడిట్ స్టూడియో', 'AI कचरा लैब और XAI ऑडिट स्टूडियो'],
  'Upload a waste photo (EXIF-stripped with SHA-256 provenance) or describe mixed items for Gemini 3.5 Flash-Lite vision recognition, bin-color segregation, hard safety overrides, and full explainable reasoning saved to PostgreSQL.': ['జెమినీ 3.5 ఫ్లాష్-లైట్ విజన్ గుర్తింపు, బిన్-రంగు విభజన, భద్రతా నియంత్రణలు మరియు PostgreSQL లో సేవ్ చేయబడిన పూర్తి వివరించగల AI విశ్లేషణ కోసం ఫోటో అప్‌లోడ్ చేయండి లేదా వ్యర్థాలను వివరించండి.', 'जेमिनी 3.5 फ्लैश-लाइट विज़न पहचान, बिन-रंग पृथक्करण, सुरक्षा ओवरराइड और PostgreSQL में सहेजे गए पूर्ण व्याख्यात्मक विश्लेषण के लिए फोटो अपलोड करें या कचरे का विवरण लिखें।'],
  'Gemini 3.5 Flash-Lite Ready': ['జెమినీ 3.5 ఫ్లాష్-లైట్ సిద్ధంగా ఉంది', 'जेमिनी 3.5 फ्लैश-लाइट तैयार है'],
  'Deterministic Fallback Only': ['నిర్ణయాత్మక ఫాల్‌బ్యాక్ మాత్రమే', 'नियतात्मक फ़ॉलबैक केवल'],
  'Describe item, batch, or mixed pile': ['వస్తువు, బ్యాచ్ లేదా మిశ్రమ వ్యర్థాలను వివరించండి', 'वस्तु, बैच या मिश्रित कचरे का विवरण दें'],
  'Quantity (kg)': ['పరిమాణం (కిలోలు)', 'मात्रा (किलो)'],
  'Grade': ['గ్రేడ్', 'ग्रेड'],
  'Analyze with AI': ['AI తో విశ్లేషించండి', 'AI से विश्लेषण करें'],
  'Analyzing…': ['విశ్లేషిస్తోంది…', 'विश्लेषण जारी…'],
  'Upload Waste Photo for Vision Recognition': ['విజన్ గుర్తింపు కోసం వ్యర్థ ఫోటో అప్‌లోడ్ చేయండి', 'विज़न पहचान के लिए कचरे की फोटो अपलोड करें'],
  'JPEG / PNG / WebP ≤ 5 MB · EXIF stripped · SHA-256 verified': ['JPEG / PNG / WebP ≤ 5 MB · EXIF తొలగించబడింది · SHA-256 ధృవీకరించబడింది', 'JPEG / PNG / WebP ≤ 5 MB · EXIF हटाया गया · SHA-256 सत्यापित'],
  'Clean HDPE #2': ['శుభ్రమైన HDPE #2', 'साफ़ HDPE #2'],
  'Mixed Wet + Dry': ['తడి + పొడి మిశ్రమం', 'गीला + सूखा मिश्रण'],
  'Li-Ion Battery': ['లి-అయాన్ బ్యాటరీ', 'ली-आयन बैटरी'],
  'E-Waste Monitor': ['ఇ-వ్యర్థ మానిటర్', 'ई-कचरा मॉनिटर'],
  'Corrugated Cartons': ['కార్టన్ పెట్టెలు', 'गत्ते के डिब्बे'],
  'Aluminium Offcuts': ['అల్యూమినియం ముక్కలు', 'एल्युमिनियम टुकड़े'],
  'Blue Bin': ['బ్లూ బిన్', 'नीला बिन'],
  'Green Bin': ['గ్రీన్ బిన్', 'हरा बिन'],
  'Specialist Bin': ['స్పెషలిస్ట్ బిన్', 'विशेषज्ञ बिन'],
  'Black Bin': ['బ్లాక్ బిన్', 'काला बिन'],
  'Dry Recyclables': ['పొడి రీసైకిల్ వస్తువులు', 'सूखा रीसाइक्लेबल कचरा'],
  'Wet / Biodegradable': ['తడి / జీవ విచ్ఛిన్న వ్యర్థాలు', 'गीला / जैविक कचरा'],
  'Controlled / E-Waste': ['నియంత్రిత / ఇ-వ్యర్థాలు', 'नियंत्रित / ई-कचरा'],
  'Residual / Quarantine': ['అవశేష / క్వారంటైన్', 'अवशेष / क्वारंटाइन'],
  'Clean paper, cartons, HDPE/PET plastics, metals, clear glass': ['శుభ్రమైన కాగితం, కార్టన్‌లు, HDPE/PET ప్లాస్టిక్, లోహాలు, స్పష్టమైన గాజు', 'साफ़ कागज़, कार्टन, HDPE/PET प्लास्टिक, धातु, साफ़ कांच'],
  'Uncooked vegetable peels, coffee grounds, food & garden waste': ['ఉడకని కూరగాయల తొక్కలు, కాఫీ పొడి, ఆహార & తోట వ్యర్థాలు', 'कच्चे सब्ज़ी के छिलके, कॉफ़ी अवशेष, भोजन और बगीचे का कचरा'],
  'Batteries, electronics, solvents, biomedical, asbestos — Form 1 only': ['బ్యాటరీలు, ఎలక్ట్రానిక్స్, సాల్వెంట్లు, బయోమెడికల్ — ఫారం 1 మాత్రమే', 'बैटरी, इलेक्ट्रॉनिक्स, सॉल्वेंट, बायोमेडिकल — केवल फ़ॉर्म 1'],
  'Multi-layer pouches, contaminated pulp, mixed unsegregated piles': ['మల్టీ-లేయర్ పౌచ్‌లు, కలుషిత గుజ్జు, వేరు చేయని మిశ్రమ వ్యర్థాలు', 'मल्टी-लेयर पाउच, दूषित लुगदी, मिश्रित अनछँटा कचरा'],
  'Live AI Calibration & Oversight (PostgreSQL)': ['లైవ్ AI కాలిబ్రేషన్ & పర్యవేక్షణ (PostgreSQL)', 'लाइव AI कैलिब्रेशन और निगरानी (PostgreSQL)'],
  'Confidence Histogram (Real DB Runs)': ['నమ్మక స్థాయి గ్రాఫ్ (నిజమైన DB డేటా)', 'विश्वास स्तर हिस्टोग्राम (लाइव DB डेटा)'],
  'Persisted AI Analysis Audit History': ['సేవ్ చేయబడిన AI విశ్లేషణ ఆడిట్ చరిత్ర', 'सहेजा गया AI विश्लेषण ऑडिट इतिहास'],
  'Total Scans': ['మొత్తం స్కాన్లు', 'कुल स्कैन'],
  'Gemini Calls': ['జెమినీ కాల్స్', 'जेमिनी कॉल'],
  'Avg Conf.': ['సగటు నమ్మకం', 'औसत विश्वास'],
  'Human Agree': ['మానవ అంగీకారం', 'मानव सहमति'],
  'Vision Scans': ['విజన్ స్కాన్లు', 'विज़न स्कैन'],
  'Specialist Flags': ['స్పెషలిస్ట్ ఫ్లాగ్‌లు', 'विशेषज्ञ फ़्लैग'],
  'Overrides': ['ఓవర్‌రైడ్‌లు', 'ओवरराइड'],
  'Abstention': ['నిర్ణయ విరామం', 'अनिर्णय दर'],
  'All Domains': ['అన్ని విభాగాలు', 'सभी क्षेत्र'],
  'Refresh': ['రిఫ్రెష్', 'रीफ़्रेश'],
  'Inspect XAI': ['XAI చూడండి', 'XAI देखें'],
  'Code': ['కోడ్', 'कोड'],
  'Domain': ['విభాగం', 'क्षेत्र'],
  'Label': ['లేబుల్', 'लेबल'],
  'Bin / Policy': ['బిన్ / విధానం', 'बिन / नीति'],
  'Conf.': ['నమ్మకం', 'विश्वास'],
  'Feedback': ['అభిప్రాయం', 'प्रतिक्रिया'],
  'Action': ['చర్య', 'कार्रवाई'],
  // Explainable AI Panel
  'Segregation Bin': ['విభజన బిన్', 'पृथक्करण बिन'],
  'Recyclability': ['రీసైక్లింగ్ సామర్థ్యం', 'रीसाइक्लिंग योग्यता'],
  'Est. CO₂ Saved': ['ఆదా అయిన CO₂', 'बचाई गई CO₂'],
  'Est. Market Value': ['అంచనా మార్కెట్ విలువ', 'अनुमानित बाज़ार मूल्य'],
  'Detected Items & Segregation Stream': ['గుర్తించిన వస్తువులు & విభజన ప్రవాహం', 'पहचानी गई वस्तुएँ और पृथक्करण धारा'],
  'Preparation Steps': ['సిద్ధత చర్యలు', 'तैयारी के चरण'],
  'Contamination Risks': ['కలుషిత ప్రమాదాలు', 'संदूषण जोखिम'],
  'Safety & PPE Notes': ['భద్రత & PPE సూచనలు', 'सुरक्षा और PPE नोट्स'],
  'Explainable AI (XAI) Reasoning Trace': ['వివరించగల AI (XAI) తార్కిక క్రమం', 'व्याख्यात्मक AI (XAI) तर्क क्रम'],
  'Why This Decision': ['ఈ నిర్ణయం ఎందుకు?', 'यह निर्णय क्यों?'],
  'Alternatives & Uncertainty': ['ప్రత్యామ్నాయాలు & అనిశ్చితి', 'विकल्प और अनिश्चितता'],
  'What Changes It': ['దీనిని ఏది మార్చుతుంది?', 'इसे क्या बदलता है?'],
  'Feature Attributions': ['కారణ కారకాలు', 'प्रमुख कारक'],
  'Decision Pipeline Trace': ['నిర్ణయ దశల క్రమం', 'निर्णय प्रक्रिया चरण'],
  'Confirm AI': ['AI నిర్ధారించండి', 'AI की पुष्टि करें'],
  'Override Label': ['లేబుల్ మార్చండి', 'लेबल बदलें'],
  'Escalate': ['ఎస్కలేట్ చేయండి', 'एस्कलेट करें'],
  'Proceed to Marketplace': ['మార్కెట్‌ప్లేస్‌కి వెళ్లండి', 'मार्केटप्लेस पर जाएँ'],
  'Route to Municipal Specialist': ['మున్సిపల్ స్పెషలిస్ట్‌కు పంపండి', 'नगर निगम विशेषज्ञ को भेजें'],
  // Marketplace / SectionView & Common Pages
  'Buy / Sell Marketplace': ['కొనండి / అమ్మండి మార్కెట్‌ప్లేస్', 'खरीदें / बेचें मार्केटप्लेस'],
  'List an Item': ['వస్తువును జాబితా చేయండి', 'वस्तु सूचीबद्ध करें'],
  'List for Repair / Recycle': ['మరమ్మతు / రీసైకిల్ కోసం నమోదు చేయండి', 'मरम्मत / रीसाइक्लिंग हेतु सूचीबद्ध करें'],
  'List Organic Waste': ['జీవ వ్యర్థాలను నమోదు చేయండి', 'जैविक कचरा सूचीबद्ध करें'],
  'Report Residual Waste': ['అవశేష వ్యర్థాలను నివేదించండి', 'अवशेष कचरे की रिपोर्ट करें'],
  'Available': ['అందుబాటులో ఉంది', 'उपलब्ध'],
  'Price': ['ధర', 'कीमत'],
  'All materials': ['అన్ని మెటీరియల్స్', 'सभी सामग्री'],
  'QR Handovers & AI Material Screening': ['QR హ్యాండోవర్లు & AI మెటీరియల్ స్క్రీనింగ్', 'QR हैंडओवर और AI सामग्री स्क्रीनिंग'],
  'Explore Supply, Demand & Zones': ['సరఫరా, డిమాండ్ & జోన్‌లను చూడండి', 'आपूर्ति, माँग और ज़ोन देखें'],
  'Buyer Requirements & Supplier Matching': ['కొనుగోలు అవసరాలు & సరఫరాదారుల మ్యాచింగ్', 'खरीदार आवश्यकताएँ और आपूर्तिकर्ता मिलान'],
  'Scale Tickets, Impurity Gate & Independent Review': ['స్కేల్ టికెట్లు, నాణ్యత గేట్ & స్వతంత్ర సమీక్ష', 'स्केल टिकट, अशुद्धता गेट और स्वतंत्र समीक्षा'],
  'Pilot Analytics & Mass Reconciliation': ['పైలట్ గణాంకాలు & బరువు సమీకరణ', 'पायलट विश्लेषण और भार मिलान'],
  'Hazardous Referrals & Civic Ticket Tracking': ['నియంత్రిత రిఫరల్స్ & సివిక్ టికెట్ ట్రాకింగ్', 'नियंत्रित रेफ़रल और नागरिक टिकट ट्रैकिंग'],
  'Bulk C&D Intake & Collector Fleet Tools': ['బల్క్ C&D ఇన్‌టేక్ & కలెక్టర్ ఫ్లీట్ సాధనాలు', 'थोक C&D इनटेक और संग्राहक फ़्लीट उपकरण'],
  'Pilot Framework References (Verify Before Live Use)': ['పైలట్ విధాన సూచనలు (వాడుకకు ముందు ధృవీకరించండి)', 'पायलट नीति संदर्भ (उपयोग से पहले सत्यापित करें)'],
};

interface UiPrefs {
  lang: Lang;
  setLang: (lang: Lang) => void;
  theme: ThemeMode;
  toggleTheme: () => void;
  t: (label: string) => string;
}

const UiPrefsContext = createContext<UiPrefs>({
  lang: 'en',
  setLang: () => undefined,
  theme: 'dark',
  toggleTheme: () => undefined,
  t: (s) => s,
});

function readStored<T extends string>(key: string, allowed: readonly T[], fallback: T): T {
  try {
    const val = localStorage.getItem(key) as T | null;
    if (val && allowed.includes(val)) return val;
  } catch {
    // ignore storage errors
  }
  return fallback;
}

export const UiPreferencesProvider: React.FC<{ children: React.ReactNode }> = ({ children }) => {
  const [lang, setLangState] = useState<Lang>(() => readStored('t2t_lang', ['en', 'te', 'hi'] as const, 'en'));
  const [theme, setTheme] = useState<ThemeMode>(() => readStored('t2t_theme', ['dark', 'light'] as const, 'dark'));

  useEffect(() => {
    const root = document.documentElement;
    if (theme === 'light') {
      root.classList.add('light');
      root.classList.remove('dark');
    } else {
      root.classList.add('dark');
      root.classList.remove('light');
    }
    try {
      localStorage.setItem('t2t_theme', theme);
    } catch {
      // ignore storage errors
    }
  }, [theme]);

  useEffect(() => {
    document.documentElement.lang = lang;
    try {
      localStorage.setItem('t2t_lang', lang);
    } catch {
      // ignore storage errors
    }
  }, [lang]);

  const setLang = (next: Lang) => setLangState(next);
  const toggleTheme = () => setTheme((prev) => (prev === 'dark' ? 'light' : 'dark'));
  const t = (label: string) => {
    if (lang === 'en') return label;
    const row = DICT[label];
    if (!row) return label;
    return lang === 'te' ? row[0] : row[1];
  };

  return (
    <UiPrefsContext.Provider value={{ lang, setLang, theme, toggleTheme, t }}>
      {children}
    </UiPrefsContext.Provider>
  );
};

// eslint-disable-next-line react-refresh/only-export-components
export const useUiPreferences = () => useContext(UiPrefsContext);

export const ThemeToggleButton: React.FC = () => {
  const { theme, toggleTheme, t } = useUiPreferences();
  const isLight = theme === 'light';
  return (
    <button
      type="button"
      onClick={toggleTheme}
      aria-label={isLight ? t('Dark mode') : t('Light mode')}
      title={isLight ? t('Dark mode') : t('Light mode')}
      className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full border border-white/15 bg-white/[0.06] text-white/85 transition hover:border-emerald-400/50 hover:bg-emerald-500/15 hover:text-white cursor-pointer"
    >
      {isLight ? <Moon className="h-4 w-4 text-slate-700" /> : <Sun className="h-4 w-4 text-amber-300" />}
    </button>
  );
};

export const LanguageSelector: React.FC = () => {
  const { lang, setLang } = useUiPreferences();
  return (
    <div
      className="inline-flex h-9 shrink-0 items-center gap-1 rounded-full border border-white/15 bg-white/[0.06] px-2.5 text-xs font-bold text-white/85"
      title="Language"
    >
      <Globe className="h-3.5 w-3.5 shrink-0 text-emerald-400" />
      <select
        aria-label="Language"
        value={lang}
        onChange={(e) => setLang(e.target.value as Lang)}
        className="bg-transparent pr-1 text-[11px] font-extrabold text-inherit outline-none cursor-pointer"
      >
        <option value="en" className="bg-[#0d1417] text-white">EN</option>
        <option value="te" className="bg-[#0d1417] text-white">తెలుగు</option>
        <option value="hi" className="bg-[#0d1417] text-white">हिन्दी</option>
      </select>
    </div>
  );
};
