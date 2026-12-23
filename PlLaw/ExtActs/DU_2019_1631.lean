import PlLaw.Ext

/-! DU/2019/1631: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1631
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1990/344" => .uchylony
  | "DU/1996/62" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2018/473" => .uchylony
  | "DU/2019/1145" => .uchylony
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/2018/2448"⟩, ⟨1, "DU/2019/125"⟩, ⟨1, "DU/2019/730"⟩, ⟨1, "DU/2003/1152"⟩, ⟨2, "DU/2003/1152"⟩, ⟨3, "DU/2019/1495"⟩, ⟨3, "DU/2003/1152"⟩, ⟨3, "DU/1964/93"⟩, ⟨9, "DU/2003/1152"⟩, ⟨10, "DU/1964/93"⟩, ⟨12, "DU/2003/1152"⟩, ⟨14, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1996/62"⟩, ⟨1, "DU/2018/473"⟩, ⟨1, "DU/1990/344"⟩, ⟨2, "DU/1990/344"⟩, ⟨3, "DU/2019/1145"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1631
