import PlLaw.Ext

/-! DU/2017/708: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_708
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1367" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/1825" => .uchylony
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2023/104" => .uchylony
  | "DU/2023/1047" => .uchylony
  | "DU/2023/1523" => .obowiazujacy
  | "DU/2023/1542" => .uchylony
  | "DU/2023/1550" => .uchylony
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/1640" => .uchylony
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/2383" => .uchylony
  | "DU/2023/2505" => .uchylony
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/615" => .uchylony
  | "DU/2024/307" => .uchylony
  | "DU/2024/361" => .uchylony
  | "DU/2024/37" => .uchylony
  | "DU/2024/402" => .uchylony
  | "DU/2024/534" => .uchylony
  | "DU/2024/643" => .obowiazujacy
  | "DU/2024/652" => .uchylony
  | "DU/2024/686" => .uchylony
  | "DU/2024/697" => .uchylony
  | "DU/2024/728" => .uchylony
  | "DU/2024/731" => .obowiazujacy
  | "DU/2024/852" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2024/859" => .obowiazujacy
  | "DU/2024/879" => .obowiazujacy
  | "DU/2024/977" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1523"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2017/708"⟩, ⟨1, "DU/2023/1523"⟩, ⟨9, "DU/1997/602"⟩, ⟨10, "DU/2024/731"⟩, ⟨10, "DU/2003/789"⟩, ⟨18, "DU/2023/1598"⟩, ⟨18, "DU/2023/1723"⟩, ⟨18, "DU/2009/11"⟩, ⟨21, "DU/2024/852"⟩, ⟨21, "DU/2004/535"⟩, ⟨25, "DU/2004/535"⟩, ⟨28, "DU/2009/11"⟩, ⟨31, "DU/2009/11"⟩, ⟨33, "DU/1997/602"⟩, ⟨34, "DU/2003/789"⟩, ⟨43, "DU/2009/11"⟩, ⟨62, "DU/2001/1381"⟩, ⟨64, "DU/2009/11"⟩, ⟨77, "DU/2009/11"⟩, ⟨79, "DU/2024/467"⟩, ⟨79, "DU/2012/1529"⟩, ⟨84, "DU/2009/11"⟩, ⟨85, "DU/2009/11"⟩, ⟨104, "DU/2015/1826"⟩, ⟨120, "DU/2006/1410"⟩, ⟨127, "DU/2005/565"⟩, ⟨132, "DU/2009/11"⟩, ⟨134, "DU/2010/618"⟩, ⟨137, "DU/2010/618"⟩, ⟨140, "DU/2024/731"⟩, ⟨140, "DU/2001/1371"⟩, ⟨147, "DU/2010/618"⟩, ⟨152, "DU/2004/535"⟩, ⟨164, "DU/2009/11"⟩, ⟨168, "DU/2004/535"⟩, ⟨188, "DU/2001/1371"⟩, ⟨189, "DU/2009/11"⟩, ⟨202, "DU/2009/11"⟩, ⟨207, "DU/2009/11"⟩, ⟨208, "DU/2009/11"⟩, ⟨225, "DU/2004/535"⟩, ⟨229, "DU/2009/11"⟩, ⟨237, "DU/2001/1371"⟩, ⟨252, "DU/2009/11"⟩, ⟨266, "DU/2009/11"⟩, ⟨268, "DU/2009/11"⟩, ⟨279, "DU/2009/11"⟩, ⟨291, "DU/2009/11"⟩, ⟨293, "DU/2009/11"⟩, ⟨305, "DU/2009/11"⟩, ⟨324, "DU/2001/1371"⟩, ⟨372, "DU/2009/11"⟩, ⟨373, "DU/2009/11"⟩, ⟨390, "DU/2023/891"⟩, ⟨395, "DU/2016/1947"⟩, ⟨439, "DU/2001/1381"⟩, ⟨477, "DU/2001/1381"⟩, ⟨478, "DU/2001/1381"⟩, ⟨479, "DU/2001/1381"⟩, ⟨480, "DU/2001/1381"⟩, ⟨481, "DU/2001/1381"⟩, ⟨484, "DU/2001/1381"⟩, ⟨485, "DU/2004/535"⟩, ⟨486, "DU/1964/296"⟩, ⟨488, "DU/2024/643"⟩, ⟨488, "DU/2011/1367"⟩, ⟨490, "DU/2001/1381"⟩, ⟨493, "DU/2011/1367"⟩, ⟨494, "DU/1997/555"⟩, ⟨500, "DU/2023/2760"⟩, ⟨500, "DU/2024/879"⟩, ⟨500, "DU/1997/926"⟩, ⟨501, "DU/2001/1381"⟩, ⟨506, "DU/2001/1371"⟩, ⟨509, "DU/2001/1371"⟩, ⟨526, "DU/1997/602"⟩, ⟨553, "DU/2009/11"⟩, ⟨571, "DU/1997/926"⟩, ⟨581, "DU/2016/1947"⟩, ⟨594, "DU/2023/2760"⟩, ⟨594, "DU/2024/858"⟩, ⟨594, "DU/2024/859"⟩, ⟨594, "DU/1966/151"⟩, ⟨605, "DU/2001/1148"⟩, ⟨606, "DU/2019/1123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/104"⟩, ⟨9, "DU/2023/1047"⟩, ⟨10, "DU/2024/697"⟩, ⟨18, "DU/2023/1542"⟩, ⟨21, "DU/2024/361"⟩, ⟨62, "DU/2024/686"⟩, ⟨79, "DU/2023/1640"⟩, ⟨104, "DU/2015/1825"⟩, ⟨120, "DU/2024/652"⟩, ⟨127, "DU/2024/307"⟩, ⟨134, "DU/2024/534"⟩, ⟨140, "DU/2024/728"⟩, ⟨395, "DU/2023/615"⟩, ⟨486, "DU/2023/1550"⟩, ⟨494, "DU/2024/37"⟩, ⟨500, "DU/2023/2383"⟩, ⟨594, "DU/2023/2505"⟩, ⟨605, "DU/2024/977"⟩, ⟨606, "DU/2024/402"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_708
