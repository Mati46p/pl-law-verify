import PlLaw.Ext

/-! DU/2020/471: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_471
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2001/747" => .obowiazujacy
  | "DU/2001/906" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/881" => .obowiazujacy
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2010/963" => .obowiazujacy
  | "DU/2014/1200" => .obowiazujacy
  | "DU/2014/40" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/1496" => .uchylony
  | "DU/2019/1589" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/414"⟩, ⟨3, "DU/1985/60"⟩, ⟨3, "DU/1997/741"⟩, ⟨3, "DU/2003/717"⟩, ⟨3, "DU/2004/880"⟩, ⟨3, "DU/2006/1635"⟩, ⟨3, "DU/2009/340"⟩, ⟨3, "DU/2010/963"⟩, ⟨3, "DU/2014/40"⟩, ⟨3, "DU/2019/630"⟩, ⟨3, "DU/2019/1696"⟩, ⟨141, "DU/1960/168"⟩, ⟨162, "DU/1985/60"⟩, ⟨165, "DU/1994/414"⟩, ⟨167, "DU/1994/414"⟩, ⟨168, "DU/1994/414"⟩, ⟨169, "DU/1991/351"⟩, ⟨171, "DU/1994/414"⟩, ⟨191, "DU/1995/78"⟩, ⟨193, "DU/1994/414"⟩, ⟨194, "DU/1997/348"⟩, ⟨206, "DU/1997/741"⟩, ⟨207, "DU/2001/747"⟩, ⟨213, "DU/2001/906"⟩, ⟨216, "DU/2003/717"⟩, ⟨223, "DU/2003/721"⟩, ⟨227, "DU/2004/880"⟩, ⟨228, "DU/1994/414"⟩, ⟨230, "DU/2004/881"⟩, ⟨231, "DU/2016/542"⟩, ⟨242, "DU/2006/1354"⟩, ⟨243, "DU/2006/1635"⟩, ⟨247, "DU/2008/1227"⟩, ⟨249, "DU/1994/414"⟩, ⟨250, "DU/2009/340"⟩, ⟨251, "DU/2010/675"⟩, ⟨252, "DU/2010/963"⟩, ⟨256, "DU/2014/40"⟩, ⟨257, "DU/2014/1200"⟩, ⟨259, "DU/2019/630"⟩, ⟨260, "DU/2019/1589"⟩, ⟨261, "DU/1994/414"⟩, ⟨291, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨258, "DU/2018/1496"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_471
