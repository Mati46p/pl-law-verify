import PlLaw.Ext

/-! DU/2020/1068: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1068
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2007/1378" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2020/374"⟩, ⟨8, "DU/1998/887"⟩, ⟨11, "DU/1998/887"⟩, ⟨11, "DU/2004/2135"⟩, ⟨13, "DU/2004/2135"⟩, ⟨46, "DU/2011/1175"⟩, ⟨53, "DU/1964/296"⟩, ⟨53, "DU/1998/887"⟩, ⟨56, "DU/2002/1673"⟩, ⟨58, "DU/1998/887"⟩, ⟨66, "DU/2020/568"⟩, ⟨74, "DU/1998/887"⟩, ⟨75, "DU/1999/636"⟩, ⟨76, "DU/1998/1118"⟩, ⟨79, "DU/2003/2255"⟩, ⟨80, "DU/2003/2255"⟩, ⟨81, "DU/2003/2255"⟩, ⟨82, "DU/2007/1378"⟩, ⟨83, "DU/2007/1378"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2004/1001"⟩, ⟨12, "DU/2004/1001"⟩, ⟨16, "DU/2004/1001"⟩, ⟨18, "DU/2004/1001"⟩, ⟨25, "DU/2004/1001"⟩, ⟨26, "DU/2004/1001"⟩, ⟨38, "DU/2004/1001"⟩, ⟨56, "DU/2004/1001"⟩, ⟨77, "DU/2004/1001"⟩, ⟨87, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1068
