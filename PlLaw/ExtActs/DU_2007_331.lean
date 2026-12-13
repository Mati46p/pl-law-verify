import PlLaw.Ext

/-! DU/2007/331: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2007_331
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1990/124" => .uchylony
  | "DU/1993/202" => .uchylony
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1999/903" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2000/1319" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1196" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1593" => .uchylony
  | "DU/2001/20" => .uchylony
  | "DU/2001/209" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1503" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/27" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2004/533" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/1479" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/2080" => .uchylony
  | "DU/2005/2104" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1832" => .obowiazujacy
  | "DU/2006/1834" => .obowiazujacy
  | "DU/2006/696" => .uchylony
  | "DU/2007/96" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨38, "DU/1964/93"⟩, ⟨43, "DU/1993/211"⟩, ⟨163, "DU/1964/296"⟩, ⟨274, "DU/2001/1148"⟩, ⟨276, "DU/1964/296"⟩, ⟨322, "DU/1960/168"⟩, ⟨364, "DU/1964/296"⟩, ⟨387, "DU/1964/93"⟩, ⟨401, "DU/1997/555"⟩, ⟨473, "DU/1960/168"⟩, ⟨475, "DU/1960/168"⟩, ⟨476, "DU/1964/296"⟩, ⟨488, "DU/1960/168"⟩, ⟨501, "DU/1960/168"⟩, ⟨510, "DU/1960/168"⟩, ⟨541, "DU/2000/1037"⟩, ⟨552, "DU/1960/168"⟩, ⟨616, "DU/2001/1148"⟩, ⟨618, "DU/1964/296"⟩, ⟨619, "DU/2004/2703"⟩, ⟨619, "DU/2005/1111"⟩, ⟨619, "DU/2005/1479"⟩, ⟨621, "DU/1997/769"⟩, ⟨625, "DU/2004/959"⟩, ⟨626, "DU/2001/1196"⟩, ⟨627, "DU/2001/1381"⟩, ⟨628, "DU/2002/1112"⟩, ⟨632, "DU/2002/1204"⟩, ⟨632, "DU/2004/959"⟩, ⟨637, "DU/2005/1111"⟩, ⟨637, "DU/2006/1832"⟩, ⟨638, "DU/2005/1537"⟩, ⟨638, "DU/2006/1119"⟩, ⟨639, "DU/2006/1832"⟩, ⟨640, "DU/2006/1119"⟩, ⟨640, "DU/2006/1834"⟩, ⟨658, "DU/2006/1119"⟩, ⟨658, "DU/2006/1834"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨43, "DU/2003/1503"⟩, ⟨265, "DU/2001/1593"⟩, ⟨265, "DU/1990/124"⟩, ⟨306, "DU/2005/2104"⟩, ⟨322, "DU/2000/1071"⟩, ⟨619, "DU/2004/27"⟩, ⟨620, "DU/1993/202"⟩, ⟨621, "DU/2001/209"⟩, ⟨624, "DU/1999/903"⟩, ⟨625, "DU/2001/20"⟩, ⟨627, "DU/2004/533"⟩, ⟨628, "DU/2006/696"⟩, ⟨632, "DU/2004/1808"⟩, ⟨633, "DU/2003/1151"⟩, ⟨634, "DU/2004/1800"⟩, ⟨638, "DU/2006/1217"⟩, ⟨639, "DU/2006/1217"⟩, ⟨639, "DU/2007/96"⟩, ⟨640, "DU/2005/2080"⟩, ⟨640, "DU/2006/1217"⟩, ⟨640, "DU/2000/1319"⟩, ⟨642, "DU/2000/1319"⟩, ⟨643, "DU/2000/1319"⟩, ⟨644, "DU/2000/1319"⟩, ⟨646, "DU/2000/1319"⟩, ⟨656, "DU/2000/1319"⟩, ⟨657, "DU/2000/1319"⟩, ⟨658, "DU/2005/2080"⟩, ⟨658, "DU/2006/1217"⟩, ⟨658, "DU/2000/1319"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2007_331
