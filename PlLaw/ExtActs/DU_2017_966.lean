import PlLaw.Ext

/-! DU/2017/966: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_966
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2015/1094" => .uchylony
  | "DU/2015/1485" => .obowiazujacy
  | "DU/2015/1634" => .obowiazujacy
  | "DU/2015/1707" => .obowiazujacy
  | "DU/2016/1137" => .uchylony
  | "DU/2016/1713" => .uchylony
  | "DU/2016/1749" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2017/128" => .uchylony
  | "DU/2017/244" => .obowiazujacy
  | "DU/2017/379" => .obowiazujacy
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | "DU/2017/773" => .obowiazujacy
  | "DU/2017/777" => .obowiazujacy
  | "DU/2017/952" => .obowiazujacy
  | "DU/2017/962" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2138"⟩, ⟨0, "DU/2017/244"⟩, ⟨0, "DU/2017/768"⟩, ⟨0, "DU/2017/773"⟩, ⟨0, "DU/2017/952"⟩, ⟨0, "DU/1997/553"⟩, ⟨5, "DU/2015/1485"⟩, ⟨5, "DU/2015/1634"⟩, ⟨5, "DU/2015/1707"⟩, ⟨5, "DU/1971/114"⟩, ⟨6, "DU/1997/555"⟩, ⟨7, "DU/2017/60"⟩, ⟨7, "DU/2017/379"⟩, ⟨7, "DU/2017/777"⟩, ⟨7, "DU/1997/602"⟩, ⟨16, "DU/2016/1948"⟩, ⟨16, "DU/2017/708"⟩, ⟨16, "DU/2017/962"⟩, ⟨16, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/1137"⟩, ⟨5, "DU/2015/1094"⟩, ⟨6, "DU/2016/1749"⟩, ⟨7, "DU/2017/128"⟩, ⟨16, "DU/2016/1713"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_966
