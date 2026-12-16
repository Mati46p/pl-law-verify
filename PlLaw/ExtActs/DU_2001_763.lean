import PlLaw.Ext

/-! DU/2001/763: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_763
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1798" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2009/120" => .obowiazujacy
  | "DU/2009/753" => .obowiazujacy
  | "DU/2009/826" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1878" => .uchylony
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2243"⟩, ⟨0, "DU/2001/763"⟩, ⟨0, "DU/2000/718"⟩, ⟨1, "DU/2001/1798"⟩, ⟨2, "DU/2009/120"⟩, ⟨3, "DU/2009/753"⟩, ⟨3, "DU/2009/826"⟩, ⟨4, "DU/2018/1000"⟩, ⟨5, "DU/2018/1669"⟩, ⟨7, "DU/2001/1798"⟩, ⟨8, "DU/2009/120"⟩, ⟨9, "DU/2009/753"⟩, ⟨9, "DU/2009/826"⟩, ⟨10, "DU/2018/1000"⟩, ⟨11, "DU/2018/1669"⟩, ⟨48, "DU/1960/168"⟩, ⟨65, "DU/2019/730"⟩, ⟨65, "DU/1994/535"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨65, "DU/2018/1878"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_763
