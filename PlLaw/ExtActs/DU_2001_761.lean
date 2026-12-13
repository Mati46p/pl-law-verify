import PlLaw.Ext

/-! DU/2001/761: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_761
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1995/724" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/928" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1158" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/489" => .uchylony
  | "DU/2000/550" => .uchylony
  | "DU/2000/679" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/18" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/475" => .uchylony
  | "DU/2001/563" => .uchylony
  | "DU/2001/634" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨28, "DU/2000/958"⟩, ⟨28, "DU/2000/1268"⟩, ⟨28, "DU/1991/444"⟩, ⟨46, "DU/2000/958"⟩, ⟨46, "DU/2000/1268"⟩, ⟨46, "DU/1991/444"⟩, ⟨49, "DU/1960/168"⟩, ⟨209, "DU/2000/958"⟩, ⟨209, "DU/2000/1268"⟩, ⟨209, "DU/1991/444"⟩, ⟨371, "DU/2000/136"⟩, ⟨371, "DU/2000/718"⟩, ⟨371, "DU/2000/816"⟩, ⟨371, "DU/2000/1158"⟩, ⟨371, "DU/2000/1314"⟩, ⟨371, "DU/2001/18"⟩, ⟨371, "DU/2001/43"⟩, ⟨371, "DU/1997/943"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨28, "DU/2000/679"⟩, ⟨46, "DU/2000/679"⟩, ⟨48, "DU/2001/563"⟩, ⟨48, "DU/1995/724"⟩, ⟨209, "DU/2000/679"⟩, ⟨367, "DU/2000/1157"⟩, ⟨371, "DU/1999/928"⟩, ⟨371, "DU/2000/489"⟩, ⟨371, "DU/2000/550"⟩, ⟨371, "DU/2000/852"⟩, ⟨371, "DU/2001/475"⟩, ⟨371, "DU/2001/634"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_761
