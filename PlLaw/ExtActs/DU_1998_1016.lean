import PlLaw.Ext

/-! DU/1998/1016: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_1016
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1952/9" => .obowiazujacy
  | "DU/1959/62" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1969/94" => .uchylony
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1984/98" => .uchylony
  | "DU/1985/170" => .uchylony
  | "DU/1991/149" => .obowiazujacy
  | "DU/1991/195" => .uchylony
  | "DU/1991/493" => .obowiazujacy
  | "DU/1991/75" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/993" => .uchylony
  | "DU/2009/1323" => .uchylony
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2018/1914" => .obowiazujacy
  | "DU/2018/2529" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/742" => .uchylony
  | "DU/2020/194" => .uchylony
  | "DU/2020/1947" => .uchylony
  | "DU/2021/1633" => .uchylony
  | "DU/2021/1693" => .uchylony
  | "DU/2021/177" => .uchylony
  | "DU/2021/1899" => .uchylony
  | "DU/2022/1124" => .uchylony
  | "DU/2022/1247" => .uchylony
  | "DU/2022/1259" => .obowiazujacy
  | "DU/2022/1283" => .obowiazujacy
  | "DU/2022/1360" => .uchylony
  | "DU/2022/1459" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | "DU/2022/1512" => .obowiazujacy
  | "DU/2022/1846" => .obowiazujacy
  | "DU/2022/1855" => .obowiazujacy
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2039" => .obowiazujacy
  | "DU/2022/2151" => .uchylony
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2290" => .uchylony
  | "DU/2022/2311" => .obowiazujacy
  | "DU/2022/2337" => .obowiazujacy
  | "DU/2022/2339" => .obowiazujacy
  | "DU/2022/329" => .uchylony
  | "DU/2022/385" => .obowiazujacy
  | "DU/2022/557" => .uchylony
  | "DU/2022/655" => .obowiazujacy
  | "DU/2022/896" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1998/1016"⟩, ⟨1, "DU/2022/375"⟩, ⟨2, "DU/2022/1283"⟩, ⟨3, "DU/2022/1259"⟩, ⟨5, "DU/2022/375"⟩, ⟨6, "DU/2022/1283"⟩, ⟨7, "DU/2022/1259"⟩, ⟨12, "DU/1991/149"⟩, ⟨26, "DU/2022/1459"⟩, ⟨26, "DU/2022/1512"⟩, ⟨29, "DU/1952/9"⟩, ⟨29, "DU/1952/10"⟩, ⟨29, "DU/1952/213"⟩, ⟨29, "DU/1998/177"⟩, ⟨122, "DU/2022/2311"⟩, ⟨122, "DU/1971/114"⟩, ⟨122, "DU/2001/1148"⟩, ⟨229, "DU/2022/655"⟩, ⟨229, "DU/2022/1933"⟩, ⟨229, "DU/2010/1228"⟩, ⟨276, "DU/2006/1592"⟩, ⟨278, "DU/1991/149"⟩, ⟨339, "DU/2022/655"⟩, ⟨339, "DU/2022/1457"⟩, ⟨339, "DU/2022/1855"⟩, ⟨339, "DU/2002/1270"⟩, ⟨368, "DU/2022/1933"⟩, ⟨368, "DU/2022/2042"⟩, ⟨368, "DU/2012/1529"⟩, ⟨390, "DU/2018/1914"⟩, ⟨390, "DU/1984/24"⟩, ⟨409, "DU/2006/1592"⟩, ⟨415, "DU/2002/1270"⟩, ⟨431, "DU/2022/1488"⟩, ⟨431, "DU/2022/2185"⟩, ⟨431, "DU/2002/676"⟩, ⟨435, "DU/2002/676"⟩, ⟨439, "DU/1960/168"⟩, ⟨455, "DU/1991/149"⟩, ⟨468, "DU/2022/1259"⟩, ⟨468, "DU/2016/177"⟩, ⟨475, "DU/2016/177"⟩, ⟨493, "DU/2006/1592"⟩, ⟨520, "DU/2006/1592"⟩, ⟨522, "DU/2007/561"⟩, ⟨531, "DU/2006/1592"⟩, ⟨566, "DU/2022/1846"⟩, ⟨566, "DU/2022/2185"⟩, ⟨566, "DU/1997/741"⟩, ⟨567, "DU/1997/741"⟩, ⟨574, "DU/1959/62"⟩, ⟨638, "DU/2018/2529"⟩, ⟨642, "DU/2022/2039"⟩, ⟨642, "DU/1991/75"⟩, ⟨649, "DU/2022/2337"⟩, ⟨649, "DU/2022/2339"⟩, ⟨649, "DU/1964/93"⟩, ⟨657, "DU/1991/493"⟩, ⟨658, "DU/2022/385"⟩, ⟨658, "DU/1997/24"⟩, ⟨662, "DU/1991/493"⟩, ⟨679, "DU/1982/214"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/177"⟩, ⟨12, "DU/2021/1693"⟩, ⟨26, "DU/2021/1633"⟩, ⟨26, "DU/1969/94"⟩, ⟨122, "DU/2022/2151"⟩, ⟨122, "DU/2022/1124"⟩, ⟨229, "DU/2019/742"⟩, ⟨339, "DU/2022/329"⟩, ⟨368, "DU/2022/896"⟩, ⟨431, "DU/2022/557"⟩, ⟨468, "DU/2022/1247"⟩, ⟨566, "DU/2021/1899"⟩, ⟨574, "DU/2020/1947"⟩, ⟨649, "DU/2022/1360"⟩, ⟨657, "DU/2020/194"⟩, ⟨678, "DU/2008/993"⟩, ⟨678, "DU/2009/1323"⟩, ⟨678, "DU/1985/170"⟩, ⟨679, "DU/2022/2290"⟩, ⟨681, "DU/1984/98"⟩, ⟨681, "DU/1991/195"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_1016
