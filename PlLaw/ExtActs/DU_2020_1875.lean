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
  | "DU/2025/1739" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2011/654"⟩, ⟨7, "DU/2004/2135"⟩, ⟨8, "DU/2004/2135"⟩, ⟨9, "DU/2004/2135"⟩, ⟨10, "DU/2004/2135"⟩, ⟨41, "DU/2009/1240"⟩, ⟨60, "DU/2004/2135"⟩, ⟨61, "DU/2008/1570"⟩, ⟨62, "DU/2011/696"⟩, ⟨66, "DU/2004/2135"⟩, ⟨67, "DU/2023/1831"⟩, ⟨69, "DU/2004/2135"⟩, ⟨111, "DU/2004/2135"⟩, ⟨112, "DU/2011/654"⟩, ⟨155, "DU/2009/1240"⟩, ⟨156, "DU/1960/168"⟩, ⟨165, "DU/2023/1831"⟩, ⟨236, "DU/1960/168"⟩, ⟨265, "DU/2004/2135"⟩, ⟨269, "DU/2001/1381"⟩, ⟨273, "DU/1998/1118"⟩, ⟨277, "DU/2017/2217"⟩, ⟨278, "DU/2004/2135"⟩, ⟨280, "DU/2004/2135"⟩, ⟨281, "DU/2004/2135"⟩, ⟨283, "DU/2004/2135"⟩, ⟨294, "DU/2004/2135"⟩, ⟨321, "DU/2004/2135"⟩, ⟨322, "DU/2004/2135"⟩, ⟨326, "DU/2004/2135"⟩, ⟨330, "DU/2004/2135"⟩, ⟨333, "DU/2008/1570"⟩, ⟨335, "DU/2011/696"⟩, ⟨335, "DU/2004/2135"⟩, ⟨336, "DU/2004/2135"⟩, ⟨337, "DU/2004/2135"⟩, ⟨338, "DU/2011/696"⟩, ⟨365, "DU/2001/1381"⟩, ⟨366, "DU/2001/1381"⟩, ⟨372, "DU/2025/1739"⟩, ⟨383, "DU/2011/696"⟩, ⟨384, "DU/2004/2135"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1875
