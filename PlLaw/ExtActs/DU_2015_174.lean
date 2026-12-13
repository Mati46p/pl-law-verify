import PlLaw.Ext

/-! DU/2015/174: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_174
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/31" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2013/330" => .uchylony
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/243" => .uchylony
  | "DU/2014/518" => .uchylony
  | "DU/2014/827" => .obowiazujacy
  | "DU/2014/878" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1991/31"⟩, ⟨70, "DU/1997/741"⟩, ⟨71, "DU/2014/827"⟩, ⟨71, "DU/2014/1198"⟩, ⟨74, "DU/1994/591"⟩, ⟨150, "DU/1991/31"⟩, ⟨151, "DU/1991/31"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨17, "DU/2014/878"⟩, ⟨70, "DU/2014/518"⟩, ⟨71, "DU/2014/243"⟩, ⟨71, "DU/2004/1800"⟩, ⟨74, "DU/2013/330"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_174
