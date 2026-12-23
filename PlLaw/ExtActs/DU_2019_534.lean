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
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2018/1668"⟩, ⟨47, "DU/2018/1668"⟩, ⟨80, "DU/1974/141"⟩, ⟨86, "DU/2000/306"⟩, ⟨99, "DU/2005/114"⟩, ⟨100, "DU/2006/1592"⟩, ⟨121, "DU/2016/64"⟩, ⟨130, "DU/2017/1089"⟩, ⟨162, "DU/2018/1668"⟩, ⟨162, "DU/1974/141"⟩, ⟨208, "DU/1974/141"⟩, ⟨214, "DU/2000/306"⟩, ⟨225, "DU/2005/114"⟩, ⟨226, "DU/2006/1592"⟩, ⟨249, "DU/2016/64"⟩, ⟨257, "DU/1994/591"⟩, ⟨257, "DU/2017/1089"⟩, ⟨292, "DU/2018/1668"⟩, ⟨292, "DU/1974/141"⟩, ⟨328, "DU/1994/591"⟩, ⟨334, "DU/2016/2259"⟩, ⟨335, "DU/2016/2259"⟩, ⟨336, "DU/2016/2259"⟩, ⟨340, "DU/1991/464"⟩, ⟨354, "DU/2018/1668"⟩, ⟨356, "DU/2010/618"⟩, ⟨357, "DU/2010/619"⟩, ⟨359, "DU/2008/730"⟩, ⟨387, "DU/2018/1668"⟩, ⟨395, "DU/1960/168"⟩, ⟨421, "DU/2003/535"⟩, ⟨432, "DU/2004/1546"⟩, ⟨444, "DU/2011/1092"⟩, ⟨452, "DU/1994/591"⟩, ⟨466, "DU/2018/1668"⟩, ⟨495, "DU/1974/141"⟩, ⟨503, "DU/1974/141"⟩, ⟨553, "DU/2003/535"⟩, ⟨577, "DU/1964/93"⟩, ⟨584, "DU/1964/93"⟩, ⟨601, "DU/1994/83"⟩, ⟨683, "DU/2018/1668"⟩, ⟨684, "DU/2018/1668"⟩, ⟨685, "DU/2018/1668"⟩, ⟨745, "DU/2018/1668"⟩, ⟨750, "DU/2009/1240"⟩, ⟨759, "DU/2003/535"⟩, ⟨852, "DU/2018/1668"⟩, ⟨880, "DU/1974/141"⟩, ⟨882, "DU/2010/618"⟩, ⟨892, "DU/2010/618"⟩, ⟨909, "DU/2018/1668"⟩, ⟨913, "DU/2010/616"⟩, ⟨913, "DU/2018/1668"⟩, ⟨914, "DU/2018/1668"⟩, ⟨916, "DU/2010/618"⟩, ⟨918, "DU/2010/618"⟩, ⟨977, "DU/2018/1668"⟩, ⟨979, "DU/2018/1669"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_534
