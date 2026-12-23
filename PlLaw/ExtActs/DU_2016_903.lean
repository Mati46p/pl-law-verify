import PlLaw.Ext

/-! DU/2016/903: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_903
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/335" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2010/675" => .obowiazujacy
  | "DU/2013/686" => .uchylony
  | "DU/2014/243" => .uchylony
  | "DU/2015/1045" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2015/2100" => .uchylony
  | "DU/2015/2281" => .obowiazujacy
  | "DU/2015/460" => .uchylony
  | "DU/2015/520" => .uchylony
  | "DU/2015/584" => .uchylony
  | "DU/2015/641" => .uchylony
  | "DU/2015/880" => .uchylony
  | "DU/2016/290" => .uchylony
  | "DU/2016/422" => .obowiazujacy
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/672" => .uchylony
  | "DU/2016/770" => .obowiazujacy
  | "DU/2016/831" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1045"⟩, ⟨0, "DU/2015/1777"⟩, ⟨0, "DU/2015/2281"⟩, ⟨0, "DU/2010/675"⟩, ⟨38, "DU/1985/60"⟩, ⟨52, "DU/1989/163"⟩, ⟨74, "DU/1991/335"⟩, ⟨75, "DU/2016/422"⟩, ⟨75, "DU/2016/586"⟩, ⟨75, "DU/1991/444"⟩, ⟨76, "DU/2016/831"⟩, ⟨76, "DU/2001/627"⟩, ⟨101, "DU/1994/414"⟩, ⟨108, "DU/2015/901"⟩, ⟨108, "DU/2016/615"⟩, ⟨108, "DU/2016/770"⟩, ⟨108, "DU/1994/627"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/880"⟩, ⟨38, "DU/2015/460"⟩, ⟨52, "DU/2015/520"⟩, ⟨74, "DU/2013/686"⟩, ⟨75, "DU/2015/2100"⟩, ⟨76, "DU/2016/672"⟩, ⟨77, "DU/2015/584"⟩, ⟨77, "DU/2004/1807"⟩, ⟨78, "DU/2014/243"⟩, ⟨78, "DU/2004/1800"⟩, ⟨101, "DU/2016/290"⟩, ⟨108, "DU/2015/641"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_903
