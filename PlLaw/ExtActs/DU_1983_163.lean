import PlLaw.Ext

/-! DU/1983/163: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1983_163
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1950/52" => .uchylony
  | "DU/1955/134" => .uchylony
  | "DU/1965/91" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/216" => .uchylony
  | "DU/1983/163" => .obowiazujacy
  | "DU/1985/162" => .uchylony
  | "DU/1996/110" => .obowiazujacy
  | "DU/1998/717" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1405" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1172" => .uchylony
  | "DU/2011/1378" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1378"⟩, ⟨0, "DU/1983/163"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/1996/110"⟩, ⟨3, "DU/1998/717"⟩, ⟨4, "DU/2001/1405"⟩, ⟨4, "DU/2002/253"⟩, ⟨5, "DU/2010/1228"⟩, ⟨8, "DU/1996/110"⟩, ⟨9, "DU/1998/717"⟩, ⟨10, "DU/2001/1405"⟩, ⟨10, "DU/2002/253"⟩, ⟨11, "DU/2010/1228"⟩, ⟨77, "DU/1974/141"⟩, ⟨78, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1172"⟩, ⟨1, "DU/1985/162"⟩, ⟨7, "DU/1985/162"⟩, ⟨112, "DU/1982/216"⟩, ⟨115, "DU/1955/134"⟩, ⟨115, "DU/1965/91"⟩, ⟨115, "DU/1950/52"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1983_163
