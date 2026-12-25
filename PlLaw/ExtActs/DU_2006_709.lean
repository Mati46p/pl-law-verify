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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨10, "DU/2002/676"⟩, ⟨11, "DU/1996/492"⟩, ⟨15, "DU/1997/553"⟩, ⟨16, "DU/1997/553"⟩, ⟨18, "DU/1997/553"⟩, ⟨19, "DU/1997/553"⟩, ⟨20, "DU/2000/1250"⟩, ⟨22, "DU/1997/553"⟩, ⟨25, "DU/2010/1228"⟩, ⟨65, "DU/2002/676"⟩, ⟨66, "DU/2002/676"⟩, ⟨89, "DU/2020/2320"⟩, ⟨100, "DU/2022/655"⟩, ⟨101, "DU/1974/141"⟩, ⟨107, "DU/2010/1228"⟩, ⟨109, "DU/1998/1016"⟩, ⟨110, "DU/1999/1"⟩, ⟨139, "DU/2006/710"⟩, ⟨144, "DU/2010/1228"⟩, ⟨165, "DU/1997/553"⟩, ⟨185, "DU/2013/628"⟩, ⟨197, "DU/2013/628"⟩, ⟨198, "DU/2013/628"⟩, ⟨200, "DU/2013/628"⟩, ⟨201, "DU/2013/628"⟩, ⟨202, "DU/2013/628"⟩, ⟨223, "DU/1997/555"⟩, ⟨224, "DU/1997/555"⟩, ⟨226, "DU/2018/646"⟩, ⟨229, "DU/1997/555"⟩, ⟨230, "DU/1997/555"⟩, ⟨237, "DU/1997/555"⟩, ⟨238, "DU/1997/555"⟩, ⟨241, "DU/1997/555"⟩, ⟨243, "DU/1997/555"⟩, ⟨251, "DU/2024/1221"⟩, ⟨252, "DU/2012/1529"⟩, ⟨253, "DU/2002/1204"⟩, ⟨279, "DU/2024/1221"⟩, ⟨280, "DU/2024/1221"⟩, ⟨289, "DU/1997/555"⟩, ⟨295, "DU/1997/555"⟩, ⟨301, "DU/2019/125"⟩, ⟨307, "DU/2019/53"⟩, ⟨310, "DU/2019/53"⟩, ⟨313, "DU/2019/53"⟩, ⟨332, "DU/1981/101"⟩, ⟨337, "DU/1993/34"⟩, ⟨338, "DU/1984/24"⟩, ⟨353, "DU/1997/679"⟩, ⟨364, "DU/1997/553"⟩, ⟨385, "DU/2013/628"⟩, ⟨391, "DU/2006/710"⟩, ⟨393, "DU/2022/655"⟩, ⟨394, "DU/2006/710"⟩, ⟨395, "DU/2006/710"⟩, ⟨396, "DU/2021/2333"⟩, ⟨396, "DU/2006/710"⟩, ⟨398, "DU/2006/710"⟩, ⟨404, "DU/2022/655"⟩, ⟨406, "DU/2022/655"⟩, ⟨421, "DU/1993/34"⟩, ⟨424, "DU/1993/34"⟩, ⟨427, "DU/1993/34"⟩, ⟨429, "DU/2006/711"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨361, "DU/2003/1326"⟩, ⟨424, "DU/2003/1326"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_709
