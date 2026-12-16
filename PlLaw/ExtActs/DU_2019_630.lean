import PlLaw.Ext

/-! DU/2019/630: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_630
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2007/343" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | "DU/2023/120" => .uchylony
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1796" => .obowiazujacy
  | "DU/2023/2110" => .uchylony
  | "DU/2023/295" => .obowiazujacy
  | "DU/2024/1061" => .uchylony
  | "DU/2024/1087" => .uchylony
  | "DU/2024/1089" => .obowiazujacy
  | "DU/2024/1112" => .uchylony
  | "DU/2024/1125" => .uchylony
  | "DU/2024/1130" => .uchylony
  | "DU/2024/1145" => .uchylony
  | "DU/2024/1151" => .uchylony
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2024/1237" => .obowiazujacy
  | "DU/2024/1281" => .uchylony
  | "DU/2024/1290" => .uchylony
  | "DU/2024/1292" => .obowiazujacy
  | "DU/2024/1420" => .uchylony
  | "DU/2024/1464" => .obowiazujacy
  | "DU/2024/1473" => .obowiazujacy
  | "DU/2024/1478" => .uchylony
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1685" => .obowiazujacy
  | "DU/2024/266" => .uchylony
  | "DU/2024/278" => .obowiazujacy
  | "DU/2024/320" => .uchylony
  | "DU/2024/405" => .uchylony
  | "DU/2024/530" => .uchylony
  | "DU/2024/545" => .uchylony
  | "DU/2024/572" => .uchylony
  | "DU/2024/619" => .obowiazujacy
  | "DU/2024/725" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/82" => .obowiazujacy
  | "DU/2024/834" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/935" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2024/834"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2019/630"⟩, ⟨1, "DU/2024/834"⟩, ⟨8, "DU/2007/343"⟩, ⟨10, "DU/2011/981"⟩, ⟨13, "DU/2024/834"⟩, ⟨13, "DU/2024/859"⟩, ⟨13, "DU/1997/348"⟩, ⟨13, "DU/2007/343"⟩, ⟨14, "DU/2023/295"⟩, ⟨14, "DU/2023/1598"⟩, ⟨14, "DU/2024/619"⟩, ⟨14, "DU/2024/1685"⟩, ⟨14, "DU/1994/591"⟩, ⟨16, "DU/2024/834"⟩, ⟨16, "DU/2018/1089"⟩, ⟨17, "DU/1989/163"⟩, ⟨19, "DU/2024/1222"⟩, ⟨19, "DU/1997/741"⟩, ⟨20, "DU/1997/741"⟩, ⟨40, "DU/2008/1227"⟩, ⟨41, "DU/1997/741"⟩, ⟨51, "DU/1994/591"⟩, ⟨56, "DU/2024/1572"⟩, ⟨56, "DU/2005/1399"⟩, ⟨57, "DU/1991/131"⟩, ⟨58, "DU/1991/131"⟩, ⟨59, "DU/1991/131"⟩, ⟨61, "DU/2024/82"⟩, ⟨61, "DU/2024/1089"⟩, ⟨61, "DU/2024/1473"⟩, ⟨61, "DU/1995/78"⟩, ⟨61, "DU/2017/1566"⟩, ⟨63, "DU/2024/1473"⟩, ⟨63, "DU/1991/444"⟩, ⟨65, "DU/2024/1292"⟩, ⟨65, "DU/2003/1568"⟩, ⟨66, "DU/2024/1222"⟩, ⟨66, "DU/1985/60"⟩, ⟨68, "DU/2024/731"⟩, ⟨68, "DU/2024/1222"⟩, ⟨68, "DU/2002/1112"⟩, ⟨69, "DU/2023/1796"⟩, ⟨69, "DU/1997/44"⟩, ⟨70, "DU/2004/880"⟩, ⟨71, "DU/1989/163"⟩, ⟨72, "DU/2017/1566"⟩, ⟨73, "DU/2011/981"⟩, ⟨74, "DU/2011/981"⟩, ⟨76, "DU/1985/60"⟩, ⟨98, "DU/2003/717"⟩, ⟨111, "DU/1960/168"⟩, ⟨112, "DU/1960/168"⟩, ⟨113, "DU/1960/168"⟩, ⟨131, "DU/1991/131"⟩, ⟨132, "DU/2003/717"⟩, ⟨151, "DU/2008/1227"⟩, ⟨153, "DU/2003/717"⟩, ⟨154, "DU/2024/278"⟩, ⟨154, "DU/2015/1777"⟩, ⟨166, "DU/2003/1568"⟩, ⟨167, "DU/2004/880"⟩, ⟨168, "DU/2004/880"⟩, ⟨170, "DU/2004/880"⟩, ⟨173, "DU/2024/834"⟩, ⟨173, "DU/2024/1222"⟩, ⟨173, "DU/1994/414"⟩, ⟨189, "DU/2017/1566"⟩, ⟨192, "DU/2017/1566"⟩, ⟨193, "DU/2017/1566"⟩, ⟨198, "DU/2011/981"⟩, ⟨202, "DU/2008/1227"⟩, ⟨217, "DU/2008/1227"⟩, ⟨243, "DU/2008/1227"⟩, ⟨246, "DU/1997/741"⟩, ⟨248, "DU/2011/981"⟩, ⟨254, "DU/1997/348"⟩, ⟨256, "DU/2011/981"⟩, ⟨257, "DU/2011/981"⟩, ⟨268, "DU/2018/1089"⟩, ⟨269, "DU/2024/1464"⟩, ⟨269, "DU/2009/340"⟩, ⟨278, "DU/1997/741"⟩, ⟨280, "DU/2024/1237"⟩, ⟨280, "DU/1997/741"⟩, ⟨282, "DU/1997/44"⟩, ⟨301, "DU/1997/741"⟩, ⟨302, "DU/1997/741"⟩, ⟨304, "DU/1997/741"⟩, ⟨310, "DU/2017/1566"⟩, ⟨312, "DU/2017/1566"⟩, ⟨320, "DU/2017/1566"⟩, ⟨322, "DU/2017/1566"⟩, ⟨324, "DU/1991/444"⟩, ⟨328, "DU/1991/444"⟩, ⟨330, "DU/1997/741"⟩, ⟨337, "DU/1960/168"⟩, ⟨340, "DU/1960/168"⟩, ⟨357, "DU/2024/1685"⟩, ⟨357, "DU/2002/1270"⟩, ⟨360, "DU/2008/1227"⟩, ⟨361, "DU/2008/1227"⟩, ⟨364, "DU/1960/168"⟩, ⟨365, "DU/1960/168"⟩, ⟨366, "DU/1960/168"⟩, ⟨367, "DU/1960/168"⟩, ⟨370, "DU/2008/1227"⟩, ⟨374, "DU/1960/168"⟩, ⟨418, "DU/2007/343"⟩, ⟨419, "DU/2007/343"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2024/405"⟩, ⟨8, "DU/2024/1281"⟩, ⟨10, "DU/2024/1290"⟩, ⟨13, "DU/2024/266"⟩, ⟨14, "DU/2023/120"⟩, ⟨16, "DU/2024/545"⟩, ⟨17, "DU/2024/1151"⟩, ⟨19, "DU/2024/1145"⟩, ⟨40, "DU/2024/1112"⟩, ⟨56, "DU/2024/1420"⟩, ⟨57, "DU/2024/1125"⟩, ⟨61, "DU/2024/1087"⟩, ⟨63, "DU/2024/530"⟩, ⟨66, "DU/2024/320"⟩, ⟨68, "DU/2023/2110"⟩, ⟨70, "DU/2024/1478"⟩, ⟨71, "DU/2024/1130"⟩, ⟨111, "DU/2024/572"⟩, ⟨173, "DU/2024/725"⟩, ⟨280, "DU/2024/1061"⟩, ⟨357, "DU/2024/935"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_630
