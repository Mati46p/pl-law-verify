import PlLaw.Ext

/-! DU/2019/1501: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1501
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1070" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/1060" => .obowiazujacy
  | "DU/2015/1223" => .obowiazujacy
  | "DU/2018/1201" => .uchylony
  | "DU/2018/1259" => .uchylony
  | "DU/2018/1990" => .uchylony
  | "DU/2018/2081" => .uchylony
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2538" => .obowiazujacy
  | "DU/2019/1123" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1355" => .uchylony
  | "DU/2019/1396" => .uchylony
  | "DU/2019/1403" => .obowiazujacy
  | "DU/2019/1438" => .uchylony
  | "DU/2019/1447" => .uchylony
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/44" => .uchylony
  | "DU/2019/630" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/864" => .uchylony
  | "DU/2019/896" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2538"⟩, ⟨0, "DU/2019/730"⟩, ⟨0, "DU/2015/1223"⟩, ⟨143, "DU/2019/1495"⟩, ⟨143, "DU/1966/151"⟩, ⟨148, "DU/1991/335"⟩, ⟨153, "DU/1997/602"⟩, ⟨154, "DU/1997/939"⟩, ⟨155, "DU/2019/1403"⟩, ⟨155, "DU/2019/1495"⟩, ⟨155, "DU/2001/627"⟩, ⟨177, "DU/2019/125"⟩, ⟨177, "DU/2001/1189"⟩, ⟨178, "DU/2004/2507"⟩, ⟨179, "DU/2019/1495"⟩, ⟨179, "DU/2007/1033"⟩, ⟨183, "DU/2019/630"⟩, ⟨183, "DU/2008/1227"⟩, ⟨184, "DU/2019/1123"⟩, ⟨184, "DU/2019/1495"⟩, ⟨184, "DU/2009/11"⟩, ⟨185, "DU/2009/1070"⟩, ⟨218, "DU/2009/1070"⟩, ⟨222, "DU/2011/1060"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1201"⟩, ⟨143, "DU/2019/1438"⟩, ⟨148, "DU/2019/1355"⟩, ⟨153, "DU/2018/1990"⟩, ⟨154, "DU/2018/2187"⟩, ⟨155, "DU/2019/1396"⟩, ⟨177, "DU/2019/44"⟩, ⟨178, "DU/2019/896"⟩, ⟨179, "DU/2018/1259"⟩, ⟨183, "DU/2018/2081"⟩, ⟨184, "DU/2019/864"⟩, ⟨185, "DU/2019/1447"⟩, ⟨218, "DU/2019/1447"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1501
