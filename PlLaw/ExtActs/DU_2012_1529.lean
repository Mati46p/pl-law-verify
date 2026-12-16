import PlLaw.Ext

/-! DU/2012/1529: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1529
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1188" => .uchylony
  | "DU/2005/728" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/397" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2025/820" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨27, "DU/2009/1240"⟩, ⟨27, "DU/1981/122"⟩, ⟨47, "DU/1994/591"⟩, ⟨57, "DU/2018/646"⟩, ⟨61, "DU/2018/649"⟩, ⟨81, "DU/2013/1650"⟩, ⟨128, "DU/1960/168"⟩, ⟨204, "DU/1997/553"⟩, ⟨277, "DU/2015/397"⟩, ⟨277, "DU/1964/93"⟩, ⟨278, "DU/2015/397"⟩, ⟨306, "DU/2010/1228"⟩, ⟨463, "DU/2002/1204"⟩, ⟨525, "DU/2009/1240"⟩, ⟨527, "DU/1997/741"⟩, ⟨576, "DU/2016/1579"⟩, ⟨577, "DU/2020/2320"⟩, ⟨636, "DU/2020/2320"⟩, ⟨659, "DU/1960/168"⟩, ⟨686, "DU/1960/168"⟩, ⟨700, "DU/1964/93"⟩, ⟨732, "DU/1960/168"⟩, ⟨732, "DU/1997/555"⟩, ⟨732, "DU/1997/926"⟩, ⟨763, "DU/2016/1823"⟩, ⟨764, "DU/2016/1823"⟩, ⟨766, "DU/2016/1823"⟩, ⟨778, "DU/2016/1823"⟩, ⟨807, "DU/1994/591"⟩, ⟨809, "DU/1994/591"⟩, ⟨828, "DU/1994/591"⟩, ⟨831, "DU/1994/591"⟩, ⟨853, "DU/1994/591"⟩, ⟨856, "DU/2009/1240"⟩, ⟨870, "DU/2009/1240"⟩, ⟨935, "DU/2018/646"⟩, ⟨936, "DU/1960/168"⟩, ⟨999, "DU/2002/1679"⟩, ⟨1019, "DU/1960/168"⟩, ⟨1055, "DU/1994/591"⟩, ⟨1070, "DU/2025/1456"⟩, ⟨1080, "DU/2025/820"⟩, ⟨1084, "DU/1964/296"⟩, ⟨1085, "DU/1966/151"⟩, ⟨1086, "DU/2005/728"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1066, "DU/2003/1188"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1529
