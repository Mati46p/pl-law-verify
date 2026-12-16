import PlLaw.Ext

/-! DU/1982/230: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1982_230
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/434" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1969/95" => .uchylony
  | "DU/1971/115" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2022/1375" => .uchylony
  | "DU/2022/1467" => .uchylony
  | "DU/2022/1608" => .uchylony
  | "DU/2022/24" => .obowiazujacy
  | "DU/2022/2561" => .uchylony
  | "DU/2022/2587" => .uchylony
  | "DU/2022/2647" => .uchylony
  | "DU/2022/2651" => .uchylony
  | "DU/2022/479" => .uchylony
  | "DU/2023/1123" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1251" => .uchylony
  | "DU/2023/1414" => .obowiazujacy
  | "DU/2023/1426" => .uchylony
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1448" => .uchylony
  | "DU/2023/1465" => .uchylony
  | "DU/2023/1545" => .uchylony
  | "DU/2023/165" => .uchylony
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1675" => .obowiazujacy
  | "DU/2023/1692" => .obowiazujacy
  | "DU/2023/1703" => .obowiazujacy
  | "DU/2023/1718" => .obowiazujacy
  | "DU/2023/221" => .uchylony
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/535" => .obowiazujacy
  | "DU/2023/550" => .uchylony
  | "DU/2023/57" => .uchylony
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1982/230"⟩, ⟨1, "DU/2023/240"⟩, ⟨2, "DU/2023/803"⟩, ⟨3, "DU/2023/535"⟩, ⟨5, "DU/2023/240"⟩, ⟨6, "DU/2023/803"⟩, ⟨7, "DU/2023/535"⟩, ⟨23, "DU/2023/1718"⟩, ⟨23, "DU/2015/1916"⟩, ⟨38, "DU/2015/1916"⟩, ⟨108, "DU/2023/803"⟩, ⟨108, "DU/1960/168"⟩, ⟨109, "DU/1960/168"⟩, ⟨124, "DU/2022/24"⟩, ⟨125, "DU/2022/24"⟩, ⟨126, "DU/2000/1037"⟩, ⟨170, "DU/1966/151"⟩, ⟨177, "DU/1997/926"⟩, ⟨191, "DU/2023/1429"⟩, ⟨191, "DU/2011/887"⟩, ⟨197, "DU/2004/2135"⟩, ⟨225, "DU/2023/1123"⟩, ⟨225, "DU/2023/1234"⟩, ⟨225, "DU/2023/1703"⟩, ⟨225, "DU/2005/565"⟩, ⟨226, "DU/1960/168"⟩, ⟨227, "DU/1960/168"⟩, ⟨234, "DU/2022/24"⟩, ⟨235, "DU/2022/24"⟩, ⟨310, "DU/1992/86"⟩, ⟨310, "DU/1991/350"⟩, ⟨311, "DU/1997/926"⟩, ⟨361, "DU/1974/141"⟩, ⟨385, "DU/2006/1225"⟩, ⟨386, "DU/2005/565"⟩, ⟨431, "DU/2005/565"⟩, ⟨435, "DU/2011/887"⟩, ⟨436, "DU/2023/641"⟩, ⟨436, "DU/2023/803"⟩, ⟨436, "DU/2023/1414"⟩, ⟨436, "DU/2018/646"⟩, ⟨439, "DU/1960/168"⟩, ⟨440, "DU/1960/168"⟩, ⟨446, "DU/2005/565"⟩, ⟨448, "DU/2022/24"⟩, ⟨627, "DU/2023/1675"⟩, ⟨627, "DU/2023/1692"⟩, ⟨627, "DU/2009/417"⟩, ⟨647, "DU/1997/555"⟩, ⟨716, "DU/2023/1429"⟩, ⟨716, "DU/2023/1672"⟩, ⟨716, "DU/1998/1118"⟩, ⟨719, "DU/1960/168"⟩, ⟨775, "DU/1971/115"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/165"⟩, ⟨23, "DU/2022/1608"⟩, ⟨108, "DU/2023/775"⟩, ⟨124, "DU/2023/550"⟩, ⟨126, "DU/2022/1467"⟩, ⟨170, "DU/2022/479"⟩, ⟨177, "DU/2022/2651"⟩, ⟨191, "DU/2023/1426"⟩, ⟨197, "DU/2022/2561"⟩, ⟨225, "DU/2023/57"⟩, ⟨310, "DU/2022/2587"⟩, ⟨310, "DU/2022/2647"⟩, ⟨361, "DU/2023/1465"⟩, ⟨385, "DU/2023/1448"⟩, ⟨436, "DU/2023/221"⟩, ⟨627, "DU/2023/1545"⟩, ⟨647, "DU/2022/1375"⟩, ⟨716, "DU/2023/1251"⟩, ⟨775, "DU/1959/434"⟩, ⟨775, "DU/1969/95"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1982_230
