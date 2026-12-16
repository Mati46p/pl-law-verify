import PlLaw.Ext

/-! DU/2000/948: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2000_948
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1975/105" => .uchylony
  | "DU/1984/272" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/19" => .uchylony
  | "DU/1990/191" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/163" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/474" => .uchylony
  | "DU/1997/484" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1382" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2002/1824" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/63" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2008/1289" => .obowiazujacy
  | "DU/2008/1381" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/1923" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2019/1798" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | "DU/2025/620" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2016/2259"⟩, ⟨14, "DU/2000/1037"⟩, ⟨48, "DU/2025/1661"⟩, ⟨54, "DU/1984/272"⟩, ⟨55, "DU/2003/789"⟩, ⟨62, "DU/2003/789"⟩, ⟨70, "DU/2016/2259"⟩, ⟨72, "DU/2016/2259"⟩, ⟨77, "DU/2000/1037"⟩, ⟨79, "DU/1997/741"⟩, ⟨82, "DU/2003/789"⟩, ⟨84, "DU/2000/1037"⟩, ⟨85, "DU/2003/592"⟩, ⟨86, "DU/1991/444"⟩, ⟨91, "DU/2003/789"⟩, ⟨92, "DU/1994/591"⟩, ⟨93, "DU/2016/2259"⟩, ⟨98, "DU/2018/1089"⟩, ⟨113, "DU/2018/1089"⟩, ⟨114, "DU/2018/1089"⟩, ⟨115, "DU/2018/1089"⟩, ⟨139, "DU/1997/741"⟩, ⟨140, "DU/1997/741"⟩, ⟨143, "DU/1997/926"⟩, ⟨155, "DU/2000/1037"⟩, ⟨157, "DU/2016/2259"⟩, ⟨200, "DU/2002/1287"⟩, ⟨202, "DU/2002/1287"⟩, ⟨207, "DU/1997/926"⟩, ⟨211, "DU/1992/86"⟩, ⟨212, "DU/1992/86"⟩, ⟨215, "DU/1997/926"⟩, ⟨218, "DU/1992/86"⟩, ⟨220, "DU/2003/789"⟩, ⟨224, "DU/1997/926"⟩, ⟨256, "DU/1964/93"⟩, ⟨256, "DU/2005/1539"⟩, ⟨290, "DU/1997/484"⟩, ⟨312, "DU/1960/168"⟩, ⟨403, "DU/2000/1037"⟩, ⟨416, "DU/2009/1240"⟩, ⟨420, "DU/2009/1240"⟩, ⟨425, "DU/2000/1037"⟩, ⟨429, "DU/2009/1240"⟩, ⟨432, "DU/2000/1037"⟩, ⟨438, "DU/1990/191"⟩, ⟨446, "DU/1997/741"⟩, ⟨477, "DU/2017/1529"⟩, ⟨477, "DU/2018/1089"⟩, ⟨479, "DU/2017/1529"⟩, ⟨480, "DU/2018/1089"⟩, ⟨481, "DU/2018/1089"⟩, ⟨487, "DU/2006/61"⟩, ⟨491, "DU/2003/789"⟩, ⟨491, "DU/2003/873"⟩, ⟨491, "DU/2003/1568"⟩, ⟨495, "DU/2003/1568"⟩, ⟨502, "DU/2003/789"⟩, ⟨510, "DU/2003/1568"⟩, ⟨510, "DU/2003/873"⟩, ⟨512, "DU/1989/163"⟩, ⟨512, "DU/1994/414"⟩, ⟨514, "DU/1994/591"⟩, ⟨517, "DU/1997/741"⟩, ⟨524, "DU/1997/926"⟩, ⟨534, "DU/2003/789"⟩, ⟨538, "DU/2016/1923"⟩, ⟨542, "DU/1964/93"⟩, ⟨548, "DU/1974/141"⟩, ⟨552, "DU/1997/741"⟩, ⟨575, "DU/1997/741"⟩, ⟨589, "DU/2001/733"⟩, ⟨593, "DU/1990/191"⟩, ⟨628, "DU/1974/141"⟩, ⟨639, "DU/1974/141"⟩, ⟨650, "DU/1960/168"⟩, ⟨661, "DU/2004/1546"⟩, ⟨667, "DU/2004/1546"⟩, ⟨669, "DU/2004/1546"⟩, ⟨675, "DU/2004/1546"⟩, ⟨681, "DU/1974/141"⟩, ⟨682, "DU/1974/141"⟩, ⟨696, "DU/1998/1118"⟩, ⟨708, "DU/1994/163"⟩, ⟨743, "DU/1997/769"⟩, ⟨743, "DU/2000/1037"⟩, ⟨745, "DU/2025/1661"⟩, ⟨746, "DU/2003/789"⟩, ⟨747, "DU/2019/1798"⟩, ⟨748, "DU/2008/1381"⟩, ⟨750, "DU/2003/63"⟩, ⟨751, "DU/2001/1382"⟩, ⟨752, "DU/2002/1824"⟩, ⟨756, "DU/2008/1289"⟩, ⟨757, "DU/2003/844"⟩, ⟨758, "DU/1998/1118"⟩, ⟨759, "DU/2002/253"⟩, ⟨760, "DU/2025/620"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1995/474"⟩, ⟨607, "DU/1990/19"⟩, ⟨696, "DU/1975/105"⟩, ⟨760, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_948
