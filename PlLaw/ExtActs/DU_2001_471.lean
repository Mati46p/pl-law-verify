import PlLaw.Ext

/-! DU/2001/471: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_471
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1999/1178" => .uchylony
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/471" => .obowiazujacy
  | "DU/2002/1145" => .obowiazujacy
  | "DU/2003/2020" => .obowiazujacy
  | "DU/2004/292" => .uchylony
  | "DU/2007/1238" => .obowiazujacy
  | "DU/2011/1172" => .uchylony
  | "DU/2011/1378" => .obowiazujacy
  | "DU/2011/690" => .uchylony
  | "DU/2015/1045" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1378"⟩, ⟨0, "DU/2015/1045"⟩, ⟨0, "DU/2001/471"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2002/1145"⟩, ⟨1, "DU/2003/2020"⟩, ⟨3, "DU/2007/1238"⟩, ⟨6, "DU/2002/1145"⟩, ⟨6, "DU/2003/2020"⟩, ⟨8, "DU/2007/1238"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1172"⟩, ⟨2, "DU/2004/292"⟩, ⟨4, "DU/2011/690"⟩, ⟨7, "DU/2004/292"⟩, ⟨9, "DU/2011/690"⟩, ⟨14, "DU/1999/1178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_471
