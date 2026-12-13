import PlLaw.Ext

/-! DU/2011/1038: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1038
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/178" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1694" => .uchylony
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/2006/1043"⟩, ⟨19, "DU/2011/654"⟩, ⟨19, "DU/2011/887"⟩, ⟨34, "DU/2011/1039"⟩, ⟨34, "DU/2011/654"⟩, ⟨96, "DU/1964/296"⟩, ⟨103, "DU/1960/168"⟩, ⟨112, "DU/2011/1039"⟩, ⟨122, "DU/2011/1039"⟩, ⟨141, "DU/2011/1039"⟩, ⟨157, "DU/1974/141"⟩, ⟨162, "DU/1974/141"⟩, ⟨465, "DU/1997/555"⟩, ⟨470, "DU/2011/1039"⟩, ⟨477, "DU/1997/555"⟩, ⟨478, "DU/1997/555"⟩, ⟨489, "DU/1997/555"⟩, ⟨493, "DU/1997/555"⟩, ⟨512, "DU/2011/654"⟩, ⟨547, "DU/1997/555"⟩, ⟨548, "DU/1997/553"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨18, "DU/2006/1694"⟩, ⟨18, "DU/2003/1175"⟩, ⟨103, "DU/2000/1071"⟩, ⟨157, "DU/1998/94"⟩, ⟨578, "DU/1991/178"⟩, ⟨600, "DU/1991/178"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1038
