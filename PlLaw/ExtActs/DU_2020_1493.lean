import PlLaw.Ext

/-! DU/2020/1493: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1493
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2010/679" => .uchylony
  | "DU/2011/1038" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/823" => .obowiazujacy
  | "DU/2017/1524" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2018/916" => .uchylony
  | "DU/2019/1096" => .obowiazujacy
  | "DU/2019/1239" => .uchylony
  | "DU/2019/1252" => .uchylony
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/1655" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2019/1905" => .obowiazujacy
  | "DU/2019/399" => .obowiazujacy
  | "DU/2019/849" => .uchylony
  | "DU/2019/852" => .uchylony
  | "DU/2019/952" => .uchylony
  | "DU/2019/999" => .obowiazujacy
  | "DU/2020/1086" => .obowiazujacy
  | "DU/2020/1169" => .uchylony
  | "DU/2020/1262" => .obowiazujacy
  | "DU/2020/1291" => .obowiazujacy
  | "DU/2020/1320" => .uchylony
  | "DU/2020/1337" => .obowiazujacy
  | "DU/2020/1398" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/172" => .uchylony
  | "DU/2020/186" => .uchylony
  | "DU/2020/284" => .obowiazujacy
  | "DU/2020/285" => .obowiazujacy
  | "DU/2020/295" => .uchylony
  | "DU/2020/322" => .obowiazujacy
  | "DU/2020/357" => .uchylony
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/514" => .uchylony
  | "DU/2020/562" => .uchylony
  | "DU/2020/567" => .obowiazujacy
  | "DU/2020/695" => .obowiazujacy
  | "DU/2020/702" => .uchylony
  | "DU/2020/875" => .obowiazujacy
  | "DU/2020/882" => .uchylony
  | "DU/2020/944" => .uchylony
  | "DU/2020/945" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/567"⟩, ⟨0, "DU/2020/1291"⟩, ⟨0, "DU/1997/152"⟩, ⟨11, "DU/2020/567"⟩, ⟨15, "DU/2001/1381"⟩, ⟨38, "DU/2020/1492"⟩, ⟨38, "DU/2004/2135"⟩, ⟨234, "DU/2019/1655"⟩, ⟨234, "DU/2019/1818"⟩, ⟨234, "DU/2020/322"⟩, ⟨234, "DU/2020/1337"⟩, ⟨234, "DU/2005/1485"⟩, ⟨237, "DU/2020/284"⟩, ⟨237, "DU/2020/285"⟩, ⟨237, "DU/2006/1225"⟩, ⟨242, "DU/2008/1570"⟩, ⟨251, "DU/2020/567"⟩, ⟨251, "DU/2011/654"⟩, ⟨255, "DU/2011/657"⟩, ⟨287, "DU/2020/945"⟩, ⟨287, "DU/2011/696"⟩, ⟨288, "DU/2011/1038"⟩, ⟨291, "DU/2020/567"⟩, ⟨291, "DU/2020/945"⟩, ⟨291, "DU/2011/1039"⟩, ⟨295, "DU/2020/567"⟩, ⟨295, "DU/2015/1994"⟩, ⟨304, "DU/2016/823"⟩, ⟨304, "DU/2017/1524"⟩, ⟨304, "DU/2019/1590"⟩, ⟨311, "DU/2017/599"⟩, ⟨316, "DU/2017/2217"⟩, ⟨319, "DU/2019/399"⟩, ⟨319, "DU/2019/999"⟩, ⟨319, "DU/2019/1096"⟩, ⟨319, "DU/2019/1905"⟩, ⟨320, "DU/2020/1492"⟩, ⟨323, "DU/2020/374"⟩, ⟨334, "DU/2020/567"⟩, ⟨334, "DU/2020/695"⟩, ⟨335, "DU/2020/695"⟩, ⟨335, "DU/2020/875"⟩, ⟨335, "DU/2020/979"⟩, ⟨335, "DU/2020/1086"⟩, ⟨335, "DU/2020/1423"⟩, ⟨336, "DU/2020/1262"⟩, ⟨338, "DU/2016/195"⟩, ⟨339, "DU/2020/1291"⟩, ⟨358, "DU/2006/1410"⟩, ⟨359, "DU/2006/1410"⟩, ⟨412, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/514"⟩, ⟨11, "DU/2019/849"⟩, ⟨11, "DU/2001/1083"⟩, ⟨15, "DU/2020/944"⟩, ⟨38, "DU/2020/1398"⟩, ⟨234, "DU/2019/852"⟩, ⟨237, "DU/2019/1252"⟩, ⟨242, "DU/2019/1239"⟩, ⟨246, "DU/2020/186"⟩, ⟨246, "DU/2010/679"⟩, ⟨251, "DU/2020/295"⟩, ⟨255, "DU/2020/702"⟩, ⟨287, "DU/2020/357"⟩, ⟨288, "DU/2018/916"⟩, ⟨291, "DU/2020/562"⟩, ⟨295, "DU/2019/952"⟩, ⟨311, "DU/2020/1169"⟩, ⟨316, "DU/2020/172"⟩, ⟨358, "DU/2020/882"⟩, ⟨412, "DU/2020/1320"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1493
