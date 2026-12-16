import PlLaw.Ext

/-! DU/2006/709: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_709
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1999/1" => .obowiazujacy
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1326" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2006/711" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/2333" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2025/179" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2002/676"⟩, ⟨11, "DU/1996/492"⟩, ⟨15, "DU/1997/553"⟩, ⟨16, "DU/1997/553"⟩, ⟨18, "DU/1997/553"⟩, ⟨19, "DU/1997/553"⟩, ⟨20, "DU/2000/1250"⟩, ⟨22, "DU/1997/553"⟩, ⟨25, "DU/2010/1228"⟩, ⟨65, "DU/2002/676"⟩, ⟨66, "DU/2002/676"⟩, ⟨89, "DU/2020/2320"⟩, ⟨100, "DU/2022/655"⟩, ⟨101, "DU/1974/141"⟩, ⟨107, "DU/2010/1228"⟩, ⟨109, "DU/1998/1016"⟩, ⟨110, "DU/1999/1"⟩, ⟨138, "DU/2006/710"⟩, ⟨143, "DU/2010/1228"⟩, ⟨165, "DU/1997/553"⟩, ⟨185, "DU/2013/628"⟩, ⟨197, "DU/2013/628"⟩, ⟨198, "DU/2013/628"⟩, ⟨200, "DU/2013/628"⟩, ⟨201, "DU/2013/628"⟩, ⟨202, "DU/2013/628"⟩, ⟨223, "DU/1997/555"⟩, ⟨226, "DU/1997/555"⟩, ⟨228, "DU/2018/646"⟩, ⟨231, "DU/1997/555"⟩, ⟨238, "DU/1997/555"⟩, ⟨239, "DU/1997/555"⟩, ⟨244, "DU/1997/555"⟩, ⟨252, "DU/2024/1221"⟩, ⟨253, "DU/2012/1529"⟩, ⟨254, "DU/2002/1204"⟩, ⟨281, "DU/2024/1221"⟩, ⟨282, "DU/2024/1221"⟩, ⟨292, "DU/1997/555"⟩, ⟨298, "DU/1997/555"⟩, ⟨304, "DU/2019/125"⟩, ⟨310, "DU/2019/53"⟩, ⟨313, "DU/2019/53"⟩, ⟨335, "DU/1981/101"⟩, ⟨340, "DU/1993/34"⟩, ⟨341, "DU/1984/24"⟩, ⟨357, "DU/1997/679"⟩, ⟨368, "DU/1997/553"⟩, ⟨388, "DU/2013/628"⟩, ⟨394, "DU/2006/710"⟩, ⟨396, "DU/2022/655"⟩, ⟨397, "DU/2006/710"⟩, ⟨398, "DU/2006/710"⟩, ⟨399, "DU/2021/2333"⟩, ⟨399, "DU/2006/710"⟩, ⟨401, "DU/2006/710"⟩, ⟨407, "DU/2022/655"⟩, ⟨409, "DU/2022/655"⟩, ⟨425, "DU/1993/34"⟩, ⟨430, "DU/1993/34"⟩, ⟨435, "DU/1993/34"⟩, ⟨438, "DU/2006/711"⟩, ⟨441, "DU/2025/179"⟩, ⟨444, "DU/2006/711"⟩, ⟨445, "DU/2006/1592"⟩, ⟨449, "DU/2006/711"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨365, "DU/2003/1326"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_709
