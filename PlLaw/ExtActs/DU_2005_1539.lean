import PlLaw.Ext

/-! DU/2005/1539: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1539
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1993/82" => .obowiazujacy
  | "DU/1994/2" => .uchylony
  | "DU/1994/473" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/592" => .uchylony
  | "DU/1995/420" => .uchylony
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1319" => .uchylony
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/1196" => .obowiazujacy
  | "DU/2001/1300" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/24" => .obowiazujacy
  | "DU/2001/359" => .uchylony
  | "DU/2001/679" => .uchylony
  | "DU/2002/1397" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/694" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1840" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/804" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | "DU/2003/919" => .uchylony
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1492" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/2155" => .obowiazujacy
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/2782" => .obowiazujacy
  | "DU/2004/533" => .uchylony
  | "DU/2004/871" => .obowiazujacy
  | "DU/2005/1108" => .uchylony
  | "DU/2005/1110" => .obowiazujacy
  | "DU/2005/1199" => .obowiazujacy
  | "DU/2005/1259" => .uchylony
  | "DU/2005/1315" => .obowiazujacy
  | "DU/2005/1362" => .uchylony
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/264" => .uchylony
  | "DU/2005/719" => .obowiazujacy
  | "DU/2005/937" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2005/1538"⟩, ⟨7, "DU/1997/939"⟩, ⟨43, "DU/2005/1537"⟩, ⟨44, "DU/2005/1537"⟩, ⟨61, "DU/2003/873"⟩, ⟨73, "DU/1994/591"⟩, ⟨301, "DU/2000/1037"⟩, ⟨414, "DU/1960/168"⟩, ⟨444, "DU/2000/1037"⟩, ⟨507, "DU/2004/871"⟩, ⟨507, "DU/2005/719"⟩, ⟨507, "DU/2005/1538"⟩, ⟨572, "DU/2000/1037"⟩, ⟨574, "DU/1994/591"⟩, ⟨583, "DU/2000/1037"⟩, ⟨621, "DU/1994/591"⟩, ⟨641, "DU/2000/1037"⟩, ⟨648, "DU/2000/1037"⟩, ⟨664, "DU/2005/1537"⟩, ⟨739, "DU/1993/82"⟩, ⟨740, "DU/2005/1110"⟩, ⟨741, "DU/1994/473"⟩, ⟨742, "DU/1994/591"⟩, ⟨760, "DU/1996/561"⟩, ⟨764, "DU/1997/940"⟩, ⟨765, "DU/1998/887"⟩, ⟨768, "DU/2000/948"⟩, ⟨769, "DU/2000/1037"⟩, ⟨777, "DU/2005/1538"⟩, ⟨779, "DU/2001/24"⟩, ⟨779, "DU/2001/1118"⟩, ⟨779, "DU/2004/1492"⟩, ⟨779, "DU/2005/1315"⟩, ⟨781, "DU/2001/1196"⟩, ⟨782, "DU/2001/1381"⟩, ⟨783, "DU/2003/535"⟩, ⟨796, "DU/2003/1840"⟩, ⟨796, "DU/2004/1291"⟩, ⟨796, "DU/2004/2703"⟩, ⟨800, "DU/2004/1546"⟩, ⟨800, "DU/2005/719"⟩, ⟨800, "DU/2005/1537"⟩, ⟨800, "DU/2005/1538"⟩, ⟨821, "DU/2004/2155"⟩, ⟨822, "DU/2004/2782"⟩, ⟨826, "DU/2005/1199"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2002/665"⟩, ⟨73, "DU/2002/694"⟩, ⟨414, "DU/2000/1071"⟩, ⟨451, "DU/2001/359"⟩, ⟨451, "DU/1994/592"⟩, ⟨593, "DU/1994/592"⟩, ⟨740, "DU/2005/264"⟩, ⟨740, "DU/2005/1259"⟩, ⟨740, "DU/2005/1362"⟩, ⟨740, "DU/1994/2"⟩, ⟨742, "DU/2002/694"⟩, ⟨754, "DU/2001/1300"⟩, ⟨754, "DU/1995/420"⟩, ⟨760, "DU/2002/1397"⟩, ⟨764, "DU/2003/919"⟩, ⟨777, "DU/2000/1191"⟩, ⟨777, "DU/2004/1808"⟩, ⟨778, "DU/2003/804"⟩, ⟨778, "DU/2000/1319"⟩, ⟨780, "DU/2001/679"⟩, ⟨782, "DU/2004/533"⟩, ⟨786, "DU/2003/1151"⟩, ⟨797, "DU/2004/177"⟩, ⟨826, "DU/2005/937"⟩, ⟨826, "DU/2005/1108"⟩, ⟨826, "DU/2005/1362"⟩, ⟨826, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1539
