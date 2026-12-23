import PlLaw.Ext

/-! DU/1997/681: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_681
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/153" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2022/2280" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2001/1381"⟩, ⟨32, "DU/2011/654"⟩, ⟨101, "DU/1974/141"⟩, ⟨127, "DU/1964/93"⟩, ⟨132, "DU/2001/1381"⟩, ⟨137, "DU/2011/654"⟩, ⟨153, "DU/1960/168"⟩, ⟨197, "DU/2008/1570"⟩, ⟨197, "DU/2011/657"⟩, ⟨218, "DU/2011/657"⟩, ⟨220, "DU/2011/657"⟩, ⟨289, "DU/2011/657"⟩, ⟨293, "DU/2011/657"⟩, ⟨323, "DU/2022/2280"⟩, ⟨334, "DU/2010/618"⟩, ⟨391, "DU/2008/1570"⟩, ⟨392, "DU/2002/1204"⟩, ⟨437, "DU/2002/1204"⟩, ⟨451, "DU/2009/417"⟩, ⟨468, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨458, "DU/1997/153"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_681
