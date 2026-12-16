import PlLaw.Ext

/-! DU/2019/1214: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1214
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/679" => .uchylony
  | "DU/2001/804" => .uchylony
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1700" => .obowiazujacy
  | "DU/2007/948" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2037" => .uchylony
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1214" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/55" => .obowiazujacy
  | "DU/2021/170" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/1510" => .uchylony
  | "DU/2022/161" => .uchylony
  | "DU/2022/1650" => .uchylony
  | "DU/2022/1666" => .uchylony
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2022/2061" => .uchylony
  | "DU/2022/2123" => .uchylony
  | "DU/2022/2140" => .obowiazujacy
  | "DU/2022/2378" => .obowiazujacy
  | "DU/2022/2516" => .uchylony
  | "DU/2022/2554" => .uchylony
  | "DU/2022/385" => .obowiazujacy
  | "DU/2022/699" => .uchylony
  | "DU/2022/747" => .obowiazujacy
  | "DU/2022/840" => .uchylony
  | "DU/2023/1030" => .obowiazujacy
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1251" => .uchylony
  | "DU/2023/171" => .uchylony
  | "DU/2023/185" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/261" => .obowiazujacy
  | "DU/2023/294" => .uchylony
  | "DU/2023/415" => .uchylony
  | "DU/2023/535" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/825" => .obowiazujacy
  | "DU/2023/951" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/261"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2019/1214"⟩, ⟨1, "DU/2023/261"⟩, ⟨18, "DU/2023/535"⟩, ⟨18, "DU/2023/803"⟩, ⟨18, "DU/2023/1030"⟩, ⟨18, "DU/1999/549"⟩, ⟨29, "DU/2007/948"⟩, ⟨34, "DU/2013/21"⟩, ⟨38, "DU/2022/385"⟩, ⟨38, "DU/2023/951"⟩, ⟨38, "DU/1997/24"⟩, ⟨38, "DU/2003/1568"⟩, ⟨40, "DU/2021/255"⟩, ⟨49, "DU/2022/2378"⟩, ⟨49, "DU/2002/1007"⟩, ⟨70, "DU/1994/535"⟩, ⟨80, "DU/2023/641"⟩, ⟨80, "DU/2023/803"⟩, ⟨80, "DU/2018/646"⟩, ⟨92, "DU/1998/1118"⟩, ⟨101, "DU/1994/535"⟩, ⟨107, "DU/1999/549"⟩, ⟨154, "DU/2023/825"⟩, ⟨154, "DU/2005/1539"⟩, ⟨157, "DU/2015/1272"⟩, ⟨165, "DU/2018/646"⟩, ⟨186, "DU/2021/170"⟩, ⟨186, "DU/2018/1629"⟩, ⟨191, "DU/2018/1629"⟩, ⟨218, "DU/2015/1272"⟩, ⟨240, "DU/2015/1272"⟩, ⟨269, "DU/2022/1700"⟩, ⟨269, "DU/2022/2140"⟩, ⟨269, "DU/2023/240"⟩, ⟨269, "DU/2023/641"⟩, ⟨269, "DU/1974/141"⟩, ⟨270, "DU/1974/141"⟩, ⟨308, "DU/1990/179"⟩, ⟨330, "DU/2022/747"⟩, ⟨330, "DU/2006/1700"⟩, ⟨358, "DU/2018/646"⟩, ⟨359, "DU/2018/646"⟩, ⟨568, "DU/2023/1088"⟩, ⟨568, "DU/2023/1234"⟩, ⟨568, "DU/2018/1668"⟩, ⟨576, "DU/1999/549"⟩, ⟨586, "DU/1999/549"⟩, ⟨639, "DU/2002/1007"⟩, ⟨657, "DU/2015/1322"⟩, ⟨693, "DU/2023/185"⟩, ⟨693, "DU/2000/1250"⟩, ⟨696, "DU/2000/1250"⟩, ⟨780, "DU/2000/1250"⟩, ⟨788, "DU/2023/803"⟩, ⟨788, "DU/1960/168"⟩, ⟨837, "DU/1960/168"⟩, ⟨848, "DU/1999/549"⟩, ⟨872, "DU/1999/549"⟩, ⟨879, "DU/1999/549"⟩, ⟨934, "DU/1999/549"⟩, ⟨935, "DU/1999/549"⟩, ⟨949, "DU/1999/549"⟩, ⟨1005, "DU/1999/549"⟩, ⟨1010, "DU/1999/549"⟩, ⟨1036, "DU/2018/646"⟩, ⟨1124, "DU/2019/55"⟩, ⟨1187, "DU/2019/55"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1650"⟩, ⟨18, "DU/2022/2516"⟩, ⟨34, "DU/2022/699"⟩, ⟨38, "DU/2022/840"⟩, ⟨40, "DU/2023/294"⟩, ⟨70, "DU/2022/2123"⟩, ⟨80, "DU/2023/221"⟩, ⟨92, "DU/2023/1251"⟩, ⟨154, "DU/2022/2554"⟩, ⟨157, "DU/2023/415"⟩, ⟨269, "DU/2022/1510"⟩, ⟨308, "DU/2023/171"⟩, ⟨568, "DU/2023/742"⟩, ⟨657, "DU/2022/2061"⟩, ⟨693, "DU/2022/1666"⟩, ⟨788, "DU/2023/775"⟩, ⟨1080, "DU/2022/161"⟩, ⟨1080, "DU/2001/804"⟩, ⟨1124, "DU/2018/2037"⟩, ⟨1124, "DU/2001/679"⟩, ⟨1187, "DU/2018/2037"⟩, ⟨1187, "DU/2001/679"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1214
