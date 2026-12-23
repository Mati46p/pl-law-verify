import PlLaw.Ext

/-! DU/2014/379: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2014_379
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/1206" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/712" => .uchylony
  | "DU/2010/526" => .uchylony
  | "DU/2010/615" => .uchylony
  | "DU/2012/1015" => .uchylony
  | "DU/2012/647" => .uchylony
  | "DU/2013/1646" => .obowiazujacy
  | "DU/2013/594" => .uchylony
  | "DU/2013/595" => .uchylony
  | "DU/2013/596" => .uchylony
  | "DU/2013/645" => .obowiazujacy
  | "DU/2013/885" => .uchylony
  | "DU/2014/101" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1658"⟩, ⟨71, "DU/2014/293"⟩, ⟨71, "DU/1964/296"⟩, ⟨74, "DU/1966/151"⟩, ⟨77, "DU/2013/645"⟩, ⟨77, "DU/2013/1318"⟩, ⟨77, "DU/1990/95"⟩, ⟨80, "DU/2013/645"⟩, ⟨80, "DU/1998/578"⟩, ⟨83, "DU/2013/645"⟩, ⟨83, "DU/1998/576"⟩, ⟨92, "DU/2003/717"⟩, ⟨110, "DU/2004/1206"⟩, ⟨116, "DU/2013/938"⟩, ⟨116, "DU/2013/1646"⟩, ⟨116, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2009/712"⟩, ⟨71, "DU/2014/101"⟩, ⟨74, "DU/2012/1015"⟩, ⟨77, "DU/2013/594"⟩, ⟨80, "DU/2013/595"⟩, ⟨83, "DU/2013/596"⟩, ⟨92, "DU/2012/647"⟩, ⟨109, "DU/2010/526"⟩, ⟨109, "DU/2003/1966"⟩, ⟨116, "DU/2013/885"⟩, ⟨137, "DU/2010/615"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2014_379
