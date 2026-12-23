import PlLaw.Ext

/-! DU/2002/1688: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1688
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/1407" => .obowiazujacy
  | "DU/2001/1592" => .uchylony
  | "DU/2001/872" => .uchylony
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2002/1457" => .obowiazujacy
  | "DU/2002/185" => .obowiazujacy
  | "DU/2002/220" => .obowiazujacy
  | "DU/2002/329" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/58" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/731" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/185"⟩, ⟨0, "DU/2002/676"⟩, ⟨0, "DU/2002/731"⟩, ⟨0, "DU/2002/996"⟩, ⟨0, "DU/2002/1271"⟩, ⟨0, "DU/2002/1457"⟩, ⟨0, "DU/1990/179"⟩, ⟨16, "DU/2001/1407"⟩, ⟨16, "DU/2002/329"⟩, ⟨16, "DU/2002/365"⟩, ⟨16, "DU/2002/558"⟩, ⟨16, "DU/2002/804"⟩, ⟨17, "DU/2002/220"⟩, ⟨17, "DU/2002/558"⟩, ⟨17, "DU/2002/1271"⟩, ⟨17, "DU/1998/578"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/58"⟩, ⟨0, "DU/2002/984"⟩, ⟨16, "DU/2001/872"⟩, ⟨16, "DU/1998/577"⟩, ⟨17, "DU/2001/1592"⟩, ⟨17, "DU/2002/984"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1688
