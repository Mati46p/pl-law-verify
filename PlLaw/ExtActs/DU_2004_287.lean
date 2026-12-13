import PlLaw.Ext

/-! DU/2004/287: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_287
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1999/483" => .uchylony
  | "DU/2001/872" => .uchylony
  | "DU/2004/145" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨72, "DU/1974/141"⟩, ⟨153, "DU/1960/168"⟩, ⟨154, "DU/1960/168"⟩, ⟨186, "DU/1974/141"⟩, ⟨204, "DU/1974/141"⟩, ⟨279, "DU/1960/168"⟩, ⟨372, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2004/145"⟩, ⟨293, "DU/2004/145"⟩, ⟨356, "DU/2001/872"⟩, ⟨356, "DU/1998/577"⟩, ⟨359, "DU/1999/483"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_287
