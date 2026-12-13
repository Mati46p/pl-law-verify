import PlLaw.Ext

/-! DU/2006/546: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_546
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1995/483" => .obowiazujacy
  | "DU/1996/143" => .obowiazujacy
  | "DU/1996/54" => .obowiazujacy
  | "DU/1997/1026" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1998/195" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/587" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/472" => .uchylony
  | "DU/2002/1572" => .uchylony
  | "DU/2002/804" => .obowiazujacy
  | "DU/2004/1808" => .uchylony
  | "DU/2004/963" => .obowiazujacy
  | "DU/2005/115" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/1995/483"⟩, ⟨13, "DU/1996/54"⟩, ⟨13, "DU/1996/143"⟩, ⟨13, "DU/1998/195"⟩, ⟨14, "DU/1960/168"⟩, ⟨71, "DU/1999/930"⟩, ⟨72, "DU/2004/963"⟩, ⟨72, "DU/2005/115"⟩, ⟨76, "DU/1999/587"⟩, ⟨76, "DU/2000/1250"⟩, ⟨76, "DU/2001/320"⟩, ⟨76, "DU/2002/804"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨5, "DU/1997/117"⟩, ⟨14, "DU/2000/1071"⟩, ⟨76, "DU/1997/1026"⟩, ⟨76, "DU/1999/1178"⟩, ⟨76, "DU/2001/472"⟩, ⟨76, "DU/2002/1572"⟩, ⟨76, "DU/2004/1808"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_546
