import PlLaw.Ext

/-! DU/1999/412: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_412
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1947/265" => .obowiazujacy
  | "DU/1947/266" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1999/412" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2015/1484" => .uchylony
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2015/1774" => .uchylony
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1890" => .uchylony
  | "DU/2015/199" => .uchylony
  | "DU/2015/355" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1999/412"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2002/1271"⟩, ⟨3, "DU/2003/717"⟩, ⟨4, "DU/2006/1600"⟩, ⟨5, "DU/2015/1485"⟩, ⟨7, "DU/1999/412"⟩, ⟨9, "DU/2002/1271"⟩, ⟨10, "DU/2003/717"⟩, ⟨11, "DU/2006/1600"⟩, ⟨12, "DU/2015/1485"⟩, ⟨39, "DU/1947/265"⟩, ⟨39, "DU/1999/412"⟩, ⟨40, "DU/1947/266"⟩, ⟨52, "DU/2003/717"⟩, ⟨55, "DU/2015/1777"⟩, ⟨55, "DU/1997/741"⟩, ⟨67, "DU/2015/1485"⟩, ⟨73, "DU/1990/179"⟩, ⟨75, "DU/2015/1485"⟩, ⟨78, "DU/2015/1485"⟩, ⟨110, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/1484"⟩, ⟨0, "DU/2015/1890"⟩, ⟨1, "DU/2002/984"⟩, ⟨8, "DU/2002/984"⟩, ⟨52, "DU/2015/199"⟩, ⟨55, "DU/2015/1774"⟩, ⟨73, "DU/2015/355"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_412
