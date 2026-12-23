import PlLaw.Ext

/-! DU/2018/1479: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1479
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2007/859" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2015/881" => .obowiazujacy
  | "DU/2016/1340" => .obowiazujacy
  | "DU/2016/1474" => .uchylony
  | "DU/2016/1803" => .uchylony
  | "DU/2017/1260" => .uchylony
  | "DU/2017/1405" => .uchylony
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1889" => .uchylony
  | "DU/2017/1951" => .uchylony
  | "DU/2017/1999" => .obowiazujacy
  | "DU/2017/2180" => .obowiazujacy
  | "DU/2017/2181" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/788" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/106" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2018/1356" => .obowiazujacy
  | "DU/2018/1466" => .uchylony
  | "DU/2018/1471" => .uchylony
  | "DU/2018/150" => .uchylony
  | "DU/2018/296" => .uchylony
  | "DU/2018/578" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/651" => .obowiazujacy
  | "DU/2018/799" => .uchylony
  | "DU/2018/810" => .obowiazujacy
  | "DU/2018/992" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/335"⟩, ⟨45, "DU/2018/650"⟩, ⟨45, "DU/2018/651"⟩, ⟨45, "DU/1991/444"⟩, ⟨48, "DU/1997/602"⟩, ⟨49, "DU/2018/1356"⟩, ⟨49, "DU/2001/627"⟩, ⟨64, "DU/2005/202"⟩, ⟨65, "DU/2007/859"⟩, ⟨66, "DU/2017/1566"⟩, ⟨66, "DU/2017/1999"⟩, ⟨66, "DU/2018/810"⟩, ⟨66, "DU/2018/1089"⟩, ⟨66, "DU/2008/1227"⟩, ⟨71, "DU/2018/650"⟩, ⟨71, "DU/2009/666"⟩, ⟨74, "DU/2018/1000"⟩, ⟨74, "DU/2013/21"⟩, ⟨79, "DU/2018/650"⟩, ⟨79, "DU/2013/888"⟩, ⟨80, "DU/2018/650"⟩, ⟨80, "DU/2015/881"⟩, ⟨83, "DU/2015/1688"⟩, ⟨86, "DU/2016/1340"⟩, ⟨87, "DU/2017/1566"⟩, ⟨87, "DU/2017/2180"⟩, ⟨87, "DU/2018/650"⟩, ⟨87, "DU/2018/710"⟩, ⟨94, "DU/2018/646"⟩, ⟨114, "DU/2017/2203"⟩, ⟨114, "DU/2018/106"⟩, ⟨114, "DU/2008/1505"⟩, ⟨117, "DU/2017/2181"⟩, ⟨117, "DU/2003/844"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1471"⟩, ⟨45, "DU/2017/788"⟩, ⟨48, "DU/2017/1260"⟩, ⟨49, "DU/2018/799"⟩, ⟨64, "DU/2018/578"⟩, ⟨65, "DU/2018/296"⟩, ⟨66, "DU/2017/1405"⟩, ⟨71, "DU/2016/1803"⟩, ⟨74, "DU/2018/992"⟩, ⟨79, "DU/2018/150"⟩, ⟨80, "DU/2017/1951"⟩, ⟨83, "DU/2018/1466"⟩, ⟨114, "DU/2017/1889"⟩, ⟨117, "DU/2016/1474"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1479
