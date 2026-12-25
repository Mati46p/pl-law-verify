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
  | "DU/1997/591" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2025/1661" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2016/2259"⟩, ⟨14, "DU/2000/1037"⟩, ⟨48, "DU/2025/1661"⟩, ⟨54, "DU/1984/272"⟩, ⟨55, "DU/2003/789"⟩, ⟨62, "DU/2003/789"⟩, ⟨70, "DU/2016/2259"⟩, ⟨72, "DU/2016/2259"⟩, ⟨77, "DU/2000/1037"⟩, ⟨79, "DU/1997/741"⟩, ⟨82, "DU/2003/789"⟩, ⟨84, "DU/2000/1037"⟩, ⟨85, "DU/2003/592"⟩, ⟨86, "DU/1991/444"⟩, ⟨91, "DU/2003/789"⟩, ⟨92, "DU/1994/591"⟩, ⟨93, "DU/2016/2259"⟩, ⟨98, "DU/2018/1089"⟩, ⟨113, "DU/2018/1089"⟩, ⟨114, "DU/2018/1089"⟩, ⟨115, "DU/2018/1089"⟩, ⟨139, "DU/1997/741"⟩, ⟨140, "DU/1997/741"⟩, ⟨143, "DU/1997/926"⟩, ⟨155, "DU/2000/1037"⟩, ⟨157, "DU/2016/2259"⟩, ⟨200, "DU/2002/1287"⟩, ⟨202, "DU/2002/1287"⟩, ⟨207, "DU/1997/926"⟩, ⟨211, "DU/1992/86"⟩, ⟨212, "DU/1992/86"⟩, ⟨217, "DU/1997/926"⟩, ⟨220, "DU/1992/86"⟩, ⟨222, "DU/2003/789"⟩, ⟨227, "DU/1997/926"⟩, ⟨259, "DU/1964/93"⟩, ⟨259, "DU/2005/1539"⟩, ⟨293, "DU/1997/484"⟩, ⟨315, "DU/1960/168"⟩, ⟨410, "DU/2000/1037"⟩, ⟨423, "DU/2009/1240"⟩, ⟨427, "DU/2009/1240"⟩, ⟨432, "DU/2000/1037"⟩, ⟨436, "DU/2009/1240"⟩, ⟨439, "DU/2000/1037"⟩, ⟨445, "DU/1990/191"⟩, ⟨453, "DU/1997/741"⟩, ⟨484, "DU/2017/1529"⟩, ⟨484, "DU/2018/1089"⟩, ⟨486, "DU/2017/1529"⟩, ⟨487, "DU/2018/1089"⟩, ⟨488, "DU/2018/1089"⟩, ⟨494, "DU/2006/61"⟩, ⟨498, "DU/2003/789"⟩, ⟨498, "DU/2003/873"⟩, ⟨498, "DU/2003/1568"⟩, ⟨502, "DU/2003/1568"⟩, ⟨509, "DU/2003/789"⟩, ⟨517, "DU/2003/1568"⟩, ⟨517, "DU/2003/873"⟩, ⟨519, "DU/1989/163"⟩, ⟨519, "DU/1994/414"⟩, ⟨521, "DU/1994/591"⟩, ⟨524, "DU/1997/741"⟩, ⟨531, "DU/1997/926"⟩, ⟨540, "DU/2003/789"⟩, ⟨547, "DU/1964/93"⟩, ⟨553, "DU/1974/141"⟩, ⟨557, "DU/1997/741"⟩, ⟨579, "DU/1997/741"⟩, ⟨593, "DU/2001/733"⟩, ⟨597, "DU/1990/191"⟩, ⟨632, "DU/1974/141"⟩, ⟨643, "DU/1974/141"⟩, ⟨654, "DU/1960/168"⟩, ⟨666, "DU/2004/1546"⟩, ⟨672, "DU/2004/1546"⟩, ⟨674, "DU/2004/1546"⟩, ⟨680, "DU/2004/1546"⟩, ⟨686, "DU/1974/141"⟩, ⟨687, "DU/1974/141"⟩, ⟨710, "DU/1998/1118"⟩, ⟨722, "DU/1994/163"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1995/474"⟩, ⟨60, "DU/1997/591"⟩, ⟨611, "DU/1990/19"⟩, ⟨710, "DU/1975/105"⟩, ⟨755, "DU/1995/474"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2000_948
