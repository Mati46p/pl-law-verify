import PlLaw.Ext

/-! DU/2006/1834: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1834
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/2000/1319" => .uchylony
  | "DU/2001/636" => .obowiazujacy
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2002/1671" => .uchylony
  | "DU/2002/982" => .uchylony
  | "DU/2003/1502" => .uchylony
  | "DU/2004/1800" => .uchylony
  | "DU/2004/2087" => .uchylony
  | "DU/2004/2441" => .uchylony
  | "DU/2004/962" => .uchylony
  | "DU/2005/1184" => .obowiazujacy
  | "DU/2005/1362" => .uchylony
  | "DU/2005/1494" => .uchylony
  | "DU/2005/1947" => .uchylony
  | "DU/2005/2080" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1399" => .uchylony
  | "DU/2006/934" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2002/1360"⟩, ⟨41, "DU/1991/131"⟩, ⟨44, "DU/1991/335"⟩, ⟨46, "DU/2006/1119"⟩, ⟨47, "DU/2001/636"⟩, ⟨61, "DU/2005/1184"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/2087"⟩, ⟨41, "DU/2003/1502"⟩, ⟨44, "DU/2002/982"⟩, ⟨45, "DU/2005/1947"⟩, ⟨45, "DU/2006/934"⟩, ⟨45, "DU/2006/1217"⟩, ⟨45, "DU/2006/1399"⟩, ⟨45, "DU/1994/96"⟩, ⟨46, "DU/2005/2080"⟩, ⟨46, "DU/2006/1217"⟩, ⟨46, "DU/2000/1319"⟩, ⟨47, "DU/2004/2441"⟩, ⟨47, "DU/2005/1362"⟩, ⟨47, "DU/2005/1494"⟩, ⟨47, "DU/2006/1217"⟩, ⟨60, "DU/2002/1671"⟩, ⟨61, "DU/2004/962"⟩, ⟨62, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1834
