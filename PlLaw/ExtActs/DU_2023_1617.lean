import PlLaw.Ext

/-! DU/2023/1617: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1617
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1980/18" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2019/1509" => .uchylony
  | "DU/2020/695" => .obowiazujacy
  | "DU/2022/1599" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2647" => .uchylony
  | "DU/2023/1516" => .uchylony
  | "DU/2023/201" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2185"⟩, ⟨0, "DU/2010/857"⟩, ⟨7, "DU/1980/18"⟩, ⟨8, "DU/1991/350"⟩, ⟨11, "DU/1997/152"⟩, ⟨12, "DU/2020/695"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1599"⟩, ⟨7, "DU/2019/1509"⟩, ⟨8, "DU/2022/2647"⟩, ⟨11, "DU/2023/1516"⟩, ⟨12, "DU/2023/201"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1617
