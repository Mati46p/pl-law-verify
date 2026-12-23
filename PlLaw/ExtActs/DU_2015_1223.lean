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
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2011/695" => .uchylony
  | "DU/2016/542" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2019/1532" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2022/1" => .obowiazujacy
  | "DU/2022/202" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨25, "DU/2002/1112"⟩, ⟨45, "DU/1994/591"⟩, ⟨49, "DU/2009/1070"⟩, ⟨50, "DU/2009/1070"⟩, ⟨62, "DU/2002/1112"⟩, ⟨66, "DU/2002/1112"⟩, ⟨81, "DU/2002/1112"⟩, ⟨83, "DU/2001/627"⟩, ⟨84, "DU/2009/1070"⟩, ⟨90, "DU/2001/627"⟩, ⟨105, "DU/2001/627"⟩, ⟨108, "DU/2016/542"⟩, ⟨109, "DU/1960/168"⟩, ⟨114, "DU/2009/1070"⟩, ⟨133, "DU/2018/647"⟩, ⟨134, "DU/1997/769"⟩, ⟨134, "DU/2004/535"⟩, ⟨218, "DU/1997/926"⟩, ⟨219, "DU/1966/151"⟩, ⟨245, "DU/1960/168"⟩, ⟨281, "DU/1993/211"⟩, ⟨293, "DU/1997/348"⟩, ⟨306, "DU/1960/168"⟩, ⟨326, "DU/1994/414"⟩, ⟨328, "DU/1994/414"⟩, ⟨369, "DU/1995/439"⟩, ⟨370, "DU/1992/86"⟩, ⟨371, "DU/1994/591"⟩, ⟨373, "DU/2017/1089"⟩, ⟨421, "DU/1997/926"⟩, ⟨422, "DU/1966/151"⟩, ⟨448, "DU/1993/211"⟩, ⟨449, "DU/2004/1291"⟩, ⟨467, "DU/2009/1070"⟩, ⟨468, "DU/2018/2538"⟩, ⟨480, "DU/2022/1"⟩, ⟨480, "DU/2019/1532"⟩, ⟨485, "DU/2022/202"⟩, ⟨485, "DU/2020/568"⟩, ⟨486, "DU/2020/568"⟩, ⟨589, "DU/2001/627"⟩, ⟨628, "DU/1964/296"⟩, ⟨629, "DU/2001/627"⟩, ⟨638, "DU/2001/627"⟩, ⟨650, "DU/2001/627"⟩, ⟨670, "DU/1960/168"⟩, ⟨752, "DU/2009/1070"⟩, ⟨758, "DU/2002/1270"⟩, ⟨768, "DU/2009/1070"⟩, ⟨842, "DU/1960/168"⟩, ⟨854, "DU/2001/627"⟩, ⟨871, "DU/1960/168"⟩, ⟨888, "DU/1960/168"⟩, ⟨904, "DU/2008/1227"⟩, ⟨935, "DU/1991/335"⟩, ⟨1096, "DU/1997/926"⟩, ⟨1098, "DU/1966/151"⟩, ⟨1177, "DU/1997/926"⟩, ⟨1178, "DU/1966/151"⟩, ⟨1262, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1133, "DU/2004/2784"⟩, ⟨1139, "DU/2004/2784"⟩, ⟨1140, "DU/2004/2784"⟩, ⟨1256, "DU/2004/2784"⟩, ⟨1259, "DU/2004/2784"⟩, ⟨1301, "DU/2011/695"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1223
