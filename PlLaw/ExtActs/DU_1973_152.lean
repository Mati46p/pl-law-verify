import PlLaw.Ext

/-! DU/1973/152: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1973_152
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1973/152" => .obowiazujacy
  | "DU/1983/223" => .uchylony
  | "DU/1995/443" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2011/1431" => .obowiazujacy
  | "DU/2013/1247" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/2600" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1973/152"⟩, ⟨1, "DU/1995/443"⟩, ⟨2, "DU/2003/2272"⟩, ⟨3, "DU/2011/1431"⟩, ⟨4, "DU/2013/1247"⟩, ⟨5, "DU/2022/655"⟩, ⟨6, "DU/2022/2600"⟩, ⟨8, "DU/1995/443"⟩, ⟨9, "DU/2003/2272"⟩, ⟨10, "DU/2011/1431"⟩, ⟨11, "DU/2013/1247"⟩, ⟨12, "DU/2022/655"⟩, ⟨13, "DU/2022/2600"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1983/223"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1973_152
