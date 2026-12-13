import PlLaw.Ext

/-! DU/2003/1936: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1936
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2000/1156" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/954" => .uchylony
  | "DU/2002/2060" => .obowiazujacy
  | "DU/2002/655" => .uchylony
  | "DU/2003/148" => .uchylony
  | "DU/2003/1864" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨181, "DU/2003/1864"⟩, ⟨223, "DU/1960/168"⟩, ⟨230, "DU/2001/1148"⟩, ⟨230, "DU/2003/1031"⟩, ⟨232, "DU/2002/2060"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨181, "DU/2001/954"⟩, ⟨181, "DU/2002/655"⟩, ⟨212, "DU/2003/148"⟩, ⟨212, "DU/1998/1014"⟩, ⟨223, "DU/2000/1071"⟩, ⟨232, "DU/2000/1156"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1936
