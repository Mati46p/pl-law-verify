import PlLaw.Ext

/-! DU/2020/1875: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1875
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2023/1831" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2011/654"⟩, ⟨8, "DU/2004/2135"⟩, ⟨9, "DU/2004/2135"⟩, ⟨10, "DU/2004/2135"⟩, ⟨11, "DU/2004/2135"⟩, ⟨42, "DU/2009/1240"⟩, ⟨65, "DU/2004/2135"⟩, ⟨66, "DU/2008/1570"⟩, ⟨67, "DU/2011/696"⟩, ⟨71, "DU/2004/2135"⟩, ⟨72, "DU/2004/2135"⟩, ⟨73, "DU/2023/1831"⟩, ⟨76, "DU/2004/2135"⟩, ⟨117, "DU/2004/2135"⟩, ⟨118, "DU/2011/654"⟩, ⟨161, "DU/2009/1240"⟩, ⟨162, "DU/1960/168"⟩, ⟨171, "DU/2023/1831"⟩, ⟨242, "DU/1960/168"⟩, ⟨271, "DU/2004/2135"⟩, ⟨275, "DU/2001/1381"⟩, ⟨279, "DU/1998/1118"⟩, ⟨283, "DU/2017/2217"⟩, ⟨284, "DU/2004/2135"⟩, ⟨286, "DU/2004/2135"⟩, ⟨287, "DU/2004/2135"⟩, ⟨290, "DU/2004/2135"⟩, ⟨301, "DU/2004/2135"⟩, ⟨328, "DU/2004/2135"⟩, ⟨329, "DU/2004/2135"⟩, ⟨333, "DU/2004/2135"⟩, ⟨337, "DU/2004/2135"⟩, ⟨340, "DU/2008/1570"⟩, ⟨342, "DU/2011/696"⟩, ⟨342, "DU/2004/2135"⟩, ⟨343, "DU/2004/2135"⟩, ⟨344, "DU/2004/2135"⟩, ⟨345, "DU/2011/696"⟩, ⟨378, "DU/2001/1381"⟩, ⟨380, "DU/2001/1381"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1875
