import PlLaw.Ext

/-! DU/2005/202: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_202
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2002/982" => .uchylony
  | "DU/2003/515" => .uchylony
  | "DU/2005/60" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1997/602"⟩, ⟨16, "DU/1997/602"⟩, ⟨62, "DU/1997/602"⟩, ⟨73, "DU/1997/602"⟩, ⟨99, "DU/1997/926"⟩, ⟨111, "DU/1997/602"⟩, ⟨133, "DU/1997/602"⟩, ⟨181, "DU/1997/602"⟩, ⟨217, "DU/2001/627"⟩, ⟨257, "DU/1991/335"⟩, ⟨258, "DU/1991/350"⟩, ⟨259, "DU/1992/86"⟩, ⟨260, "DU/1997/602"⟩, ⟨277, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2003/515"⟩, ⟨99, "DU/2005/60"⟩, ⟨144, "DU/2001/628"⟩, ⟨145, "DU/2001/628"⟩, ⟨189, "DU/2001/628"⟩, ⟨204, "DU/2001/628"⟩, ⟨257, "DU/2002/982"⟩, ⟨258, "DU/2000/176"⟩, ⟨259, "DU/2000/654"⟩, ⟨260, "DU/2003/515"⟩, ⟨284, "DU/2001/628"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_202
