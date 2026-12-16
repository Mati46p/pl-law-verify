import PlLaw.Ext

/-! DU/2002/1270: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1270
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1996/475" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2002/1271" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/2200" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2024/1685" => .obowiazujacy
  | "DU/2025/1882" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/1960/168"⟩, ⟨6, "DU/1997/926"⟩, ⟨6, "DU/2016/1947"⟩, ⟨7, "DU/1997/926"⟩, ⟨11, "DU/1960/168"⟩, ⟨20, "DU/2006/1043"⟩, ⟨27, "DU/2018/646"⟩, ⟨37, "DU/2005/565"⟩, ⟨50, "DU/2005/565"⟩, ⟨54, "DU/2020/2320"⟩, ⟨55, "DU/2005/565"⟩, ⟨120, "DU/2016/2261"⟩, ⟨159, "DU/2005/565"⟩, ⟨194, "DU/2020/2320"⟩, ⟨200, "DU/2005/565"⟩, ⟨203, "DU/1960/168"⟩, ⟨205, "DU/2005/565"⟩, ⟨214, "DU/2005/565"⟩, ⟨215, "DU/2020/2320"⟩, ⟨225, "DU/2013/1650"⟩, ⟨237, "DU/2013/1650"⟩, ⟨260, "DU/1997/926"⟩, ⟨299, "DU/1960/168"⟩, ⟨309, "DU/1960/168"⟩, ⟨315, "DU/1960/168"⟩, ⟨317, "DU/1960/168"⟩, ⟨319, "DU/2012/1529"⟩, ⟨322, "DU/2012/1529"⟩, ⟨329, "DU/2020/2320"⟩, ⟨349, "DU/2012/1529"⟩, ⟨360, "DU/2012/1529"⟩, ⟨383, "DU/2005/565"⟩, ⟨408, "DU/2012/1529"⟩, ⟨409, "DU/2020/2320"⟩, ⟨475, "DU/1964/296"⟩, ⟨519, "DU/1960/168"⟩, ⟨523, "DU/1960/168"⟩, ⟨539, "DU/2016/996"⟩, ⟨543, "DU/2019/2200"⟩, ⟨618, "DU/1960/168"⟩, ⟨619, "DU/1960/168"⟩, ⟨620, "DU/1960/168"⟩, ⟨627, "DU/1997/926"⟩, ⟨644, "DU/1960/168"⟩, ⟨655, "DU/1964/93"⟩, ⟨717, "DU/1996/475"⟩, ⟨815, "DU/2005/1398"⟩, ⟨906, "DU/2003/873"⟩, ⟨926, "DU/2015/1255"⟩, ⟨1087, "DU/1964/296"⟩, ⟨1099, "DU/1964/296"⟩, ⟨1100, "DU/2002/1271"⟩, ⟨1102, "DU/2003/873"⟩, ⟨1104, "DU/2024/1685"⟩, ⟨1106, "DU/2025/769"⟩, ⟨1109, "DU/2020/2320"⟩, ⟨1110, "DU/2025/1427"⟩, ⟨1137, "DU/2023/1860"⟩, ⟨1157, "DU/2025/1882"⟩, ⟨1163, "DU/2002/1271"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1101, "DU/2004/1807"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1270
