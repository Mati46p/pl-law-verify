import PlLaw.Ext

/-! DU/2000/1249: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_1249
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/384" => .uchylony
  | "DU/2000/550" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1995/702"⟩, ⟨1, "DU/1997/776"⟩, ⟨1, "DU/1997/1082"⟩, ⟨1, "DU/1998/628"⟩, ⟨1, "DU/1998/668"⟩, ⟨1, "DU/1998/887"⟩, ⟨1, "DU/1998/1019"⟩, ⟨1, "DU/1998/1118"⟩, ⟨1, "DU/1999/486"⟩, ⟨1, "DU/1999/1001"⟩, ⟨1, "DU/1999/1101"⟩, ⟨1, "DU/1999/1280"⟩, ⟨7, "DU/1998/887"⟩, ⟨7, "DU/1998/1118"⟩, ⟨7, "DU/1999/228"⟩, ⟨7, "DU/1999/636"⟩, ⟨7, "DU/1999/875"⟩, ⟨7, "DU/1999/1256"⟩, ⟨7, "DU/2000/118"⟩, ⟨7, "DU/2000/1041"⟩, ⟨7, "DU/2000/1104"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/2000/550"⟩, ⟨7, "DU/1999/802"⟩, ⟨20, "DU/2000/384"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_1249
