import PlLaw.Ext

/-! DU/2015/1570: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1570
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2007/1885" => .uchylony
  | "DU/2009/489" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/378" => .obowiazujacy
  | "DU/2015/584" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/2015/349"⟩, ⟨86, "DU/2015/349"⟩, ⟨114, "DU/2015/378"⟩, ⟨115, "DU/2015/378"⟩, ⟨119, "DU/2015/378"⟩, ⟨121, "DU/2015/378"⟩, ⟨144, "DU/1974/141"⟩, ⟨181, "DU/2015/378"⟩, ⟨182, "DU/2015/378"⟩, ⟨186, "DU/2015/378"⟩, ⟨207, "DU/2015/349"⟩, ⟨218, "DU/2014/1146"⟩, ⟨243, "DU/2015/378"⟩, ⟨246, "DU/2014/1146"⟩, ⟨257, "DU/2015/378"⟩, ⟨270, "DU/2015/349"⟩, ⟨276, "DU/2012/1529"⟩, ⟨281, "DU/2015/378"⟩, ⟨283, "DU/2015/349"⟩, ⟨288, "DU/2015/378"⟩, ⟨296, "DU/1964/93"⟩, ⟨297, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨32, "DU/2015/584"⟩, ⟨32, "DU/2004/1807"⟩, ⟨33, "DU/2004/1807"⟩, ⟨37, "DU/2004/1807"⟩, ⟨69, "DU/2007/1885"⟩, ⟨69, "DU/2009/489"⟩, ⟨70, "DU/2004/1807"⟩, ⟨74, "DU/2004/1807"⟩, ⟨81, "DU/2004/1807"⟩, ⟨152, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1570
