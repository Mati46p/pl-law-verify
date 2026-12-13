import PlLaw.Ext

/-! DU/2006/1844: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1844
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/2000/1070" => .uchylony
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/266" => .uchylony
  | "DU/2006/1118" => .uchylony
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1354" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2001/733"⟩, ⟨6, "DU/2004/593"⟩, ⟨9, "DU/1995/654"⟩, ⟨45, "DU/2002/1922"⟩, ⟨45, "DU/2004/1546"⟩, ⟨45, "DU/2006/1354"⟩, ⟨79, "DU/1994/414"⟩, ⟨127, "DU/1995/654"⟩, ⟨130, "DU/2002/1922"⟩, ⟨130, "DU/2004/1546"⟩, ⟨130, "DU/2006/1354"⟩, ⟨131, "DU/2004/593"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/2005/266"⟩, ⟨9, "DU/2000/1070"⟩, ⟨45, "DU/2004/177"⟩, ⟨79, "DU/2006/1118"⟩, ⟨79, "DU/2006/1217"⟩, ⟨127, "DU/2000/1070"⟩, ⟨130, "DU/2004/177"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1844
