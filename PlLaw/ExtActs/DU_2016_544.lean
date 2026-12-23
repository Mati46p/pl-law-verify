import PlLaw.Ext

/-! DU/2016/544: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_544
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2001/679" => .uchylony
  | "DU/2002/1007" => .obowiazujacy
  | "DU/2002/1661" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2012/1017" => .uchylony
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1100" => .uchylony
  | "DU/2015/1212" => .uchylony
  | "DU/2015/1272" => .obowiazujacy
  | "DU/2015/1505" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2015/1855" => .obowiazujacy
  | "DU/2015/1893" => .obowiazujacy
  | "DU/2015/196" => .uchylony
  | "DU/2015/783" => .uchylony
  | "DU/2016/266" => .obowiazujacy
  | "DU/2016/437" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1893"⟩, ⟨0, "DU/2002/1007"⟩, ⟨53, "DU/2013/1650"⟩, ⟨53, "DU/2015/1893"⟩, ⟨56, "DU/2015/1844"⟩, ⟨56, "DU/2015/1855"⟩, ⟨56, "DU/2016/437"⟩, ⟨56, "DU/2002/1661"⟩, ⟨57, "DU/2006/1635"⟩, ⟨58, "DU/2015/1272"⟩, ⟨58, "DU/2015/1505"⟩, ⟨58, "DU/2016/266"⟩, ⟨58, "DU/2016/542"⟩, ⟨58, "DU/2011/981"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/1100"⟩, ⟨53, "DU/2012/1017"⟩, ⟨53, "DU/2001/679"⟩, ⟨56, "DU/2015/1212"⟩, ⟨57, "DU/2015/783"⟩, ⟨58, "DU/2015/196"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_544
