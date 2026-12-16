import PlLaw.Ext

/-! DU/2005/1418: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1418
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1934/489" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/464" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2004/39" => .uchylony
  | "DU/2005/1418" => .obowiazujacy
  | "DU/2016/1491" => .uchylony
  | "DU/2016/2042" => .uchylony
  | "DU/2016/2147" => .uchylony
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2017/1428" => .obowiazujacy
  | "DU/2017/1509" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2017/1537" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/201" => .uchylony
  | "DU/2017/624" => .obowiazujacy
  | "DU/2017/648" => .obowiazujacy
  | "DU/2017/768" => .obowiazujacy
  | "DU/2017/935" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2000/718"⟩, ⟨0, "DU/2005/1418"⟩, ⟨1, "DU/2016/2260"⟩, ⟨2, "DU/2017/624"⟩, ⟨3, "DU/2017/1509"⟩, ⟨5, "DU/2016/2260"⟩, ⟨6, "DU/2017/624"⟩, ⟨7, "DU/2017/1509"⟩, ⟨18, "DU/1926/580"⟩, ⟨19, "DU/1964/296"⟩, ⟨53, "DU/1997/741"⟩, ⟨71, "DU/1997/741"⟩, ⟨75, "DU/1997/741"⟩, ⟨89, "DU/1997/741"⟩, ⟨95, "DU/1997/741"⟩, ⟨109, "DU/1997/741"⟩, ⟨111, "DU/1997/741"⟩, ⟨115, "DU/2016/2260"⟩, ⟨115, "DU/2017/624"⟩, ⟨115, "DU/2017/1566"⟩, ⟨115, "DU/1991/464"⟩, ⟨122, "DU/2017/648"⟩, ⟨122, "DU/2017/768"⟩, ⟨122, "DU/2017/935"⟩, ⟨122, "DU/2017/1428"⟩, ⟨122, "DU/2017/1537"⟩, ⟨122, "DU/1997/926"⟩, ⟨128, "DU/1997/741"⟩, ⟨140, "DU/1964/93"⟩, ⟨156, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨0, "DU/2016/2042"⟩, ⟨20, "DU/1934/489"⟩, ⟨53, "DU/2016/2147"⟩, ⟨115, "DU/2016/1491"⟩, ⟨122, "DU/2017/201"⟩, ⟨160, "DU/2004/39"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1418
