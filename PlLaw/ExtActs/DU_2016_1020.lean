import PlLaw.Ext

/-! DU/2016/1020: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1020
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1994/600" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1996/622" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2004/177" => .uchylony
  | "DU/2005/114" => .obowiazujacy
  | "DU/2010/615" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/406" => .uchylony
  | "DU/2013/1422" => .uchylony
  | "DU/2013/168" => .uchylony
  | "DU/2014/1620" => .uchylony
  | "DU/2014/423" => .obowiazujacy
  | "DU/2015/1212" => .uchylony
  | "DU/2015/1268" => .obowiazujacy
  | "DU/2015/1446" => .uchylony
  | "DU/2015/1505" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1855" => .obowiazujacy
  | "DU/2015/2100" => .uchylony
  | "DU/2015/2164" => .uchylony
  | "DU/2015/249" => .obowiazujacy
  | "DU/2015/282" => .uchylony
  | "DU/2015/337" => .obowiazujacy
  | "DU/2015/641" => .uchylony
  | "DU/2016/147" => .obowiazujacy
  | "DU/2016/250" => .uchylony
  | "DU/2016/352" => .uchylony
  | "DU/2016/422" => .obowiazujacy
  | "DU/2016/437" => .obowiazujacy
  | "DU/2016/543" => .uchylony
  | "DU/2016/544" => .obowiazujacy
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/749" => .obowiazujacy
  | "DU/2016/770" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | "DU/2016/903" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/831"⟩, ⟨0, "DU/2016/996"⟩, ⟨394, "DU/1983/173"⟩, ⟨395, "DU/2016/422"⟩, ⟨395, "DU/2016/586"⟩, ⟨395, "DU/2016/903"⟩, ⟨395, "DU/1991/444"⟩, ⟨396, "DU/2014/423"⟩, ⟨396, "DU/2015/337"⟩, ⟨396, "DU/2015/1505"⟩, ⟨396, "DU/1991/493"⟩, ⟨397, "DU/1994/600"⟩, ⟨400, "DU/2015/901"⟩, ⟨400, "DU/2016/615"⟩, ⟨400, "DU/2016/770"⟩, ⟨400, "DU/1994/627"⟩, ⟨401, "DU/1996/622"⟩, ⟨419, "DU/1997/555"⟩, ⟨420, "DU/2016/749"⟩, ⟨420, "DU/1997/943"⟩, ⟨423, "DU/2015/1844"⟩, ⟨423, "DU/2015/1855"⟩, ⟨423, "DU/2016/437"⟩, ⟨423, "DU/2016/544"⟩, ⟨423, "DU/2002/1661"⟩, ⟨426, "DU/2012/1529"⟩, ⟨426, "DU/2005/114"⟩, ⟨440, "DU/2015/249"⟩, ⟨440, "DU/2015/1268"⟩, ⟨441, "DU/2015/1777"⟩, ⟨455, "DU/2012/1529"⟩, ⟨455, "DU/2015/1830"⟩, ⟨455, "DU/2015/1844"⟩, ⟨455, "DU/2016/147"⟩, ⟨455, "DU/2016/615"⟩, ⟨455, "DU/2002/1204"⟩, ⟨456, "DU/2002/1204"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/2164"⟩, ⟨0, "DU/2004/177"⟩, ⟨394, "DU/2015/1446"⟩, ⟨394, "DU/2016/352"⟩, ⟨395, "DU/2015/2100"⟩, ⟨396, "DU/2012/406"⟩, ⟨397, "DU/2015/282"⟩, ⟨400, "DU/2015/641"⟩, ⟨401, "DU/2016/250"⟩, ⟨420, "DU/2016/543"⟩, ⟨423, "DU/2015/1212"⟩, ⟨426, "DU/2013/168"⟩, ⟨440, "DU/2014/1620"⟩, ⟨440, "DU/2010/615"⟩, ⟨455, "DU/2013/1422"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1020
