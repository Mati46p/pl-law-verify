import PlLaw.Ext

/-! DU/2017/648: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_648
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2024/1685" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨18, "DU/1991/350"⟩, ⟨19, "DU/1992/86"⟩, ⟨20, "DU/1997/926"⟩, ⟨21, "DU/2018/723"⟩, ⟨26, "DU/2016/1947"⟩, ⟨55, "DU/2019/125"⟩, ⟨193, "DU/2016/1947"⟩, ⟨235, "DU/1997/939"⟩, ⟨236, "DU/1997/939"⟩, ⟨333, "DU/1964/93"⟩, ⟨354, "DU/2015/1844"⟩, ⟨393, "DU/1994/591"⟩, ⟨464, "DU/2011/1175"⟩, ⟨466, "DU/2004/1546"⟩, ⟨475, "DU/2005/565"⟩, ⟨526, "DU/2005/565"⟩, ⟨734, "DU/2011/1175"⟩, ⟨766, "DU/1964/93"⟩, ⟨925, "DU/2020/2320"⟩, ⟨1013, "DU/2019/2200"⟩, ⟨1069, "DU/2019/2200"⟩, ⟨1070, "DU/2019/2200"⟩, ⟨1073, "DU/2024/1685"⟩, ⟨1074, "DU/2024/1685"⟩, ⟨1075, "DU/2024/1685"⟩, ⟨1076, "DU/2024/1685"⟩, ⟨1077, "DU/2024/1685"⟩, ⟨1078, "DU/2024/1685"⟩, ⟨1079, "DU/2024/1685"⟩, ⟨1080, "DU/2024/1685"⟩, ⟨1081, "DU/2024/1685"⟩, ⟨1082, "DU/2024/1685"⟩, ⟨1083, "DU/2024/1685"⟩, ⟨1084, "DU/2024/1685"⟩, ⟨1085, "DU/2024/1685"⟩, ⟨1090, "DU/2024/1685"⟩, ⟨1095, "DU/2024/1685"⟩, ⟨1099, "DU/2024/1685"⟩, ⟨1103, "DU/2024/1685"⟩, ⟨1112, "DU/2024/1685"⟩, ⟨1116, "DU/2024/1685"⟩, ⟨1149, "DU/2005/565"⟩, ⟨1173, "DU/2005/565"⟩, ⟨1292, "DU/1994/591"⟩, ⟨1315, "DU/2005/565"⟩, ⟨1412, "DU/2020/2320"⟩, ⟨1547, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_648
