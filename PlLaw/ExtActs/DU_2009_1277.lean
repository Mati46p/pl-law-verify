import PlLaw.Ext

/-! DU/2009/1277: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1277
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1994/398" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/494" => .uchylony
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2001/1067" => .uchylony
  | "DU/2001/1403" => .uchylony
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/609" => .uchylony
  | "DU/2002/1827" => .uchylony
  | "DU/2003/199" => .uchylony
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | "DU/2005/1204" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | "DU/2007/437" => .uchylony
  | "DU/2008/1427" => .uchylony
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1996/492"⟩, ⟨40, "DU/1981/101"⟩, ⟨41, "DU/2004/959"⟩, ⟨41, "DU/2005/1204"⟩, ⟨41, "DU/1994/398"⟩, ⟨44, "DU/1996/492"⟩, ⟨45, "DU/1997/943"⟩, ⟨55, "DU/2001/1800"⟩, ⟨64, "DU/2004/1206"⟩, ⟨79, "DU/1974/141"⟩, ⟨80, "DU/2008/1505"⟩, ⟨80, "DU/2009/1241"⟩, ⟨96, "DU/1974/141"⟩, ⟨99, "DU/2001/1800"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2003/199"⟩, ⟨41, "DU/2001/609"⟩, ⟨44, "DU/2003/199"⟩, ⟨45, "DU/2007/437"⟩, ⟨55, "DU/2001/1067"⟩, ⟨55, "DU/2002/1827"⟩, ⟨55, "DU/2008/1427"⟩, ⟨58, "DU/2001/1403"⟩, ⟨65, "DU/2005/2104"⟩, ⟨79, "DU/1998/94"⟩, ⟨83, "DU/2001/1403"⟩, ⟨85, "DU/2001/1403"⟩, ⟨99, "DU/1996/494"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1277
