import PlLaw.Ext

/-! DU/2009/97: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_97
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/473" => .uchylony
  | "DU/2001/628" => .uchylony
  | "DU/2001/636" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/811" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1154" => .uchylony
  | "DU/2003/1188" => .uchylony
  | "DU/2003/2275" => .uchylony
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/145" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/1808" => .uchylony
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/574" => .uchylony
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2005/1249" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2005/289" => .uchylony
  | "DU/2006/1045" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨38, "DU/1985/49"⟩, ⟨41, "DU/1991/335"⟩, ⟨46, "DU/1991/400"⟩, ⟨59, "DU/1993/34"⟩, ⟨61, "DU/1994/414"⟩, ⟨65, "DU/1995/439"⟩, ⟨96, "DU/1997/602"⟩, ⟨102, "DU/1997/769"⟩, ⟨111, "DU/1997/934"⟩, ⟨117, "DU/1997/939"⟩, ⟨120, "DU/1997/926"⟩, ⟨149, "DU/1964/93"⟩, ⟨195, "DU/2000/1250"⟩, ⟨198, "DU/1964/93"⟩, ⟨200, "DU/2001/18"⟩, ⟨201, "DU/2001/25"⟩, ⟨226, "DU/2001/44"⟩, ⟨231, "DU/2001/636"⟩, ⟨293, "DU/2001/747"⟩, ⟨295, "DU/2001/811"⟩, ⟨331, "DU/2002/1112"⟩, ⟨336, "DU/2002/1178"⟩, ⟨363, "DU/2002/1360"⟩, ⟨367, "DU/2003/789"⟩, ⟨525, "DU/1960/168"⟩, ⟨543, "DU/2004/287"⟩, ⟨572, "DU/2004/880"⟩, ⟨573, "DU/2004/881"⟩, ⟨587, "DU/2004/1546"⟩, ⟨610, "DU/2005/1249"⟩, ⟨614, "DU/2005/1485"⟩, ⟨615, "DU/2005/1537"⟩, ⟨638, "DU/2006/708"⟩, ⟨641, "DU/2006/1045"⟩, ⟨642, "DU/2006/1200"⟩, ⟨649, "DU/2007/331"⟩, ⟨665, "DU/1990/95"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨45, "DU/2004/1807"⟩, ⟨46, "DU/2004/1807"⟩, ⟨58, "DU/2004/1807"⟩, ⟨59, "DU/2004/1807"⟩, ⟨60, "DU/1994/96"⟩, ⟨63, "DU/2004/1807"⟩, ⟨99, "DU/2004/1807"⟩, ⟨101, "DU/2004/1807"⟩, ⟨130, "DU/2004/1807"⟩, ⟨139, "DU/2004/1807"⟩, ⟨185, "DU/1999/1178"⟩, ⟨217, "DU/2004/1807"⟩, ⟨228, "DU/2004/1807"⟩, ⟨229, "DU/2001/473"⟩, ⟨230, "DU/2001/628"⟩, ⟨230, "DU/2004/1807"⟩, ⟨291, "DU/2004/1807"⟩, ⟨306, "DU/2004/1807"⟩, ⟨330, "DU/2004/1807"⟩, ⟨335, "DU/2004/1807"⟩, ⟨370, "DU/2003/1151"⟩, ⟨377, "DU/2003/1154"⟩, ⟨455, "DU/2004/1807"⟩, ⟨534, "DU/2003/1188"⟩, ⟨539, "DU/2004/145"⟩, ⟨540, "DU/2003/2275"⟩, ⟨568, "DU/2004/574"⟩, ⟨571, "DU/2004/1807"⟩, ⟨572, "DU/2004/1807"⟩, ⟨585, "DU/2004/1807"⟩, ⟨588, "DU/2004/1808"⟩, ⟨597, "DU/2004/1800"⟩, ⟨606, "DU/2004/1807"⟩, ⟨607, "DU/2005/289"⟩, ⟨609, "DU/2004/1807"⟩, ⟨637, "DU/2004/1807"⟩, ⟨640, "DU/2004/1807"⟩, ⟨648, "DU/2004/1807"⟩, ⟨660, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_97
