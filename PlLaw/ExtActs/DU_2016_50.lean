import PlLaw.Ext

/-! DU/2016/50: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_50
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/24" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2004/2507" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/386" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2008/634" => .obowiazujacy
  | "DU/2012/633" => .uchylony
  | "DU/2013/474" => .uchylony
  | "DU/2014/1438" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2015/1014" => .uchylony
  | "DU/2015/1433" => .uchylony
  | "DU/2015/1482" => .uchylony
  | "DU/2015/1505" => .obowiazujacy
  | "DU/2015/1830" => .obowiazujacy
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/1918" => .obowiazujacy
  | "DU/2015/308" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2015/678" => .uchylony
  | "DU/2015/704" => .uchylony
  | "DU/2016/17" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/24"⟩, ⟨9, "DU/2015/1830"⟩, ⟨9, "DU/1991/464"⟩, ⟨17, "DU/2015/1505"⟩, ⟨17, "DU/2015/1893"⟩, ⟨17, "DU/2001/44"⟩, ⟨27, "DU/2015/1918"⟩, ⟨27, "DU/2004/287"⟩, ⟨32, "DU/2004/386"⟩, ⟨39, "DU/2004/2507"⟩, ⟨44, "DU/2015/349"⟩, ⟨44, "DU/2008/634"⟩, ⟨65, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/704"⟩, ⟨9, "DU/2015/1014"⟩, ⟨9, "DU/2015/1433"⟩, ⟨17, "DU/2015/678"⟩, ⟨22, "DU/2016/17"⟩, ⟨22, "DU/2004/94"⟩, ⟨27, "DU/2015/1482"⟩, ⟨32, "DU/2012/633"⟩, ⟨39, "DU/2013/474"⟩, ⟨44, "DU/2014/1438"⟩, ⟨44, "DU/2015/308"⟩, ⟨65, "DU/2014/1502"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_50
