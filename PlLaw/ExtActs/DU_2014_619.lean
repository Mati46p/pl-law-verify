import PlLaw.Ext

/-! DU/2014/619: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_619
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1990/462" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/675" => .uchylony
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/461" => .uchylony
  | "DU/2013/135" => .uchylony
  | "DU/2013/217" => .uchylony
  | "DU/2013/427" => .uchylony
  | "DU/2013/947" => .uchylony
  | "DU/2014/24" => .obowiazujacy
  | "DU/2014/423" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/2135"⟩, ⟨22, "DU/1990/462"⟩, ⟨23, "DU/1997/557"⟩, ⟨24, "DU/2001/1070"⟩, ⟨25, "DU/2008/1570"⟩, ⟨26, "DU/2014/24"⟩, ⟨26, "DU/2014/423"⟩, ⟨26, "DU/2011/654"⟩, ⟨28, "DU/2004/2135"⟩, ⟨29, "DU/2011/887"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2008/1027"⟩, ⟨19, "DU/2012/461"⟩, ⟨19, "DU/1967/220"⟩, ⟨22, "DU/2011/675"⟩, ⟨24, "DU/2013/427"⟩, ⟨25, "DU/2013/947"⟩, ⟨26, "DU/2013/217"⟩, ⟨29, "DU/2013/135"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_619
