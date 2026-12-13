import PlLaw.Ext

/-! DU/2011/1230: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1230
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1989/92" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/2001/123" => .uchylony
  | "DU/2002/979" => .uchylony
  | "DU/2003/1304" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2009/33" => .obowiazujacy
  | "DU/2009/68" => .uchylony
  | "DU/2010/526" => .uchylony
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/1206" => .obowiazujacy
  | "DU/2011/814" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/493"⟩, ⟨30, "DU/2003/1304"⟩, ⟨30, "DU/2009/33"⟩, ⟨30, "DU/2011/1206"⟩, ⟨30, "DU/1989/92"⟩, ⟨31, "DU/1991/400"⟩, ⟨32, "DU/1997/24"⟩, ⟨40, "DU/1997/539"⟩, ⟨61, "DU/2010/857"⟩, ⟨61, "DU/2011/814"⟩, ⟨62, "DU/2006/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2001/123"⟩, ⟨30, "DU/2002/979"⟩, ⟨31, "DU/2009/68"⟩, ⟨61, "DU/2010/526"⟩, ⟨61, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1230
