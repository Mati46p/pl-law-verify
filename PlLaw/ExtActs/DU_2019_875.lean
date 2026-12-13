import PlLaw.Ext

/-! DU/2019/875: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_875
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2018/1355" => .uchylony
  | "DU/2018/2038" => .uchylony
  | "DU/2018/2187" => .uchylony
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2018/2243" => .obowiazujacy
  | "DU/2018/2244" => .obowiazujacy
  | "DU/2018/2286" => .uchylony
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2018/2386" => .uchylony
  | "DU/2019/298" => .uchylony
  | "DU/2019/326" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/326"⟩, ⟨0, "DU/2019/730"⟩, ⟨0, "DU/2006/1119"⟩, ⟨9, "DU/2018/2243"⟩, ⟨9, "DU/2018/2354"⟩, ⟨9, "DU/2019/326"⟩, ⟨9, "DU/2019/730"⟩, ⟨9, "DU/1997/939"⟩, ⟨15, "DU/2018/2215"⟩, ⟨15, "DU/2018/2243"⟩, ⟨15, "DU/2018/2244"⟩, ⟨15, "DU/2019/730"⟩, ⟨15, "DU/2004/1546"⟩, ⟨21, "DU/2018/2243"⟩, ⟨21, "DU/2018/2244"⟩, ⟨21, "DU/2019/730"⟩, ⟨21, "DU/2005/1538"⟩, ⟨22, "DU/2018/2243"⟩, ⟨22, "DU/2019/326"⟩, ⟨22, "DU/2019/730"⟩, ⟨22, "DU/2012/855"⟩, ⟨23, "DU/2018/2215"⟩, ⟨23, "DU/2018/2243"⟩, ⟨23, "DU/2015/1348"⟩, ⟨24, "DU/2018/2243"⟩, ⟨25, "DU/2019/326"⟩, ⟨25, "DU/2019/730"⟩, ⟨25, "DU/2006/1119"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/298"⟩, ⟨9, "DU/2018/2187"⟩, ⟨15, "DU/2018/1355"⟩, ⟨21, "DU/2018/2286"⟩, ⟨22, "DU/2018/2386"⟩, ⟨23, "DU/2018/2038"⟩, ⟨25, "DU/2019/298"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_875
