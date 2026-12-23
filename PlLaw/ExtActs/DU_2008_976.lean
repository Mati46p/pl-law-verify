import PlLaw.Ext

/-! DU/2008/976: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_976
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1999/999" => .obowiazujacy
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/25" => .obowiazujacy
  | "DU/2001/84" => .uchylony
  | "DU/2001/953" => .uchylony
  | "DU/2002/1360" => .obowiazujacy
  | "DU/2003/2275" => .uchylony
  | "DU/2004/2087" => .uchylony
  | "DU/2004/893" => .uchylony
  | "DU/2004/896" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1217" => .uchylony
  | "DU/2006/1218" => .uchylony
  | "DU/2006/1585" => .uchylony
  | "DU/2006/1600" => .obowiazujacy
  | "DU/2007/1170" => .obowiazujacy
  | "DU/2007/1206" => .obowiazujacy
  | "DU/2007/1238" => .obowiazujacy
  | "DU/2007/215" => .uchylony
  | "DU/2007/331" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2007/660" => .obowiazujacy
  | "DU/2007/818" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2001/25"⟩, ⟨23, "DU/1982/214"⟩, ⟨24, "DU/1999/999"⟩, ⟨27, "DU/2006/1600"⟩, ⟨27, "DU/2007/818"⟩, ⟨27, "DU/2007/1170"⟩, ⟨27, "DU/2001/1189"⟩, ⟨28, "DU/2002/1360"⟩, ⟨44, "DU/2005/565"⟩, ⟨44, "DU/2007/1238"⟩, ⟨46, "DU/2006/1200"⟩, ⟨55, "DU/2007/331"⟩, ⟨55, "DU/2007/660"⟩, ⟨55, "DU/2007/1206"⟩, ⟨59, "DU/2007/343"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨23, "DU/2001/953"⟩, ⟨25, "DU/2001/84"⟩, ⟨26, "DU/2001/1050"⟩, ⟨27, "DU/2006/1585"⟩, ⟨28, "DU/2004/2087"⟩, ⟨36, "DU/2003/2275"⟩, ⟨36, "DU/2007/215"⟩, ⟨43, "DU/2004/893"⟩, ⟨44, "DU/2004/896"⟩, ⟨45, "DU/2006/1218"⟩, ⟨74, "DU/2006/1218"⟩, ⟨76, "DU/2006/1217"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_976
