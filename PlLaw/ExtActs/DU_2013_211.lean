import PlLaw.Ext

/-! DU/2013/211: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_211
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/602" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2005/1771" => .obowiazujacy
  | "DU/2006/713" => .uchylony
  | "DU/2007/674" => .obowiazujacy
  | "DU/2009/872" => .uchylony
  | "DU/2011/13" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/804" => .uchylony
  | "DU/2012/1063" => .uchylony
  | "DU/2012/1137" => .uchylony
  | "DU/2012/1448" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨16, "DU/2007/674"⟩, ⟨16, "DU/2007/675"⟩, ⟨16, "DU/2009/1318"⟩, ⟨16, "DU/2011/805"⟩, ⟨17, "DU/2003/789"⟩, ⟨40, "DU/2012/1448"⟩, ⟨40, "DU/1997/602"⟩, ⟨53, "DU/2005/1771"⟩, ⟨53, "DU/2007/1567"⟩, ⟨144, "DU/2011/13"⟩, ⟨144, "DU/2011/1368"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨16, "DU/2011/804"⟩, ⟨40, "DU/2012/1137"⟩, ⟨173, "DU/2006/713"⟩, ⟨173, "DU/2009/872"⟩, ⟨173, "DU/2012/1063"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_211
