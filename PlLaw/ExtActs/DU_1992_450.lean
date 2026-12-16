import PlLaw.Ext

/-! DU/1992/450: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1992_450
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1992/450" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2017/2303" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1031" => .uchylony
  | "DU/2022/475" => .obowiazujacy
  | "DU/2023/102" => .obowiazujacy
  | "DU/2023/1170" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1457"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1992/450"⟩, ⟨1, "DU/2023/1457"⟩, ⟨29, "DU/2023/1170"⟩, ⟨29, "DU/2001/508"⟩, ⟨105, "DU/2023/102"⟩, ⟨105, "DU/1998/1016"⟩, ⟨222, "DU/2022/475"⟩, ⟨222, "DU/2017/2303"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1031"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1992_450
