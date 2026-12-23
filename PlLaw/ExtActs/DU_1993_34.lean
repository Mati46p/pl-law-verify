import PlLaw.Ext

/-! DU/1993/34: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1993_34
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1960/307" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1985/99" => .uchylony
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2003/507" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2005/1111" => .obowiazujacy
  | "DU/2005/141" => .obowiazujacy
  | "DU/2005/1485" => .obowiazujacy
  | "DU/2005/728" => .obowiazujacy
  | "DU/2007/1206" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/903" => .obowiazujacy
  | "DU/2017/2111" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2018/649" => .obowiazujacy
  | "DU/2018/723" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨28, "DU/1994/591"⟩, ⟨28, "DU/2018/649"⟩, ⟨50, "DU/2007/1206"⟩, ⟨51, "DU/2007/1206"⟩, ⟨74, "DU/2018/649"⟩, ⟨89, "DU/1964/93"⟩, ⟨92, "DU/1964/93"⟩, ⟨94, "DU/2018/646"⟩, ⟨96, "DU/2002/1204"⟩, ⟨97, "DU/2024/1221"⟩, ⟨110, "DU/2005/728"⟩, ⟨125, "DU/2005/1111"⟩, ⟨193, "DU/2018/723"⟩, ⟨195, "DU/2007/331"⟩, ⟨201, "DU/2005/141"⟩, ⟨246, "DU/2007/331"⟩, ⟨273, "DU/1996/55"⟩, ⟨274, "DU/1982/230"⟩, ⟨276, "DU/2001/1381"⟩, ⟨277, "DU/2009/1540"⟩, ⟨278, "DU/2005/1485"⟩, ⟨279, "DU/2017/2111"⟩, ⟨383, "DU/2005/728"⟩, ⟨479, "DU/2007/331"⟩, ⟨503, "DU/2003/873"⟩, ⟨509, "DU/2003/507"⟩, ⟨541, "DU/2024/1221"⟩, ⟨593, "DU/2005/728"⟩, ⟨606, "DU/2005/728"⟩, ⟨608, "DU/1994/591"⟩, ⟨610, "DU/1994/591"⟩, ⟨622, "DU/2005/728"⟩, ⟨720, "DU/2024/1221"⟩, ⟨724, "DU/1994/591"⟩, ⟨725, "DU/1991/350"⟩, ⟨755, "DU/2024/1221"⟩, ⟨757, "DU/2024/1221"⟩, ⟨777, "DU/2024/1221"⟩, ⟨810, "DU/1997/926"⟩, ⟨819, "DU/2018/646"⟩, ⟨826, "DU/1960/168"⟩, ⟨833, "DU/2011/903"⟩, ⟨926, "DU/2018/723"⟩, ⟨928, "DU/2007/331"⟩, ⟨959, "DU/2018/646"⟩, ⟨960, "DU/2010/675"⟩, ⟨1002, "DU/2018/723"⟩, ⟨1004, "DU/2007/331"⟩, ⟨1058, "DU/2002/1204"⟩, ⟨1063, "DU/1964/296"⟩, ⟨1104, "DU/1964/296"⟩, ⟨1105, "DU/1960/168"⟩, ⟨1135, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1133, "DU/1985/99"⟩, ⟨1147, "DU/1960/307"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1993_34
