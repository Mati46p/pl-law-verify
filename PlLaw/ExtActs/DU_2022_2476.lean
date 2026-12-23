import PlLaw.Ext

/-! DU/2022/2476: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2476
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/214" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2022/1009" => .uchylony
  | "DU/2022/1079" => .obowiazujacy
  | "DU/2022/1115" => .obowiazujacy
  | "DU/2022/1265" => .obowiazujacy
  | "DU/2022/1626" => .uchylony
  | "DU/2022/1732" => .uchylony
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2189" => .uchylony
  | "DU/2022/240" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/1079"⟩, ⟨0, "DU/2022/1115"⟩, ⟨0, "DU/2022/1265"⟩, ⟨0, "DU/2022/1933"⟩, ⟨0, "DU/2022/2185"⟩, ⟨0, "DU/1998/887"⟩, ⟨11, "DU/1994/214"⟩, ⟨12, "DU/2022/2140"⟩, ⟨12, "DU/1999/636"⟩, ⟨17, "DU/2003/1268"⟩, ⟨23, "DU/2002/1673"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1009"⟩, ⟨11, "DU/2022/1626"⟩, ⟨12, "DU/2022/1732"⟩, ⟨17, "DU/2022/240"⟩, ⟨23, "DU/2022/2189"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2476
