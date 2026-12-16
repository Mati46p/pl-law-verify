import PlLaw.Ext

/-! DU/2011/1368: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1368
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1545" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1674" => .obowiazujacy
  | "DU/2008/1055" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2015/1274" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/32" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2021/234" => .obowiazujacy
  | "DU/2025/1535" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨28, "DU/2021/234"⟩, ⟨43, "DU/2015/222"⟩, ⟨64, "DU/2001/43"⟩, ⟨217, "DU/2017/32"⟩, ⟨285, "DU/1991/131"⟩, ⟨340, "DU/2017/32"⟩, ⟨342, "DU/2017/32"⟩, ⟨344, "DU/2016/542"⟩, ⟨378, "DU/2015/1274"⟩, ⟨406, "DU/1960/168"⟩, ⟨412, "DU/1964/93"⟩, ⟨417, "DU/1997/44"⟩, ⟨424, "DU/2015/1274"⟩, ⟨556, "DU/1964/93"⟩, ⟨557, "DU/1997/44"⟩, ⟨582, "DU/1974/141"⟩, ⟨614, "DU/1960/168"⟩, ⟨622, "DU/2008/1055"⟩, ⟨700, "DU/2001/43"⟩, ⟨704, "DU/2001/43"⟩, ⟨758, "DU/2001/43"⟩, ⟨797, "DU/1960/168"⟩, ⟨798, "DU/1960/168"⟩, ⟨808, "DU/2015/222"⟩, ⟨809, "DU/2001/43"⟩, ⟨813, "DU/2018/1668"⟩, ⟨872, "DU/1974/141"⟩, ⟨873, "DU/1982/214"⟩, ⟨883, "DU/2001/1198"⟩, ⟨926, "DU/1991/131"⟩, ⟨958, "DU/2002/1112"⟩, ⟨977, "DU/1997/602"⟩, ⟨1013, "DU/1995/243"⟩, ⟨1016, "DU/1995/243"⟩, ⟨1032, "DU/1995/243"⟩, ⟨1048, "DU/1997/44"⟩, ⟨1072, "DU/1995/243"⟩, ⟨1212, "DU/1960/168"⟩, ⟨1213, "DU/1960/168"⟩, ⟨1279, "DU/2021/234"⟩, ⟨1290, "DU/1991/131"⟩, ⟨1298, "DU/2021/234"⟩, ⟨1299, "DU/2021/234"⟩, ⟨1302, "DU/1991/131"⟩, ⟨1308, "DU/2021/234"⟩, ⟨1310, "DU/2021/234"⟩, ⟨1312, "DU/2021/234"⟩, ⟨1318, "DU/2021/234"⟩, ⟨1319, "DU/1995/243"⟩, ⟨1322, "DU/2021/234"⟩, ⟨1358, "DU/2013/1635"⟩, ⟨1379, "DU/1995/243"⟩, ⟨1381, "DU/2001/1545"⟩, ⟨1441, "DU/2002/1674"⟩, ⟨1462, "DU/1991/131"⟩, ⟨1567, "DU/2011/1368"⟩, ⟨1593, "DU/2025/1535"⟩, ⟨1616, "DU/1995/243"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1141, "DU/1997/117"⟩, ⟨1566, "DU/2000/1156"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1368
