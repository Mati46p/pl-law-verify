import PlLaw.Ext

/-! DU/2013/1351: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1351
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/2001/298" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2004/1712" => .uchylony
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2010/154" => .uchylony
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1687" => .uchylony
  | "DU/2011/675" => .uchylony
  | "DU/2012/621" => .uchylony
  | "DU/2013/1340" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1990/179"⟩, ⟨3, "DU/1990/462"⟩, ⟨7, "DU/1991/400"⟩, ⟨11, "DU/2002/676"⟩, ⟨14, "DU/2006/708"⟩, ⟨15, "DU/2006/710"⟩, ⟨18, "DU/2010/523"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2011/1687"⟩, ⟨3, "DU/2011/675"⟩, ⟨7, "DU/2013/1340"⟩, ⟨10, "DU/2004/1712"⟩, ⟨10, "DU/2001/298"⟩, ⟨11, "DU/2010/154"⟩, ⟨14, "DU/2012/621"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1351
