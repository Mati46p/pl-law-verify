import PlLaw.Ext

/-! DU/2002/1287: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1287
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1998/1112" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1196" => .obowiazujacy
  | "DU/2001/1802" => .obowiazujacy
  | "DU/2001/41" => .uchylony
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2002/1826" => .uchylony
  | "DU/2002/2020" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | "DU/2016/1752" => .uchylony
  | "DU/2017/2042" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2020/1427" => .uchylony
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1663" => .obowiazujacy
  | "DU/2020/284" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2020/284"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2002/1287"⟩, ⟨1, "DU/2020/284"⟩, ⟨18, "DU/2001/1802"⟩, ⟨18, "DU/2003/844"⟩, ⟨19, "DU/2020/1663"⟩, ⟨22, "DU/2001/1196"⟩, ⟨155, "DU/2020/1492"⟩, ⟨155, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2042"⟩, ⟨10, "DU/1999/1178"⟩, ⟨18, "DU/1998/1112"⟩, ⟨18, "DU/2001/41"⟩, ⟨18, "DU/2002/1826"⟩, ⟨18, "DU/2002/2020"⟩, ⟨20, "DU/2016/1752"⟩, ⟨155, "DU/2020/1427"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1287
