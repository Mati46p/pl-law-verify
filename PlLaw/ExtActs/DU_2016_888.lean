import PlLaw.Ext

/-! DU/2016/888: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_888
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/398" => .obowiazujacy
  | "DU/1996/493" => .uchylony
  | "DU/2003/594" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2014/1111" => .uchylony
  | "DU/2014/1146" => .obowiazujacy
  | "DU/2014/1199" => .obowiazujacy
  | "DU/2014/1502" => .uchylony
  | "DU/2014/510" => .uchylony
  | "DU/2015/1220" => .obowiazujacy
  | "DU/2015/1269" => .uchylony
  | "DU/2015/1513" => .obowiazujacy
  | "DU/2015/211" => .obowiazujacy
  | "DU/2016/154" => .uchylony
  | "DU/2016/174" => .uchylony
  | "DU/2016/266" => .obowiazujacy
  | "DU/2016/34" => .obowiazujacy
  | "DU/2016/615" => .obowiazujacy
  | "DU/2016/714" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1994/398"⟩, ⟨21, "DU/2014/1146"⟩, ⟨21, "DU/2015/1513"⟩, ⟨21, "DU/2016/266"⟩, ⟨21, "DU/2016/615"⟩, ⟨21, "DU/2003/594"⟩, ⟨43, "DU/2016/615"⟩, ⟨43, "DU/2006/1119"⟩, ⟨60, "DU/1974/141"⟩, ⟨61, "DU/2014/1199"⟩, ⟨61, "DU/2015/211"⟩, ⟨61, "DU/2015/1220"⟩, ⟨61, "DU/2016/34"⟩, ⟨61, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/714"⟩, ⟨20, "DU/2016/154"⟩, ⟨20, "DU/1996/493"⟩, ⟨21, "DU/2014/510"⟩, ⟨43, "DU/2016/174"⟩, ⟨60, "DU/2014/1502"⟩, ⟨61, "DU/2014/1111"⟩, ⟨61, "DU/2015/1269"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_888
