import PlLaw.Ext

/-! DU/2011/398: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_398
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/938" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2002/1385" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2003/1268" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1252" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2008/1507" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2008/274" => .obowiazujacy
  | "DU/2009/800" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/59"⟩, ⟨1, "DU/1983/207"⟩, ⟨4, "DU/1991/350"⟩, ⟨8, "DU/1998/887"⟩, ⟨24, "DU/1997/934"⟩, ⟨64, "DU/2004/1205"⟩, ⟨68, "DU/2004/1205"⟩, ⟨94, "DU/1997/938"⟩, ⟨95, "DU/1997/926"⟩, ⟨98, "DU/1998/887"⟩, ⟨120, "DU/1998/1118"⟩, ⟨129, "DU/2003/1153"⟩, ⟨133, "DU/2003/1268"⟩, ⟨134, "DU/2004/1205"⟩, ⟨153, "DU/1998/887"⟩, ⟨177, "DU/2004/1207"⟩, ⟨185, "DU/2004/1252"⟩, ⟨186, "DU/2006/1119"⟩, ⟨187, "DU/1997/934"⟩, ⟨187, "DU/2004/1207"⟩, ⟨187, "DU/2004/1205"⟩, ⟨187, "DU/2003/1153"⟩, ⟨187, "DU/2008/1507"⟩, ⟨188, "DU/1997/934"⟩, ⟨188, "DU/2004/1207"⟩, ⟨188, "DU/2008/1507"⟩, ⟨189, "DU/2006/1635"⟩, ⟨190, "DU/2008/274"⟩, ⟨191, "DU/1998/887"⟩, ⟨198, "DU/2008/1507"⟩, ⟨202, "DU/1998/887"⟩, ⟨220, "DU/2008/1656"⟩, ⟨223, "DU/2009/800"⟩, ⟨254, "DU/1964/59"⟩, ⟨254, "DU/1997/934"⟩, ⟨254, "DU/1998/887"⟩, ⟨254, "DU/2004/1207"⟩, ⟨254, "DU/2006/1635"⟩, ⟨254, "DU/2008/1656"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨132, "DU/2003/1151"⟩, ⟨188, "DU/2002/1385"⟩, ⟨254, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_398
