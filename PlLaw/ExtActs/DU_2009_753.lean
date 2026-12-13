import PlLaw.Ext

/-! DU/2009/753: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_753
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1963/169" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1978/130" => .obowiazujacy
  | "DU/1982/80" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1985/49" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1995/713" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/750" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2000/1156" => .uchylony
  | "DU/2000/601" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2001/1590" => .uchylony
  | "DU/2001/1592" => .uchylony
  | "DU/2001/1798" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2002/371" => .uchylony
  | "DU/2003/1002" => .uchylony
  | "DU/2003/1502" => .uchylony
  | "DU/2003/1749" => .uchylony
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/574" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1066" => .uchylony
  | "DU/2005/1458" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/2008" => .uchylony
  | "DU/2005/202" => .obowiazujacy
  | "DU/2005/435" => .uchylony
  | "DU/2005/908" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/693" => .uchylony
  | "DU/2006/851" => .uchylony
  | "DU/2007/427" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2008/271" => .uchylony
  | "DU/2008/728" => .uchylony
  | "DU/2009/120" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1963/169"⟩, ⟨1, "DU/1978/130"⟩, ⟨2, "DU/2004/1206"⟩, ⟨2, "DU/2006/1658"⟩, ⟨2, "DU/2007/427"⟩, ⟨2, "DU/1982/80"⟩, ⟨3, "DU/1984/272"⟩, ⟨4, "DU/1985/49"⟩, ⟨27, "DU/1985/91"⟩, ⟨39, "DU/1991/75"⟩, ⟨40, "DU/1991/131"⟩, ⟨41, "DU/1991/444"⟩, ⟨44, "DU/1995/713"⟩, ⟨54, "DU/1996/622"⟩, ⟨55, "DU/1997/602"⟩, ⟨58, "DU/1997/724"⟩, ⟨63, "DU/1998/578"⟩, ⟨65, "DU/2001/763"⟩, ⟨65, "DU/2001/1798"⟩, ⟨65, "DU/2009/120"⟩, ⟨66, "DU/2001/1381"⟩, ⟨67, "DU/2003/2273"⟩, ⟨69, "DU/2004/593"⟩, ⟨72, "DU/2004/880"⟩, ⟨91, "DU/2004/2135"⟩, ⟨92, "DU/2004/2507"⟩, ⟨104, "DU/2005/202"⟩, ⟨104, "DU/2005/1458"⟩, ⟨104, "DU/2007/1236"⟩, ⟨104, "DU/2009/666"⟩, ⟨107, "DU/2005/1485"⟩, ⟨118, "DU/1974/141"⟩, ⟨119, "DU/2008/1505"⟩, ⟨123, "DU/1974/141"⟩, ⟨129, "DU/1998/576"⟩, ⟨134, "DU/1960/168"⟩, ⟨147, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/2003/1749"⟩, ⟨3, "DU/2000/601"⟩, ⟨4, "DU/2006/851"⟩, ⟨27, "DU/1999/750"⟩, ⟨39, "DU/2002/371"⟩, ⟨40, "DU/2003/1502"⟩, ⟨41, "DU/2005/435"⟩, ⟨44, "DU/2005/1066"⟩, ⟨54, "DU/2005/2008"⟩, ⟨55, "DU/2005/908"⟩, ⟨58, "DU/2003/1002"⟩, ⟨63, "DU/2001/1592"⟩, ⟨64, "DU/2006/693"⟩, ⟨64, "DU/2000/1156"⟩, ⟨66, "DU/2008/271"⟩, ⟨68, "DU/2004/574"⟩, ⟨69, "DU/2008/728"⟩, ⟨91, "DU/2008/1027"⟩, ⟨118, "DU/1998/94"⟩, ⟨129, "DU/2001/1590"⟩, ⟨134, "DU/2000/1071"⟩, ⟨147, "DU/2008/1027"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_753
