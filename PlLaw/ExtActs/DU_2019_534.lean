import PlLaw.Ext

/-! DU/2019/534: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_534
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2000/306" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/114" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/730" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/616" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2010/619" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2024/1089" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2018/1668"⟩, ⟨48, "DU/2018/1668"⟩, ⟨82, "DU/1974/141"⟩, ⟨88, "DU/2000/306"⟩, ⟨101, "DU/2005/114"⟩, ⟨102, "DU/2006/1592"⟩, ⟨123, "DU/2016/64"⟩, ⟨132, "DU/2017/1089"⟩, ⟨166, "DU/2018/1668"⟩, ⟨166, "DU/1974/141"⟩, ⟨213, "DU/1974/141"⟩, ⟨219, "DU/2000/306"⟩, ⟨230, "DU/2005/114"⟩, ⟨254, "DU/2016/64"⟩, ⟨262, "DU/1994/591"⟩, ⟨262, "DU/2017/1089"⟩, ⟨298, "DU/2018/1668"⟩, ⟨298, "DU/1974/141"⟩, ⟨334, "DU/1994/591"⟩, ⟨340, "DU/2016/2259"⟩, ⟨341, "DU/2016/2259"⟩, ⟨342, "DU/2016/2259"⟩, ⟨346, "DU/1991/464"⟩, ⟨360, "DU/2018/1668"⟩, ⟨362, "DU/2010/618"⟩, ⟨363, "DU/2010/619"⟩, ⟨365, "DU/2008/730"⟩, ⟨393, "DU/2018/1668"⟩, ⟨401, "DU/1960/168"⟩, ⟨427, "DU/2003/535"⟩, ⟨448, "DU/2004/1546"⟩, ⟨462, "DU/2011/1092"⟩, ⟨470, "DU/1994/591"⟩, ⟨484, "DU/2018/1668"⟩, ⟨514, "DU/1974/141"⟩, ⟨522, "DU/1974/141"⟩, ⟨572, "DU/2003/535"⟩, ⟨596, "DU/1964/93"⟩, ⟨603, "DU/1964/93"⟩, ⟨620, "DU/1994/83"⟩, ⟨705, "DU/2018/1668"⟩, ⟨706, "DU/2018/1668"⟩, ⟨707, "DU/2018/1668"⟩, ⟨767, "DU/2018/1668"⟩, ⟨772, "DU/2009/1240"⟩, ⟨782, "DU/2003/535"⟩, ⟨844, "DU/2018/1668"⟩, ⟨870, "DU/1974/141"⟩, ⟨872, "DU/2010/618"⟩, ⟨884, "DU/2010/618"⟩, ⟨901, "DU/2018/1668"⟩, ⟨906, "DU/2010/616"⟩, ⟨906, "DU/2018/1668"⟩, ⟨907, "DU/2018/1668"⟩, ⟨909, "DU/2010/618"⟩, ⟨911, "DU/2010/618"⟩, ⟨974, "DU/2018/1668"⟩, ⟨976, "DU/2018/1669"⟩, ⟨984, "DU/2024/1089"⟩, ⟨985, "DU/2010/618"⟩, ⟨986, "DU/2009/1240"⟩, ⟨987, "DU/1997/943"⟩, ⟨988, "DU/2011/1367"⟩, ⟨989, "DU/2018/1669"⟩, ⟨990, "DU/2018/1668"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_534
