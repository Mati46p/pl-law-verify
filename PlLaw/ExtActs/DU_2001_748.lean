import PlLaw.Ext

/-! DU/2001/748: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_748
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/506" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/414" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/756" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/1001" => .obowiazujacy
  | "DU/1999/1256" => .obowiazujacy
  | "DU/1999/170" => .uchylony
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/802" => .uchylony
  | "DU/1999/885" => .uchylony
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1104" => .obowiazujacy
  | "DU/2000/118" => .obowiazujacy
  | "DU/2000/1249" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/238" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/64" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/668"⟩, ⟨0, "DU/1998/756"⟩, ⟨0, "DU/1998/1118"⟩, ⟨0, "DU/1999/1001"⟩, ⟨0, "DU/2000/136"⟩, ⟨0, "DU/2000/238"⟩, ⟨71, "DU/1998/887"⟩, ⟨71, "DU/1998/1118"⟩, ⟨71, "DU/1999/228"⟩, ⟨71, "DU/1999/636"⟩, ⟨71, "DU/1999/875"⟩, ⟨71, "DU/1999/1256"⟩, ⟨71, "DU/2000/118"⟩, ⟨71, "DU/2000/1041"⟩, ⟨71, "DU/2000/1104"⟩, ⟨71, "DU/2000/1249"⟩, ⟨71, "DU/2001/64"⟩, ⟨71, "DU/2001/459"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1998/414"⟩, ⟨0, "DU/1999/170"⟩, ⟨0, "DU/1999/885"⟩, ⟨0, "DU/1990/506"⟩, ⟨71, "DU/1999/802"⟩, ⟨71, "DU/2001/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_748
