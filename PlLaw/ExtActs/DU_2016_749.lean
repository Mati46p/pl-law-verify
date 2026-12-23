import PlLaw.Ext

/-! DU/2016/749: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_749
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/311" => .obowiazujacy
  | "DU/1959/62" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1988/2" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2000/382" => .uchylony
  | "DU/2005/141" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2012/987" => .uchylony
  | "DU/2013/1388" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2015/1224" => .obowiazujacy
  | "DU/2015/1505" => .obowiazujacy
  | "DU/2015/21" => .obowiazujacy
  | "DU/2015/2126" => .uchylony
  | "DU/2015/2281" => .obowiazujacy
  | "DU/2015/573" => .uchylony
  | "DU/2016/152" => .uchylony
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/352" => .uchylony
  | "DU/2016/677" => .obowiazujacy
  | "DU/2016/749" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/178"⟩, ⟨0, "DU/2016/677"⟩, ⟨0, "DU/1998/1016"⟩, ⟨37, "DU/1933/311"⟩, ⟨47, "DU/2015/2281"⟩, ⟨47, "DU/1959/62"⟩, ⟨48, "DU/2015/1505"⟩, ⟨48, "DU/1997/24"⟩, ⟨58, "DU/2005/141"⟩, ⟨61, "DU/2016/178"⟩, ⟨61, "DU/2006/1592"⟩, ⟨65, "DU/2010/1228"⟩, ⟨65, "DU/2015/21"⟩, ⟨65, "DU/2015/1224"⟩, ⟨65, "DU/2015/2281"⟩, ⟨84, "DU/1974/141"⟩, ⟨109, "DU/2010/1228"⟩, ⟨109, "DU/2015/21"⟩, ⟨109, "DU/2015/1224"⟩, ⟨109, "DU/2015/2281"⟩, ⟨109, "DU/2016/749"⟩, ⟨112, "DU/1996/496"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/152"⟩, ⟨47, "DU/2015/2126"⟩, ⟨48, "DU/2012/987"⟩, ⟨48, "DU/2016/352"⟩, ⟨58, "DU/2015/573"⟩, ⟨61, "DU/2013/1388"⟩, ⟨84, "DU/2014/1502"⟩, ⟨112, "DU/1988/2"⟩, ⟨112, "DU/2000/382"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_749
