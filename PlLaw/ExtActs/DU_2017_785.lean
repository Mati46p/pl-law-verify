import PlLaw.Ext

/-! DU/2017/785: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_785
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/131" => .obowiazujacy
  | "DU/1995/243" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2010/179" => .uchylony
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2015/1320" => .obowiazujacy
  | "DU/2015/1569" => .obowiazujacy
  | "DU/2015/1642" => .obowiazujacy
  | "DU/2015/434" => .uchylony
  | "DU/2015/881" => .obowiazujacy
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1954" => .obowiazujacy
  | "DU/2016/1987" => .uchylony
  | "DU/2016/2145" => .uchylony
  | "DU/2016/281" => .uchylony
  | "DU/2017/32" => .obowiazujacy
  | "DU/2017/519" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/881"⟩, ⟨0, "DU/2016/1954"⟩, ⟨0, "DU/2017/32"⟩, ⟨0, "DU/1995/243"⟩, ⟨25, "DU/2017/32"⟩, ⟨25, "DU/2017/60"⟩, ⟨25, "DU/1991/131"⟩, ⟨41, "DU/2015/1569"⟩, ⟨41, "DU/2015/1642"⟩, ⟨41, "DU/2016/1954"⟩, ⟨41, "DU/1997/44"⟩, ⟨42, "DU/2001/627"⟩, ⟨49, "DU/2016/1948"⟩, ⟨49, "DU/2017/32"⟩, ⟨49, "DU/2017/60"⟩, ⟨49, "DU/2011/1368"⟩, ⟨75, "DU/2016/1954"⟩, ⟨75, "DU/2013/21"⟩, ⟨93, "DU/2015/1320"⟩, ⟨94, "DU/2015/1569"⟩, ⟨94, "DU/2017/60"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/434"⟩, ⟨25, "DU/2016/2145"⟩, ⟨41, "DU/2010/179"⟩, ⟨42, "DU/2017/519"⟩, ⟨49, "DU/2016/281"⟩, ⟨75, "DU/2016/1987"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_785
