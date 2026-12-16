import PlLaw.Ext

/-! DU/2017/730: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_730
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/104" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1890" => .uchylony
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1940" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨88, "DU/1990/95"⟩, ⟨89, "DU/2006/1658"⟩, ⟨92, "DU/1990/95"⟩, ⟨113, "DU/1990/95"⟩, ⟨116, "DU/1989/104"⟩, ⟨124, "DU/1998/576"⟩, ⟨186, "DU/1998/576"⟩, ⟨209, "DU/1998/576"⟩, ⟨210, "DU/1997/679"⟩, ⟨245, "DU/2009/1240"⟩, ⟨260, "DU/2024/1572"⟩, ⟨265, "DU/2024/1572"⟩, ⟨267, "DU/1997/926"⟩, ⟨271, "DU/2024/1940"⟩, ⟨273, "DU/2024/1572"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨265, "DU/2003/1966"⟩, ⟨268, "DU/2003/1966"⟩, ⟨269, "DU/2015/1890"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_730
