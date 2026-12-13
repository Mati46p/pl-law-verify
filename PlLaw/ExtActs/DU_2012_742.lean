import PlLaw.Ext

/-! DU/2012/742: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_742
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/681" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/1223" => .uchylony
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/159" => .uchylony
  | "DU/2012/572" => .uchylony
  | "DU/2012/651" => .uchylony
  | "DU/2012/95" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/654"⟩, ⟨0, "DU/2011/887"⟩, ⟨0, "DU/2011/1039"⟩, ⟨0, "DU/2011/1092"⟩, ⟨104, "DU/1997/681"⟩, ⟨106, "DU/2005/1399"⟩, ⟨107, "DU/2006/1410"⟩, ⟨117, "DU/2009/417"⟩, ⟨124, "DU/2011/696"⟩, ⟨124, "DU/2012/95"⟩, ⟨131, "DU/1994/591"⟩, ⟨134, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨105, "DU/2012/572"⟩, ⟨105, "DU/2005/1365"⟩, ⟨106, "DU/2012/651"⟩, ⟨117, "DU/2012/159"⟩, ⟨131, "DU/2009/1223"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_742
