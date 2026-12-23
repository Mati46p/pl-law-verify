import PlLaw.Ext

/-! DU/2003/874: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_874
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/162" => .uchylony
  | "DU/1967/110" => .uchylony
  | "DU/1967/220" => .uchylony
  | "DU/1989/104" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/930" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2003/391" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2003/873"⟩, ⟨9, "DU/1989/104"⟩, ⟨10, "DU/1991/31"⟩, ⟨15, "DU/1991/350"⟩, ⟨25, "DU/1991/493"⟩, ⟨26, "DU/1992/86"⟩, ⟨28, "DU/2003/873"⟩, ⟨35, "DU/1993/34"⟩, ⟨39, "DU/1997/43"⟩, ⟨40, "DU/1997/769"⟩, ⟨45, "DU/1997/741"⟩, ⟨49, "DU/1997/943"⟩, ⟨50, "DU/1998/930"⟩, ⟨54, "DU/2003/873"⟩, ⟨59, "DU/2000/959"⟩, ⟨62, "DU/2002/1674"⟩, ⟨73, "DU/2003/873"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1933/162"⟩, ⟨7, "DU/1967/110"⟩, ⟨8, "DU/1967/220"⟩, ⟨36, "DU/1993/50"⟩, ⟨53, "DU/1998/1014"⟩, ⟨58, "DU/2000/960"⟩, ⟨63, "DU/2003/391"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_874
