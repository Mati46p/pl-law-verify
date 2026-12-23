import PlLaw.Ext

/-! DU/2002/1806: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1806
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/124" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1060" => .obowiazujacy
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/1998/602" => .uchylony
  | "DU/1998/715" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/483" => .uchylony
  | "DU/1999/485" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/2000/1041" => .obowiazujacy
  | "DU/2000/1251" => .uchylony
  | "DU/2000/1315" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2000/550" => .uchylony
  | "DU/2000/69" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1082" => .uchylony
  | "DU/2001/1116" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1590" => .uchylony
  | "DU/2001/1591" => .uchylony
  | "DU/2001/1592" => .uchylony
  | "DU/2001/1593" => .uchylony
  | "DU/2001/1623" => .obowiazujacy
  | "DU/2001/497" => .obowiazujacy
  | "DU/2001/499" => .uchylony
  | "DU/2001/961" => .obowiazujacy
  | "DU/2001/971" => .obowiazujacy
  | "DU/2002/1089" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1300" => .uchylony
  | "DU/2002/1685" => .uchylony
  | "DU/2002/1688" => .obowiazujacy
  | "DU/2002/1802" => .obowiazujacy
  | "DU/2002/220" => .obowiazujacy
  | "DU/2002/363" => .uchylony
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/632" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/922" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/220"⟩, ⟨0, "DU/2002/558"⟩, ⟨0, "DU/2002/1271"⟩, ⟨0, "DU/1990/95"⟩, ⟨11, "DU/1997/679"⟩, ⟨11, "DU/1998/715"⟩, ⟨11, "DU/1998/1126"⟩, ⟨11, "DU/2000/306"⟩, ⟨23, "DU/2002/220"⟩, ⟨23, "DU/2002/558"⟩, ⟨23, "DU/2002/1271"⟩, ⟨23, "DU/2002/1688"⟩, ⟨23, "DU/1998/578"⟩, ⟨28, "DU/2002/220"⟩, ⟨28, "DU/2002/558"⟩, ⟨28, "DU/2002/1271"⟩, ⟨28, "DU/1998/576"⟩, ⟨33, "DU/1998/1060"⟩, ⟨33, "DU/2001/497"⟩, ⟨33, "DU/2001/971"⟩, ⟨33, "DU/2002/220"⟩, ⟨33, "DU/2002/632"⟩, ⟨33, "DU/2002/922"⟩, ⟨33, "DU/2002/1089"⟩, ⟨34, "DU/1999/360"⟩, ⟨34, "DU/1999/778"⟩, ⟨34, "DU/1999/1255"⟩, ⟨34, "DU/2000/69"⟩, ⟨34, "DU/2000/136"⟩, ⟨34, "DU/2000/1041"⟩, ⟨34, "DU/2000/1315"⟩, ⟨34, "DU/2001/497"⟩, ⟨34, "DU/2001/961"⟩, ⟨34, "DU/2001/1070"⟩, ⟨34, "DU/2001/1116"⟩, ⟨34, "DU/2001/1368"⟩, ⟨34, "DU/2001/1623"⟩, ⟨34, "DU/2002/676"⟩, ⟨34, "DU/2002/1271"⟩, ⟨34, "DU/2002/1802"⟩, ⟨35, "DU/2002/1089"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/1591"⟩, ⟨0, "DU/2002/984"⟩, ⟨10, "DU/2001/1593"⟩, ⟨10, "DU/2002/984"⟩, ⟨10, "DU/1990/124"⟩, ⟨11, "DU/1999/483"⟩, ⟨11, "DU/2002/984"⟩, ⟨23, "DU/2001/1592"⟩, ⟨23, "DU/2002/984"⟩, ⟨28, "DU/2001/1590"⟩, ⟨33, "DU/1998/602"⟩, ⟨33, "DU/2002/984"⟩, ⟨34, "DU/1998/1014"⟩, ⟨34, "DU/1999/485"⟩, ⟨34, "DU/2000/550"⟩, ⟨34, "DU/2000/1251"⟩, ⟨34, "DU/2001/499"⟩, ⟨34, "DU/2001/1082"⟩, ⟨34, "DU/2002/363"⟩, ⟨34, "DU/2002/984"⟩, ⟨34, "DU/2002/1300"⟩, ⟨34, "DU/2002/1685"⟩, ⟨35, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1806
