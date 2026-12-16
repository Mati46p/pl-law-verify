import PlLaw.Ext

/-! DU/2016/178: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_178
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1961/320" => .obowiazujacy
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1994/36" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1999/1063" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/1999/321" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2003/1750" => .uchylony
  | "DU/2004/1843" => .obowiazujacy
  | "DU/2006/1027" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1474" => .uchylony
  | "DU/2009/157" => .obowiazujacy
  | "DU/2011/173" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2015/1064" => .uchylony
  | "DU/2015/1311" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/177"⟩, ⟨1, "DU/1961/320"⟩, ⟨3, "DU/1997/555"⟩, ⟨19, "DU/1997/738"⟩, ⟨22, "DU/1998/1125"⟩, ⟨34, "DU/1998/1016"⟩, ⟨45, "DU/1999/321"⟩, ⟨46, "DU/1999/930"⟩, ⟨55, "DU/1999/1063"⟩, ⟨56, "DU/1999/1255"⟩, ⟨56, "DU/2016/177"⟩, ⟨56, "DU/2001/1070"⟩, ⟨57, "DU/2000/1099"⟩, ⟨58, "DU/2001/1148"⟩, ⟨65, "DU/2001/1353"⟩, ⟨119, "DU/2016/177"⟩, ⟨125, "DU/2004/1843"⟩, ⟨127, "DU/2006/1592"⟩, ⟨131, "DU/2009/157"⟩, ⟨168, "DU/2011/173"⟩, ⟨168, "DU/2016/177"⟩, ⟨169, "DU/2011/714"⟩, ⟨177, "DU/2015/1311"⟩, ⟨238, "DU/2001/1070"⟩, ⟨238, "DU/1994/36"⟩, ⟨264, "DU/2001/1070"⟩, ⟨314, "DU/1982/214"⟩, ⟨314, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1967/220"⟩, ⟨93, "DU/2002/2052"⟩, ⟨94, "DU/2003/1750"⟩, ⟨126, "DU/2006/1027"⟩, ⟨160, "DU/2009/1474"⟩, ⟨173, "DU/2015/1064"⟩, ⟨197, "DU/2003/1750"⟩, ⟨290, "DU/2009/1474"⟩, ⟨325, "DU/1985/138"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_178
