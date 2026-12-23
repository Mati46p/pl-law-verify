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
def okRefs : List ExtRef := [⟨0, "DU/1964/59"⟩, ⟨1, "DU/1983/207"⟩, ⟨4, "DU/1991/350"⟩, ⟨24, "DU/1997/934"⟩, ⟨94, "DU/1997/938"⟩, ⟨95, "DU/1997/926"⟩, ⟨98, "DU/1998/887"⟩, ⟨119, "DU/1998/1118"⟩, ⟨128, "DU/2003/1153"⟩, ⟨132, "DU/2003/1268"⟩, ⟨133, "DU/2004/1205"⟩, ⟨172, "DU/2004/1207"⟩, ⟨180, "DU/2004/1252"⟩, ⟨181, "DU/2006/1119"⟩, ⟨184, "DU/2006/1635"⟩, ⟨185, "DU/2008/274"⟩, ⟨193, "DU/2008/1507"⟩, ⟨215, "DU/2008/1656"⟩, ⟨218, "DU/2009/800"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨131, "DU/2003/1151"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_398
