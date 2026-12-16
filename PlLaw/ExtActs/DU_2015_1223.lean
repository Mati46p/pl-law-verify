import PlLaw.Ext

/-! DU/2015/1223: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1223
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/2784" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1199" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2011/695" => .uchylony
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/202" => .obowiazujacy
  | "DU/2025/303" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨34, "DU/2002/1112"⟩, ⟨52, "DU/1994/591"⟩, ⟨56, "DU/2009/1070"⟩, ⟨57, "DU/2009/1070"⟩, ⟨62, "DU/2002/1112"⟩, ⟨71, "DU/2002/1112"⟩, ⟨73, "DU/2001/627"⟩, ⟨74, "DU/2009/1070"⟩, ⟨82, "DU/2001/627"⟩, ⟨98, "DU/2001/627"⟩, ⟨101, "DU/2016/542"⟩, ⟨102, "DU/1960/168"⟩, ⟨107, "DU/2009/1070"⟩, ⟨126, "DU/2018/647"⟩, ⟨127, "DU/1997/769"⟩, ⟨128, "DU/2004/535"⟩, ⟨215, "DU/1997/926"⟩, ⟨216, "DU/1966/151"⟩, ⟨242, "DU/1960/168"⟩, ⟨277, "DU/1993/211"⟩, ⟨289, "DU/1997/348"⟩, ⟨302, "DU/1960/168"⟩, ⟨323, "DU/1994/414"⟩, ⟨325, "DU/1994/414"⟩, ⟨366, "DU/1995/439"⟩, ⟨367, "DU/1992/86"⟩, ⟨368, "DU/1994/591"⟩, ⟨370, "DU/2017/1089"⟩, ⟨417, "DU/1997/926"⟩, ⟨444, "DU/1993/211"⟩, ⟨445, "DU/2004/1291"⟩, ⟨500, "DU/2009/1070"⟩, ⟨501, "DU/2018/2538"⟩, ⟨502, "DU/2022/1"⟩, ⟨502, "DU/2019/1532"⟩, ⟨507, "DU/2022/202"⟩, ⟨507, "DU/2020/568"⟩, ⟨508, "DU/2020/568"⟩, ⟨609, "DU/2001/627"⟩, ⟨648, "DU/1964/296"⟩, ⟨649, "DU/2001/627"⟩, ⟨658, "DU/2001/627"⟩, ⟨670, "DU/2001/627"⟩, ⟨690, "DU/1960/168"⟩, ⟨771, "DU/2009/1070"⟩, ⟨777, "DU/2002/1270"⟩, ⟨788, "DU/2009/1070"⟩, ⟨868, "DU/1960/168"⟩, ⟨880, "DU/2001/627"⟩, ⟨897, "DU/1960/168"⟩, ⟨915, "DU/1960/168"⟩, ⟨936, "DU/2008/1227"⟩, ⟨948, "DU/2006/1199"⟩, ⟨948, "DU/2015/478"⟩, ⟨949, "DU/2006/1199"⟩, ⟨958, "DU/1991/335"⟩, ⟨1065, "DU/1997/926"⟩, ⟨1067, "DU/1966/151"⟩, ⟨1134, "DU/1997/926"⟩, ⟨1135, "DU/1966/151"⟩, ⟨1208, "DU/1997/926"⟩, ⟨1238, "DU/2015/1223"⟩, ⟨1238, "DU/2011/981"⟩, ⟨1259, "DU/2025/303"⟩, ⟨1270, "DU/2001/627"⟩, ⟨1271, "DU/1991/335"⟩, ⟨1272, "DU/2005/1538"⟩, ⟨1273, "DU/2009/1070"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1089, "DU/2004/2784"⟩, ⟨1095, "DU/2004/2784"⟩, ⟨1096, "DU/2004/2784"⟩, ⟨1201, "DU/2004/2784"⟩, ⟨1204, "DU/2004/2784"⟩, ⟨1237, "DU/2011/695"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1223
