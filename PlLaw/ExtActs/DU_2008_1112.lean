import PlLaw.Ext

/-! DU/2008/1112: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1112
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/110" => .obowiazujacy
  | "DU/2003/1175" => .uchylony
  | "DU/2003/1936" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/2104" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1920/178"⟩, ⟨1, "DU/1991/24"⟩, ⟨2, "DU/1996/475"⟩, ⟨3, "DU/1997/348"⟩, ⟨6, "DU/1997/740"⟩, ⟨7, "DU/1997/884"⟩, ⟨13, "DU/2002/110"⟩, ⟨16, "DU/2002/1069"⟩, ⟨21, "DU/2003/592"⟩, ⟨25, "DU/2003/1936"⟩, ⟨29, "DU/2005/1111"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨10, "DU/2001/679"⟩, ⟨22, "DU/2003/1175"⟩, ⟨28, "DU/2005/2104"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1112
