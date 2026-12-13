import PlLaw.Ext

/-! DU/2001/906: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_906
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/163" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/415" => .uchylony
  | "DU/1997/591" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1279" => .uchylony
  | "DU/1999/139" => .uchylony
  | "DU/1999/412" => .obowiazujacy
  | "DU/1999/934" => .uchylony
  | "DU/2000/1086" => .uchylony
  | "DU/2000/1126" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1314" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/948" => .obowiazujacy
  | "DU/2001/124" => .uchylony
  | "DU/2001/42" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2000/1268"⟩, ⟨3, "DU/2001/42"⟩, ⟨3, "DU/1994/414"⟩, ⟨4, "DU/1999/412"⟩, ⟨4, "DU/2000/136"⟩, ⟨4, "DU/2000/1268"⟩, ⟨4, "DU/2001/42"⟩, ⟨7, "DU/1998/668"⟩, ⟨7, "DU/2000/948"⟩, ⟨7, "DU/2000/1268"⟩, ⟨7, "DU/2000/1314"⟩, ⟨7, "DU/1989/163"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2000/1126"⟩, ⟨3, "DU/2000/1157"⟩, ⟨4, "DU/1999/139"⟩, ⟨4, "DU/1999/1279"⟩, ⟨4, "DU/2000/1157"⟩, ⟨4, "DU/2001/124"⟩, ⟨4, "DU/1994/415"⟩, ⟨7, "DU/1997/591"⟩, ⟨7, "DU/1999/934"⟩, ⟨7, "DU/2000/1086"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_906
