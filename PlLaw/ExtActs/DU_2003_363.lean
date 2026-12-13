import PlLaw.Ext

/-! DU/2003/363: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_363
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1946/367" => .uchylony
  | "DU/1947/251" => .uchylony
  | "DU/1954/105" => .uchylony
  | "DU/1961/126" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1965/311" => .uchylony
  | "DU/1982/147" => .obowiazujacy
  | "DU/1986/141" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1361" => .uchylony
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1787" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1387" => .obowiazujacy
  | "DU/2002/1802" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2001/1368"⟩, ⟨10, "DU/2002/1387"⟩, ⟨10, "DU/1982/147"⟩, ⟨15, "DU/1982/147"⟩, ⟨20, "DU/1982/147"⟩, ⟨29, "DU/1947/192"⟩, ⟨30, "DU/1986/141"⟩, ⟨33, "DU/1964/296"⟩, ⟨68, "DU/2001/1070"⟩, ⟨68, "DU/2001/1787"⟩, ⟨68, "DU/2002/1271"⟩, ⟨68, "DU/2002/1802"⟩, ⟨70, "DU/1998/1125"⟩, ⟨70, "DU/2001/1070"⟩, ⟨77, "DU/1964/296"⟩, ⟨80, "DU/2001/1368"⟩, ⟨80, "DU/2002/1387"⟩, ⟨80, "DU/1982/147"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/2001/1361"⟩, ⟨29, "DU/1946/367"⟩, ⟨29, "DU/1947/251"⟩, ⟨29, "DU/1954/105"⟩, ⟨29, "DU/1961/126"⟩, ⟨29, "DU/1965/311"⟩, ⟨68, "DU/2002/2052"⟩, ⟨80, "DU/2001/1361"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_363
