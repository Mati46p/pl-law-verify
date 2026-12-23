import PlLaw.Ext

/-! DU/2017/2494: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_2494
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2006/651" => .obowiazujacy
  | "DU/2009/742" => .obowiazujacy
  | "DU/2010/146" => .obowiazujacy
  | "DU/2011/1211" => .obowiazujacy
  | "DU/2015/1567" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2032" => .uchylony
  | "DU/2016/2046" => .uchylony
  | "DU/2017/1065" => .uchylony
  | "DU/2017/1086" => .obowiazujacy
  | "DU/2017/1292" => .obowiazujacy
  | "DU/2017/1321" => .obowiazujacy
  | "DU/2017/1428" => .obowiazujacy
  | "DU/2017/1543" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1909" => .obowiazujacy
  | "DU/2017/2180" => .obowiazujacy
  | "DU/2017/2371" => .obowiazujacy
  | "DU/2017/777" => .obowiazujacy
  | "DU/2017/888" => .uchylony
  | "DU/2017/935" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/651"⟩, ⟨0, "DU/2009/742"⟩, ⟨0, "DU/2010/146"⟩, ⟨0, "DU/2011/1211"⟩, ⟨0, "DU/2015/1567"⟩, ⟨30, "DU/1991/350"⟩, ⟨31, "DU/2016/1948"⟩, ⟨31, "DU/2017/777"⟩, ⟨31, "DU/2017/935"⟩, ⟨31, "DU/2017/1428"⟩, ⟨31, "DU/1997/776"⟩, ⟨38, "DU/2017/1086"⟩, ⟨38, "DU/2017/1566"⟩, ⟨38, "DU/2017/1909"⟩, ⟨38, "DU/2017/2180"⟩, ⟨38, "DU/1997/943"⟩, ⟨39, "DU/2017/1292"⟩, ⟨39, "DU/2017/1321"⟩, ⟨39, "DU/2017/1428"⟩, ⟨39, "DU/2017/1543"⟩, ⟨39, "DU/2017/2371"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨30, "DU/2016/2032"⟩, ⟨31, "DU/2016/2046"⟩, ⟨38, "DU/2017/888"⟩, ⟨39, "DU/2017/1065"⟩, ⟨39, "DU/2004/1001"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_2494
