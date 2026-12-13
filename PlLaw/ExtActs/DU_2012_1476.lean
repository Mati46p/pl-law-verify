import PlLaw.Ext

/-! DU/2012/1476: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_1476
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2003/1188" => .uchylony
  | "DU/2008/1159" => .uchylony
  | "DU/2008/69" => .uchylony
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1633" => .obowiazujacy
  | "DU/2010/103" => .uchylony
  | "DU/2010/1579" => .obowiazujacy
  | "DU/2010/1616" => .obowiazujacy
  | "DU/2010/1637" => .uchylony
  | "DU/2010/1667" => .obowiazujacy
  | "DU/2010/207" => .uchylony
  | "DU/2010/247" => .uchylony
  | "DU/2010/861" => .uchylony
  | "DU/2011/1766" => .obowiazujacy
  | "DU/2011/1768" => .uchylony
  | "DU/2011/970" => .uchylony
  | "DU/2012/1101" => .obowiazujacy
  | "DU/2012/114" => .uchylony
  | "DU/2012/121" => .uchylony
  | "DU/2012/1342" => .obowiazujacy
  | "DU/2012/749" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2001/1070"⟩, ⟨13, "DU/2009/1240"⟩, ⟨15, "DU/2009/1633"⟩, ⟨15, "DU/2010/1263"⟩, ⟨15, "DU/2012/1046"⟩, ⟨16, "DU/2010/1616"⟩, ⟨18, "DU/2010/1667"⟩, ⟨18, "DU/2011/485"⟩, ⟨20, "DU/2010/1579"⟩, ⟨22, "DU/2011/1766"⟩, ⟨30, "DU/2012/1101"⟩, ⟨30, "DU/2012/1342"⟩, ⟨30, "DU/1997/926"⟩, ⟨32, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/2010/207"⟩, ⟨17, "DU/2010/1637"⟩, ⟨17, "DU/2011/970"⟩, ⟨17, "DU/2011/1768"⟩, ⟨19, "DU/2010/103"⟩, ⟨19, "DU/2010/247"⟩, ⟨21, "DU/2010/861"⟩, ⟨21, "DU/2012/121"⟩, ⟨30, "DU/2012/749"⟩, ⟨234, "DU/2008/1159"⟩, ⟨234, "DU/2003/1188"⟩, ⟨304, "DU/2008/69"⟩, ⟨304, "DU/2012/114"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_1476
