import PlLaw.Ext

/-! DU/1997/484: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_484
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1112" => .uchylony
  | "DU/2001/1446" => .uchylony
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/810" => .uchylony
  | "DU/2001/83" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/684" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/827" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨34, "DU/2002/1178"⟩, ⟨43, "DU/2015/238"⟩, ⟨138, "DU/2005/1538"⟩, ⟨177, "DU/1997/939"⟩, ⟨184, "DU/2003/873"⟩, ⟨200, "DU/2014/827"⟩, ⟨200, "DU/1964/93"⟩, ⟨222, "DU/2014/1146"⟩, ⟨224, "DU/2022/1079"⟩, ⟨225, "DU/2023/412"⟩, ⟨228, "DU/2009/1240"⟩, ⟨244, "DU/1994/627"⟩, ⟨266, "DU/2001/320"⟩, ⟨283, "DU/2005/684"⟩, ⟨345, "DU/2020/568"⟩, ⟨345, "DU/2021/2133"⟩, ⟨345, "DU/2022/583"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨265, "DU/2001/83"⟩, ⟨265, "DU/2001/1446"⟩, ⟨265, "DU/2001/810"⟩, ⟨266, "DU/1997/117"⟩, ⟨274, "DU/1998/1112"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_484
