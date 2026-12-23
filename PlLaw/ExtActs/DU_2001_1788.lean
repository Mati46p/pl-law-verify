import PlLaw.Ext

/-! DU/2001/1788: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1788
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/75" => .obowiazujacy
  | "DU/1994/537" => .obowiazujacy
  | "DU/1996/395" => .obowiazujacy
  | "DU/1997/950" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/622" => .uchylony
  | "DU/2001/968" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/204"⟩, ⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/1999/360"⟩, ⟨0, "DU/1999/862"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2001/1070"⟩, ⟨0, "DU/1991/75"⟩, ⟨7, "DU/2001/968"⟩, ⟨7, "DU/1994/537"⟩, ⟨14, "DU/1996/395"⟩, ⟨14, "DU/1998/1118"⟩, ⟨14, "DU/1999/257"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1997/950"⟩, ⟨7, "DU/2001/622"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1788
