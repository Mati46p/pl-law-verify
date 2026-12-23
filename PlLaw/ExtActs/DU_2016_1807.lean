import PlLaw.Ext

/-! DU/2016/1807: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1807
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/266" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2015/1242" => .uchylony
  | "DU/2015/248" => .uchylony
  | "DU/2016/1247" => .obowiazujacy
  | "DU/2016/1345" => .uchylony
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/1605" => .obowiazujacy
  | "DU/2016/1793" => .uchylony
  | "DU/2016/963" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1344"⟩, ⟨0, "DU/1991/266"⟩, ⟨5, "DU/2016/1247"⟩, ⟨5, "DU/2016/1579"⟩, ⟨5, "DU/1998/887"⟩, ⟨14, "DU/2015/1442"⟩, ⟨14, "DU/2002/1673"⟩, ⟨18, "DU/2004/2135"⟩, ⟨22, "DU/2016/1605"⟩, ⟨22, "DU/2008/1505"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/248"⟩, ⟨5, "DU/2016/963"⟩, ⟨11, "DU/2001/1403"⟩, ⟨14, "DU/2015/1242"⟩, ⟨18, "DU/2016/1793"⟩, ⟨22, "DU/2016/1345"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1807
