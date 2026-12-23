import PlLaw.Ext

/-! DU/2011/168: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_168
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/291" => .uchylony
  | "DU/2004/622" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1960/168"⟩, ⟨20, "DU/2015/222"⟩, ⟨24, "DU/2001/44"⟩, ⟨51, "DU/2018/1668"⟩, ⟨72, "DU/1985/91"⟩, ⟨73, "DU/2018/1668"⟩, ⟨91, "DU/1960/168"⟩, ⟨168, "DU/2012/1529"⟩, ⟨168, "DU/1960/168"⟩, ⟨242, "DU/1960/168"⟩, ⟨383, "DU/1985/91"⟩, ⟨403, "DU/2004/622"⟩, ⟨405, "DU/2003/873"⟩, ⟨462, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨481, "DU/2004/291"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_168
