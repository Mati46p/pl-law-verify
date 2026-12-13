import PlLaw.Ext

/-! DU/2016/1196: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1196
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/311" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/885" => .uchylony
  | "DU/2015/2156" => .uchylony
  | "DU/2015/349" => .obowiazujacy
  | "DU/2016/1010" => .obowiazujacy
  | "DU/2016/1113" => .uchylony
  | "DU/2016/195" => .obowiazujacy
  | "DU/2016/35" => .obowiazujacy
  | "DU/2016/64" => .obowiazujacy
  | "DU/2016/668" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨75, "DU/1960/168"⟩, ⟨87, "DU/2009/1240"⟩, ⟨101, "DU/2010/311"⟩, ⟨101, "DU/2013/276"⟩, ⟨101, "DU/2014/1543"⟩, ⟨159, "DU/2016/35"⟩, ⟨159, "DU/2016/64"⟩, ⟨159, "DU/2016/195"⟩, ⟨159, "DU/2016/668"⟩, ⟨159, "DU/2016/1010"⟩, ⟨159, "DU/1991/425"⟩, ⟨223, "DU/2015/349"⟩, ⟨232, "DU/2012/1529"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨87, "DU/2013/885"⟩, ⟨159, "DU/2015/2156"⟩, ⟨232, "DU/2016/1113"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1196
