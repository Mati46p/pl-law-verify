import PlLaw.Ext

/-! DU/2022/1751: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1751
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/689" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2022/1015" => .uchylony
  | "DU/2022/1301" => .obowiazujacy
  | "DU/2022/1599" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/1692" => .obowiazujacy
  | "DU/2022/1725" => .obowiazujacy
  | "DU/2022/1747" => .obowiazujacy
  | "DU/2022/888" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1999/689"⟩, ⟨3, "DU/2022/1301"⟩, ⟨3, "DU/2009/1540"⟩, ⟨5, "DU/2022/1692"⟩, ⟨5, "DU/2022/1725"⟩, ⟨5, "DU/2022/1747"⟩, ⟨5, "DU/2009/1240"⟩, ⟨6, "DU/2010/857"⟩, ⟨7, "DU/2009/1240"⟩, ⟨8, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1015"⟩, ⟨3, "DU/2022/888"⟩, ⟨5, "DU/2022/1634"⟩, ⟨6, "DU/2022/1599"⟩, ⟨7, "DU/2022/1015"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1751
