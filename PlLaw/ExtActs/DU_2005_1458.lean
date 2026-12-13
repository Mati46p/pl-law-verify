import PlLaw.Ext

/-! DU/2005/1458: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1458
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/622" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2001/638" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2003/78" => .obowiazujacy
  | "DU/2004/1263" => .uchylony
  | "DU/2004/1266" => .uchylony
  | "DU/2004/2532" => .uchylony
  | "DU/2004/959" => .obowiazujacy
  | "DU/2004/97" => .uchylony
  | "DU/2005/202" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨143, "DU/1996/622"⟩, ⟨180, "DU/2001/627"⟩, ⟨186, "DU/2003/78"⟩, ⟨186, "DU/2004/959"⟩, ⟨209, "DU/2001/639"⟩, ⟨257, "DU/2005/202"⟩, ⟨269, "DU/2001/627"⟩, ⟨270, "DU/2001/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/628"⟩, ⟨179, "DU/2004/2532"⟩, ⟨179, "DU/2000/960"⟩, ⟨186, "DU/2001/638"⟩, ⟨186, "DU/2004/97"⟩, ⟨256, "DU/2004/1263"⟩, ⟨269, "DU/2004/1266"⟩, ⟨269, "DU/2001/628"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1458
