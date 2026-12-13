import PlLaw.Ext

/-! DU/2017/1567: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1567
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2015/434" => .uchylony
  | "DU/2015/881" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1688" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1954" => .obowiazujacy
  | "DU/2017/1204" => .uchylony
  | "DU/2017/1215" => .obowiazujacy
  | "DU/2017/1321" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/201" => .uchylony
  | "DU/2017/32" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | "DU/2017/785" => .obowiazujacy
  | "DU/2017/935" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/881"⟩, ⟨0, "DU/2016/1579"⟩, ⟨0, "DU/2016/1948"⟩, ⟨108, "DU/2017/1566"⟩, ⟨108, "DU/1991/335"⟩, ⟨109, "DU/2017/1321"⟩, ⟨109, "DU/1991/400"⟩, ⟨110, "DU/2015/881"⟩, ⟨110, "DU/2016/1954"⟩, ⟨110, "DU/2017/32"⟩, ⟨110, "DU/2017/785"⟩, ⟨110, "DU/2017/1215"⟩, ⟨110, "DU/1995/243"⟩, ⟨127, "DU/2017/648"⟩, ⟨127, "DU/2017/768"⟩, ⟨127, "DU/2017/935"⟩, ⟨127, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨108, "DU/2016/1688"⟩, ⟨109, "DU/2017/1204"⟩, ⟨110, "DU/2015/434"⟩, ⟨127, "DU/2017/201"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1567
