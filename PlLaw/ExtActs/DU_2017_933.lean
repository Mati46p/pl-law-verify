import PlLaw.Ext

/-! DU/2017/933: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_933
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2003/1503" => .uchylony
  | "DU/2004/177" => .uchylony
  | "DU/2005/114" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/44" => .obowiazujacy
  | "DU/2010/530" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/168" => .uchylony
  | "DU/2014/1015" => .uchylony
  | "DU/2014/1188" => .obowiazujacy
  | "DU/2015/2164" => .uchylony
  | "DU/2015/396" => .obowiazujacy
  | "DU/2016/1020" => .obowiazujacy
  | "DU/2016/1250" => .obowiazujacy
  | "DU/2016/1541" => .uchylony
  | "DU/2016/1764" => .uchylony
  | "DU/2016/1822" => .uchylony
  | "DU/2016/1870" => .uchylony
  | "DU/2016/1920" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2016/599" => .uchylony
  | "DU/2017/459" => .uchylony
  | "DU/2017/724" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨1, "DU/1964/296"⟩, ⟨9, "DU/1966/151"⟩, ⟨16, "DU/1993/211"⟩, ⟨17, "DU/2001/1198"⟩, ⟨18, "DU/2017/724"⟩, ⟨18, "DU/2002/1661"⟩, ⟨20, "DU/2012/1529"⟩, ⟨20, "DU/2016/1020"⟩, ⟨20, "DU/2016/1250"⟩, ⟨20, "DU/2016/1920"⟩, ⟨20, "DU/2016/2260"⟩, ⟨20, "DU/2005/114"⟩, ⟨24, "DU/2009/1240"⟩, ⟨25, "DU/2010/44"⟩, ⟨53, "DU/2014/1188"⟩, ⟨53, "DU/2015/396"⟩, ⟨53, "DU/2016/1948"⟩, ⟨53, "DU/2017/819"⟩, ⟨53, "DU/2010/530"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/459"⟩, ⟨1, "DU/2016/1822"⟩, ⟨9, "DU/2016/599"⟩, ⟨16, "DU/2003/1503"⟩, ⟨17, "DU/2016/1764"⟩, ⟨18, "DU/2016/1541"⟩, ⟨19, "DU/2015/2164"⟩, ⟨19, "DU/2004/177"⟩, ⟨20, "DU/2013/168"⟩, ⟨24, "DU/2016/1870"⟩, ⟨53, "DU/2014/1015"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_933
