import PlLaw.Ext

/-! DU/2023/1938: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1938
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1951/28" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1188" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/696"⟩, ⟨7, "DU/2018/649"⟩, ⟨9, "DU/2018/649"⟩, ⟨12, "DU/2004/2135"⟩, ⟨13, "DU/2004/2135"⟩, ⟨27, "DU/2001/1381"⟩, ⟨38, "DU/2001/1381"⟩, ⟨90, "DU/2001/1381"⟩, ⟨94, "DU/1960/168"⟩, ⟨96, "DU/1997/553"⟩, ⟨121, "DU/1960/168"⟩, ⟨127, "DU/2000/1188"⟩, ⟨140, "DU/2001/1381"⟩, ⟨142, "DU/2001/1381"⟩, ⟨149, "DU/1998/1118"⟩, ⟨150, "DU/1993/211"⟩, ⟨169, "DU/2001/1381"⟩, ⟨173, "DU/1997/152"⟩, ⟨173, "DU/2005/1485"⟩, ⟨188, "DU/2011/1039"⟩, ⟨193, "DU/2001/1381"⟩, ⟨195, "DU/1951/28"⟩, ⟨204, "DU/2004/2135"⟩, ⟨209, "DU/2004/2135"⟩, ⟨223, "DU/2004/593"⟩, ⟨224, "DU/2004/2135"⟩, ⟨245, "DU/1997/553"⟩, ⟨260, "DU/1997/553"⟩, ⟨273, "DU/2011/657"⟩, ⟨279, "DU/2011/657"⟩, ⟨300, "DU/2008/1570"⟩, ⟨311, "DU/2001/1381"⟩, ⟨320, "DU/2022/974"⟩, ⟨352, "DU/2005/1485"⟩, ⟨376, "DU/2001/1381"⟩, ⟨376, "DU/2022/974"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1938
