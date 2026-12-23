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
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1385" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1994/414"⟩, ⟨9, "DU/1994/600"⟩, ⟨11, "DU/1997/602"⟩, ⟨16, "DU/1985/60"⟩, ⟨32, "DU/1985/60"⟩, ⟨40, "DU/2001/627"⟩, ⟨43, "DU/1991/444"⟩, ⟨45, "DU/2009/1240"⟩, ⟨49, "DU/1985/60"⟩, ⟨57, "DU/1994/591"⟩, ⟨58, "DU/1997/926"⟩, ⟨59, "DU/1966/151"⟩, ⟨61, "DU/2009/1240"⟩, ⟨63, "DU/1997/348"⟩, ⟨64, "DU/1993/34"⟩, ⟨65, "DU/2011/654"⟩, ⟨67, "DU/2009/1240"⟩, ⟨82, "DU/2009/1240"⟩, ⟨118, "DU/2009/1240"⟩, ⟨167, "DU/2024/1572"⟩, ⟨170, "DU/2024/1572"⟩, ⟨179, "DU/2024/1572"⟩, ⟨203, "DU/2009/1240"⟩, ⟨228, "DU/1994/414"⟩, ⟨248, "DU/2006/1844"⟩, ⟨263, "DU/2018/1089"⟩, ⟨264, "DU/2018/1089"⟩, ⟨289, "DU/2006/1844"⟩, ⟨313, "DU/1960/168"⟩, ⟨328, "DU/2011/1092"⟩, ⟨343, "DU/1985/60"⟩, ⟨366, "DU/1960/168"⟩, ⟨367, "DU/1997/926"⟩, ⟨369, "DU/2006/1658"⟩, ⟨385, "DU/1960/168"⟩, ⟨409, "DU/1997/602"⟩, ⟨441, "DU/1960/168"⟩, ⟨496, "DU/1960/168"⟩, ⟨536, "DU/1960/168"⟩, ⟨562, "DU/1997/602"⟩, ⟨594, "DU/1960/168"⟩, ⟨600, "DU/2011/1385"⟩, ⟨631, "DU/1960/168"⟩, ⟨646, "DU/2009/1240"⟩, ⟨647, "DU/2009/1240"⟩, ⟨654, "DU/1993/34"⟩, ⟨659, "DU/2022/655"⟩, ⟨661, "DU/1960/168"⟩, ⟨666, "DU/2010/1228"⟩, ⟨671, "DU/2009/1240"⟩, ⟨673, "DU/2009/1240"⟩, ⟨674, "DU/2020/1747"⟩, ⟨675, "DU/2009/1240"⟩, ⟨702, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2161
