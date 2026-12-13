import PlLaw.Ext

/-! DU/2012/664: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_664
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2004/1712" => .uchylony
  | "DU/2004/66" => .uchylony
  | "DU/2004/67" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2009/1227" => .uchylony
  | "DU/2009/68" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1280" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2011/1687" => .uchylony
  | "DU/2011/675" => .uchylony
  | "DU/2012/621" => .uchylony
  | "DU/2012/627" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/36"⟩, ⟨5, "DU/1994/214"⟩, ⟨10, "DU/2011/1280"⟩, ⟨10, "DU/2011/1371"⟩, ⟨10, "DU/2012/627"⟩, ⟨10, "DU/1990/179"⟩, ⟨13, "DU/1990/462"⟩, ⟨16, "DU/1991/400"⟩, ⟨21, "DU/1998/1118"⟩, ⟨23, "DU/2012/627"⟩, ⟨23, "DU/2006/708"⟩, ⟨24, "DU/2010/523"⟩, ⟨29, "DU/1994/214"⟩, ⟨29, "DU/1990/462"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2004/66"⟩, ⟨5, "DU/2004/67"⟩, ⟨10, "DU/2011/1687"⟩, ⟨13, "DU/2011/675"⟩, ⟨16, "DU/2009/68"⟩, ⟨21, "DU/2009/1227"⟩, ⟨22, "DU/2004/1712"⟩, ⟨22, "DU/2001/298"⟩, ⟨23, "DU/2012/621"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_664
