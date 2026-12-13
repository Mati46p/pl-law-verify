import PlLaw.Ext

/-! DU/2009/1240: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2009_1240
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1984/97" => .obowiazujacy
  | "DU/1991/203" => .uchylony
  | "DU/1991/425" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1995/59" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/2572" => .uchylony
  | "DU/2004/65" => .uchylony
  | "DU/2005/2" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/1701" => .uchylony
  | "DU/2008/1315" => .obowiazujacy
  | "DU/2008/1502" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/619" => .obowiazujacy
  | "DU/2009/712" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨23, "DU/2003/873"⟩, ⟨442, "DU/1984/97"⟩, ⟨553, "DU/2006/1658"⟩, ⟨554, "DU/2009/619"⟩, ⟨561, "DU/1964/93"⟩, ⟨562, "DU/1964/93"⟩, ⟨564, "DU/1997/555"⟩, ⟨600, "DU/1964/93"⟩, ⟨602, "DU/1960/168"⟩, ⟨602, "DU/1997/926"⟩, ⟨713, "DU/1997/938"⟩, ⟨1471, "DU/2009/619"⟩, ⟨1479, "DU/2009/619"⟩, ⟨1485, "DU/2009/619"⟩, ⟨1486, "DU/2009/619"⟩, ⟨1563, "DU/2009/619"⟩, ⟨1594, "DU/2009/619"⟩, ⟨1681, "DU/2003/873"⟩, ⟨1699, "DU/1991/425"⟩, ⟨1734, "DU/1997/939"⟩, ⟨1860, "DU/2001/1198"⟩, ⟨2072, "DU/2001/1198"⟩, ⟨2095, "DU/2008/1315"⟩, ⟨2095, "DU/2008/1502"⟩, ⟨2095, "DU/2008/1505"⟩, ⟨2095, "DU/1995/59"⟩, ⟨2157, "DU/2009/1241"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨442, "DU/1991/203"⟩, ⟨553, "DU/2009/712"⟩, ⟨602, "DU/2000/1071"⟩, ⟨602, "DU/2005/60"⟩, ⟨713, "DU/2005/2"⟩, ⟨1699, "DU/2004/2572"⟩, ⟨1734, "DU/2002/665"⟩, ⟨2094, "DU/2004/65"⟩, ⟨2094, "DU/1991/442"⟩, ⟨2095, "DU/2007/1701"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2009_1240
