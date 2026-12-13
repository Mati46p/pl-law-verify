import PlLaw.Ext

/-! DU/2004/885: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_885
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/158" => .uchylony
  | "DU/1991/178" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1996/410" => .uchylony
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/169" => .uchylony
  | "DU/2001/602" => .uchylony
  | "DU/2002/204" => .uchylony
  | "DU/2003/1029" => .uchylony
  | "DU/2003/108" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨26, "DU/1991/179"⟩, ⟨46, "DU/1997/152"⟩, ⟨78, "DU/1991/179"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/602"⟩, ⟨0, "DU/1996/410"⟩, ⟨13, "DU/1989/158"⟩, ⟨19, "DU/1991/178"⟩, ⟨26, "DU/2003/108"⟩, ⟨46, "DU/2002/204"⟩, ⟨70, "DU/2001/169"⟩, ⟨70, "DU/2003/1029"⟩, ⟨75, "DU/2003/1029"⟩, ⟨77, "DU/1989/158"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_885
