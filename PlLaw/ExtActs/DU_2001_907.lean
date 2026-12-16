import PlLaw.Ext

/-! DU/2001/907: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_907
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/230" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/60" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/983" => .uchylony
  | "DU/1999/690" => .obowiazujacy
  | "DU/2000/704" => .uchylony
  | "DU/2001/906" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1992/86"⟩, ⟨23, "DU/2001/906"⟩, ⟨62, "DU/1995/60"⟩, ⟨84, "DU/1960/168"⟩, ⟨91, "DU/1997/741"⟩, ⟨116, "DU/1994/163"⟩, ⟨118, "DU/1974/141"⟩, ⟨121, "DU/1974/141"⟩, ⟨136, "DU/1999/690"⟩, ⟨149, "DU/2001/574"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨64, "DU/1998/983"⟩, ⟨69, "DU/1997/153"⟩, ⟨78, "DU/1998/1014"⟩, ⟨94, "DU/1994/96"⟩, ⟨109, "DU/1974/230"⟩, ⟨133, "DU/2000/704"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_907
