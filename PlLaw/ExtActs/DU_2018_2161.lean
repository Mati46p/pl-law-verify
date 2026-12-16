import PlLaw.Ext

/-! DU/2018/2161: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2161
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2022/1561" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1717" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1994/414"⟩, ⟨9, "DU/1994/600"⟩, ⟨11, "DU/1997/602"⟩, ⟨16, "DU/1985/60"⟩, ⟨31, "DU/1985/60"⟩, ⟨38, "DU/2001/627"⟩, ⟨41, "DU/1991/444"⟩, ⟨46, "DU/1985/60"⟩, ⟨54, "DU/1994/591"⟩, ⟨55, "DU/1997/926"⟩, ⟨56, "DU/1966/151"⟩, ⟨58, "DU/2009/1240"⟩, ⟨60, "DU/1997/348"⟩, ⟨61, "DU/1993/34"⟩, ⟨62, "DU/2011/654"⟩, ⟨64, "DU/2009/1240"⟩, ⟨79, "DU/2009/1240"⟩, ⟨165, "DU/2024/1572"⟩, ⟨166, "DU/2024/1572"⟩, ⟨172, "DU/2024/1572"⟩, ⟨194, "DU/2009/1240"⟩, ⟨219, "DU/1994/414"⟩, ⟨240, "DU/2006/1844"⟩, ⟨255, "DU/2018/1089"⟩, ⟨256, "DU/2018/1089"⟩, ⟨283, "DU/2006/1844"⟩, ⟨308, "DU/1960/168"⟩, ⟨323, "DU/2011/1092"⟩, ⟨338, "DU/1985/60"⟩, ⟨362, "DU/1960/168"⟩, ⟨363, "DU/1997/926"⟩, ⟨365, "DU/2006/1658"⟩, ⟨382, "DU/1960/168"⟩, ⟨407, "DU/1997/602"⟩, ⟨442, "DU/1960/168"⟩, ⟨499, "DU/1960/168"⟩, ⟨540, "DU/1960/168"⟩, ⟨567, "DU/1997/602"⟩, ⟨601, "DU/1960/168"⟩, ⟨608, "DU/2011/1385"⟩, ⟨629, "DU/1960/168"⟩, ⟨644, "DU/2009/1240"⟩, ⟨651, "DU/1993/34"⟩, ⟨656, "DU/2022/655"⟩, ⟨658, "DU/1960/168"⟩, ⟨663, "DU/2010/1228"⟩, ⟨665, "DU/2009/1240"⟩, ⟨667, "DU/2009/1240"⟩, ⟨668, "DU/2020/1747"⟩, ⟨670, "DU/2009/1240"⟩, ⟨696, "DU/2009/1240"⟩, ⟨760, "DU/2024/1473"⟩, ⟨769, "DU/2024/1572"⟩, ⟨776, "DU/2022/1561"⟩, ⟨778, "DU/2024/1717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨789, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2161
