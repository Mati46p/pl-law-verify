import PlLaw.Ext

/-! DU/2015/1220: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1220
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1608" => .obowiazujacy
  | "DU/2003/2217" => .uchylony
  | "DU/2003/844" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2011/1211" => .obowiazujacy
  | "DU/2011/225" => .uchylony
  | "DU/2013/269" => .uchylony
  | "DU/2014/1027" => .uchylony
  | "DU/2014/1111" => .uchylony
  | "DU/2014/1198" => .obowiazujacy
  | "DU/2014/1199" => .obowiazujacy
  | "DU/2014/1202" => .uchylony
  | "DU/2014/1502" => .uchylony
  | "DU/2014/159" => .uchylony
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/1066" => .obowiazujacy
  | "DU/2015/1217" => .obowiazujacy
  | "DU/2015/192" => .uchylony
  | "DU/2015/211" => .obowiazujacy
  | "DU/2015/693" => .obowiazujacy
  | "DU/2015/827" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2014/1662"⟩, ⟨0, "DU/2015/1066"⟩, ⟨0, "DU/1974/141"⟩, ⟨27, "DU/2014/1199"⟩, ⟨27, "DU/1982/214"⟩, ⟨28, "DU/2015/1066"⟩, ⟨28, "DU/2015/1217"⟩, ⟨28, "DU/1999/636"⟩, ⟨32, "DU/2003/844"⟩, ⟨35, "DU/2011/1211"⟩, ⟨35, "DU/2003/1143"⟩, ⟨36, "DU/2003/1608"⟩, ⟨43, "DU/2014/1198"⟩, ⟨44, "DU/2014/1199"⟩, ⟨44, "DU/2015/211"⟩, ⟨44, "DU/2008/1505"⟩, ⟨47, "DU/2015/1045"⟩, ⟨47, "DU/2008/1458"⟩, ⟨48, "DU/2015/693"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2014/1502"⟩, ⟨24, "DU/2015/827"⟩, ⟨24, "DU/1967/220"⟩, ⟨27, "DU/2013/269"⟩, ⟨28, "DU/2014/159"⟩, ⟨29, "DU/2001/1403"⟩, ⟨32, "DU/2015/192"⟩, ⟨35, "DU/2011/225"⟩, ⟨43, "DU/2014/1027"⟩, ⟨43, "DU/2003/2217"⟩, ⟨44, "DU/2014/1111"⟩, ⟨47, "DU/2014/1202"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1220
