import PlLaw.Ext

/-! DU/2001/44: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_44
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1996/584" => .uchylony
  | "DU/1997/783" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1191" => .uchylony
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/293" => .uchylony
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/991" => .uchylony
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/19" => .uchylony
  | "DU/2001/43" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨96, "DU/1960/168"⟩, ⟨216, "DU/2000/136"⟩, ⟨216, "DU/2000/718"⟩, ⟨216, "DU/2000/816"⟩, ⟨216, "DU/2000/1158"⟩, ⟨216, "DU/2000/1314"⟩, ⟨216, "DU/2001/18"⟩, ⟨216, "DU/2001/43"⟩, ⟨216, "DU/1997/943"⟩, ⟨224, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨171, "DU/2000/489"⟩, ⟨215, "DU/1997/783"⟩, ⟨216, "DU/1999/928"⟩, ⟨216, "DU/2000/489"⟩, ⟨216, "DU/2000/550"⟩, ⟨216, "DU/2000/852"⟩, ⟨225, "DU/2000/293"⟩, ⟨225, "DU/2000/991"⟩, ⟨225, "DU/2000/1191"⟩, ⟨225, "DU/2001/19"⟩, ⟨225, "DU/1996/584"⟩, ⟨234, "DU/2000/293"⟩, ⟨234, "DU/2000/991"⟩, ⟨234, "DU/2000/1191"⟩, ⟨234, "DU/2001/19"⟩, ⟨235, "DU/1996/584"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_44
