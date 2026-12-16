import PlLaw.Ext

/-! DU/2026/1003: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_1003
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/235" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/1069" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2011/451" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1560" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2026/1003" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/1997/943"⟩, ⟨9, "DU/2002/676"⟩, ⟨10, "DU/2006/709"⟩, ⟨11, "DU/2018/1668"⟩, ⟨14, "DU/2002/676"⟩, ⟨18, "DU/1991/350"⟩, ⟨19, "DU/2018/646"⟩, ⟨20, "DU/2018/646"⟩, ⟨21, "DU/2018/646"⟩, ⟨22, "DU/2003/592"⟩, ⟨66, "DU/2018/646"⟩, ⟨135, "DU/1997/943"⟩, ⟨138, "DU/1974/141"⟩, ⟨142, "DU/2016/542"⟩, ⟨146, "DU/2018/1560"⟩, ⟨147, "DU/2011/451"⟩, ⟨150, "DU/1993/34"⟩, ⟨172, "DU/1960/168"⟩, ⟨265, "DU/1974/141"⟩, ⟨267, "DU/2018/1668"⟩, ⟨276, "DU/1997/679"⟩, ⟨287, "DU/2024/1221"⟩, ⟨288, "DU/2024/1221"⟩, ⟨289, "DU/2018/1560"⟩, ⟨289, "DU/2024/1221"⟩, ⟨290, "DU/2018/1560"⟩, ⟨298, "DU/2011/1371"⟩, ⟨305, "DU/2008/1505"⟩, ⟨323, "DU/2015/1240"⟩, ⟨324, "DU/2018/1668"⟩, ⟨332, "DU/1991/235"⟩, ⟨368, "DU/1974/141"⟩, ⟨375, "DU/2018/646"⟩, ⟨376, "DU/2011/1092"⟩, ⟨377, "DU/2018/646"⟩, ⟨378, "DU/1960/168"⟩, ⟨385, "DU/2002/1204"⟩, ⟨396, "DU/1997/553"⟩, ⟨398, "DU/1960/168"⟩, ⟨416, "DU/2005/565"⟩, ⟨433, "DU/2002/1069"⟩, ⟨521, "DU/1960/168"⟩, ⟨525, "DU/1964/296"⟩, ⟨546, "DU/1997/555"⟩, ⟨581, "DU/2026/1003"⟩, ⟨597, "DU/1960/168"⟩, ⟨611, "DU/1960/168"⟩, ⟨623, "DU/2016/542"⟩, ⟨624, "DU/2016/542"⟩, ⟨635, "DU/2016/542"⟩, ⟨644, "DU/2016/542"⟩, ⟨679, "DU/2018/646"⟩, ⟨680, "DU/2002/1679"⟩, ⟨774, "DU/1997/926"⟩, ⟨788, "DU/1964/296"⟩, ⟨791, "DU/1960/168"⟩, ⟨792, "DU/1997/926"⟩, ⟨800, "DU/2001/1148"⟩, ⟨801, "DU/1964/296"⟩, ⟨802, "DU/1966/151"⟩, ⟨803, "DU/1993/34"⟩, ⟨804, "DU/1997/679"⟩, ⟨808, "DU/2002/676"⟩, ⟨809, "DU/2005/1398"⟩, ⟨812, "DU/2006/1119"⟩, ⟨813, "DU/2011/451"⟩, ⟨815, "DU/2026/1003"⟩, ⟨816, "DU/2018/1000"⟩, ⟨817, "DU/2018/1560"⟩, ⟨840, "DU/1964/296"⟩, ⟨840, "DU/1997/679"⟩, ⟨840, "DU/2005/1398"⟩, ⟨840, "DU/2018/1000"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_1003
