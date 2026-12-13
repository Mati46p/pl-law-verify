import PlLaw.Ext

/-! DU/2012/637: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_637
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1991/24" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2004/67" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2007/1676" => .uchylony
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2008/291" => .uchylony
  | "DU/2008/415" => .uchylony
  | "DU/2009/1227" => .uchylony
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2009/1322" => .uchylony
  | "DU/2009/1585" => .uchylony
  | "DU/2009/712" => .uchylony
  | "DU/2009/800" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2010/1726" => .obowiazujacy
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/1430" => .obowiazujacy
  | "DU/2011/1599" => .uchylony
  | "DU/2011/1644" => .obowiazujacy
  | "DU/2011/398" => .obowiazujacy
  | "DU/2011/808" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1998/1118"⟩, ⟨28, "DU/2011/1430"⟩, ⟨35, "DU/1991/24"⟩, ⟨52, "DU/1994/214"⟩, ⟨53, "DU/1997/753"⟩, ⟨63, "DU/1998/887"⟩, ⟨77, "DU/2001/1070"⟩, ⟨84, "DU/2002/1673"⟩, ⟨89, "DU/2004/1252"⟩, ⟨92, "DU/2008/1507"⟩, ⟨92, "DU/2010/1700"⟩, ⟨92, "DU/2010/1726"⟩, ⟨92, "DU/2011/398"⟩, ⟨104, "DU/2008/1656"⟩, ⟨104, "DU/2011/398"⟩, ⟨104, "DU/2011/808"⟩, ⟨104, "DU/2011/1016"⟩, ⟨105, "DU/2009/800"⟩, ⟨105, "DU/2011/398"⟩, ⟨108, "DU/1991/24"⟩, ⟨119, "DU/1974/141"⟩, ⟨120, "DU/1974/141"⟩, ⟨123, "DU/1998/1118"⟩, ⟨125, "DU/2009/1241"⟩, ⟨125, "DU/2011/1644"⟩, ⟨125, "DU/2006/1658"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2009/1227"⟩, ⟨28, "DU/2011/1599"⟩, ⟨28, "DU/1985/138"⟩, ⟨35, "DU/2008/291"⟩, ⟨52, "DU/2004/67"⟩, ⟨53, "DU/2007/1676"⟩, ⟨63, "DU/2009/1585"⟩, ⟨84, "DU/2009/1322"⟩, ⟨85, "DU/2002/2052"⟩, ⟨88, "DU/2008/415"⟩, ⟨88, "DU/2004/1001"⟩, ⟨108, "DU/2008/291"⟩, ⟨119, "DU/1998/94"⟩, ⟨123, "DU/2009/1227"⟩, ⟨125, "DU/2009/712"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_637
