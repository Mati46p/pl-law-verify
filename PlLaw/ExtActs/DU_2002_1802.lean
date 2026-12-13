import PlLaw.Ext

/-! DU/2002/1802: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1802
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/138" => .uchylony
  | "DU/1998/1014" => .uchylony
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/239" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1071" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2001/1784" => .obowiazujacy
  | "DU/2001/1787" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/924" => .obowiazujacy
  | "DU/2001/961" => .obowiazujacy
  | "DU/2002/1267" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1300" => .uchylony
  | "DU/2002/1685" => .uchylony
  | "DU/2002/206" => .uchylony
  | "DU/2002/363" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1070"⟩, ⟨0, "DU/2001/1787"⟩, ⟨0, "DU/2002/1271"⟩, ⟨7, "DU/1999/360"⟩, ⟨7, "DU/1999/778"⟩, ⟨7, "DU/1999/1255"⟩, ⟨7, "DU/2000/69"⟩, ⟨7, "DU/2000/136"⟩, ⟨7, "DU/2000/1041"⟩, ⟨7, "DU/2000/1315"⟩, ⟨7, "DU/2001/497"⟩, ⟨7, "DU/2001/961"⟩, ⟨7, "DU/2001/1070"⟩, ⟨7, "DU/2001/1116"⟩, ⟨7, "DU/2001/1368"⟩, ⟨7, "DU/2001/1623"⟩, ⟨7, "DU/2002/676"⟩, ⟨7, "DU/2002/1271"⟩, ⟨14, "DU/1999/1255"⟩, ⟨14, "DU/2000/239"⟩, ⟨14, "DU/2001/924"⟩, ⟨14, "DU/2001/1784"⟩, ⟨14, "DU/2002/676"⟩, ⟨14, "DU/2002/1267"⟩, ⟨17, "DU/2001/1071"⟩, ⟨17, "DU/2001/1787"⟩, ⟨17, "DU/2002/1271"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2002/206"⟩, ⟨4, "DU/1985/138"⟩, ⟨7, "DU/1998/1014"⟩, ⟨7, "DU/1999/485"⟩, ⟨7, "DU/2000/550"⟩, ⟨7, "DU/2000/1251"⟩, ⟨7, "DU/2001/499"⟩, ⟨7, "DU/2001/1082"⟩, ⟨7, "DU/2002/363"⟩, ⟨7, "DU/2002/984"⟩, ⟨7, "DU/2002/1300"⟩, ⟨7, "DU/2002/1685"⟩, ⟨14, "DU/2001/1080"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1802
