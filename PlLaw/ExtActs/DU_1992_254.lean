import PlLaw.Ext

/-! DU/1992/254: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1992_254
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/436" => .uchylony
  | "DU/1959/70" => .uchylony
  | "DU/1960/64" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1970/134" => .uchylony
  | "DU/1972/341" => .uchylony
  | "DU/1974/117" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/180" => .uchylony
  | "DU/1990/385" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/492" => .uchylony
  | "DU/1991/75" => .obowiazujacy
  | "DU/1996/350" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2014/1863" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2026/1556" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨9, "DU/2026/1556"⟩, ⟨29, "DU/2016/1947"⟩, ⟨58, "DU/2014/1863"⟩, ⟨78, "DU/2017/59"⟩, ⟨87, "DU/1974/117"⟩, ⟨88, "DU/1991/75"⟩, ⟨89, "DU/2011/1203"⟩, ⟨90, "DU/1996/350"⟩, ⟨111, "DU/1982/19"⟩, ⟨112, "DU/1982/214"⟩, ⟨114, "DU/1990/179"⟩, ⟨117, "DU/1990/462"⟩, ⟨118, "DU/1991/400"⟩, ⟨119, "DU/1991/444"⟩, ⟨121, "DU/1991/425"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨105, "DU/1959/70"⟩, ⟨106, "DU/1959/436"⟩, ⟨107, "DU/1960/64"⟩, ⟨108, "DU/1967/220"⟩, ⟨109, "DU/1970/134"⟩, ⟨110, "DU/1972/341"⟩, ⟨113, "DU/1985/170"⟩, ⟨115, "DU/1990/180"⟩, ⟨116, "DU/1990/385"⟩, ⟨120, "DU/1991/492"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1992_254
