import PlLaw.Ext

/-! DU/2009/1317: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1317
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1991/91" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2002/1059" => .uchylony
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1505" => .uchylony
  | "DU/2003/424" => .uchylony
  | "DU/2004/2681" => .uchylony
  | "DU/2004/65" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/60" => .uchylony
  | "DU/2006/673" => .uchylony
  | "DU/2008/1112" => .obowiazujacy
  | "DU/2008/1158" => .uchylony
  | "DU/2008/443" => .uchylony
  | "DU/2009/1188" => .uchylony
  | "DU/2009/286" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨91, "DU/1982/124"⟩, ⟨92, "DU/1982/145"⟩, ⟨93, "DU/1983/173"⟩, ⟨100, "DU/2009/286"⟩, ⟨100, "DU/1991/91"⟩, ⟨102, "DU/1995/702"⟩, ⟨103, "DU/2008/829"⟩, ⟨103, "DU/2008/1112"⟩, ⟨103, "DU/1996/475"⟩, ⟨104, "DU/1997/553"⟩, ⟨110, "DU/1997/926"⟩, ⟨113, "DU/1997/939"⟩, ⟨121, "DU/2002/1661"⟩, ⟨124, "DU/2005/1538"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2003/1505"⟩, ⟨91, "DU/2009/1188"⟩, ⟨92, "DU/2002/1059"⟩, ⟨93, "DU/2006/673"⟩, ⟨100, "DU/2008/1158"⟩, ⟨101, "DU/2004/65"⟩, ⟨101, "DU/1991/442"⟩, ⟨102, "DU/2004/2681"⟩, ⟨103, "DU/2008/443"⟩, ⟨110, "DU/2005/60"⟩, ⟨113, "DU/2002/665"⟩, ⟨122, "DU/2003/424"⟩, ⟨123, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1317
