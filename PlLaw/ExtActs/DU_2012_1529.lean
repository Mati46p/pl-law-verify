import PlLaw.Ext

/-! DU/2012/1529: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1529
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2003/1188" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/397" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1823" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨27, "DU/2009/1240"⟩, ⟨27, "DU/1981/122"⟩, ⟨47, "DU/1994/591"⟩, ⟨57, "DU/2018/646"⟩, ⟨61, "DU/2018/649"⟩, ⟨81, "DU/2013/1650"⟩, ⟨130, "DU/1960/168"⟩, ⟨206, "DU/1997/553"⟩, ⟨278, "DU/2015/397"⟩, ⟨278, "DU/1964/93"⟩, ⟨279, "DU/2015/397"⟩, ⟨307, "DU/2010/1228"⟩, ⟨467, "DU/2002/1204"⟩, ⟨528, "DU/2009/1240"⟩, ⟨530, "DU/1997/741"⟩, ⟨578, "DU/2016/1579"⟩, ⟨579, "DU/2020/2320"⟩, ⟨636, "DU/2020/2320"⟩, ⟨657, "DU/1960/168"⟩, ⟨683, "DU/1960/168"⟩, ⟨697, "DU/1964/93"⟩, ⟨728, "DU/1960/168"⟩, ⟨728, "DU/1997/555"⟩, ⟨728, "DU/1997/926"⟩, ⟨757, "DU/2016/1823"⟩, ⟨758, "DU/2016/1823"⟩, ⟨760, "DU/2016/1823"⟩, ⟨772, "DU/2016/1823"⟩, ⟨799, "DU/1994/591"⟩, ⟨801, "DU/1994/591"⟩, ⟨820, "DU/1994/591"⟩, ⟨822, "DU/1994/591"⟩, ⟨844, "DU/1994/591"⟩, ⟨847, "DU/2009/1240"⟩, ⟨861, "DU/2009/1240"⟩, ⟨925, "DU/2018/646"⟩, ⟨926, "DU/1960/168"⟩, ⟨991, "DU/2002/1679"⟩, ⟨1011, "DU/1960/168"⟩, ⟨1097, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1108, "DU/2003/1188"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1529
