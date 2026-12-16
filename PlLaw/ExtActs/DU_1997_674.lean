import PlLaw.Ext

/-! DU/1997/674: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_674
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1996/521" => .obowiazujacy
  | "DU/1997/674" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2019/1231" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2227" => .obowiazujacy
  | "DU/2020/288" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/1997/674"⟩, ⟨0, "DU/2019/2227"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2019/2227"⟩, ⟨5, "DU/1996/521"⟩, ⟨77, "DU/2020/288"⟩, ⟨77, "DU/1994/83"⟩, ⟨87, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨77, "DU/2019/1231"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_674
