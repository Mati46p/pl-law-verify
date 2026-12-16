import PlLaw.Ext

/-! DU/2015/1712: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1712
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2015/1647" => .obowiazujacy
  | "DU/2015/1712" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/41" => .uchylony
  | "DU/2024/628" => .uchylony
  | "DU/2024/722" => .obowiazujacy
  | "DU/2024/850" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/879"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2015/1712"⟩, ⟨1, "DU/2024/879"⟩, ⟨3, "DU/2015/1647"⟩, ⟨3, "DU/2017/158"⟩, ⟨11, "DU/2023/2760"⟩, ⟨11, "DU/2024/879"⟩, ⟨11, "DU/1997/926"⟩, ⟨65, "DU/1997/926"⟩, ⟨94, "DU/1997/926"⟩, ⟨95, "DU/1997/926"⟩, ⟨96, "DU/1997/926"⟩, ⟨99, "DU/1997/926"⟩, ⟨122, "DU/2024/722"⟩, ⟨122, "DU/2005/1538"⟩, ⟨128, "DU/2024/850"⟩, ⟨128, "DU/2024/879"⟩, ⟨128, "DU/1999/930"⟩, ⟨142, "DU/1997/926"⟩, ⟨144, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/41"⟩, ⟨11, "DU/2023/2383"⟩, ⟨128, "DU/2024/628"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1712
