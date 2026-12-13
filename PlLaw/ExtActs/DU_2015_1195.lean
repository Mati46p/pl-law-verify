import PlLaw.Ext

/-! DU/2015/1195: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1195
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1982/210" => .obowiazujacy
  | "DU/1982/217" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1989/195" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2005/1249" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2015/547" => .uchylony
  | "DU/2015/577" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2013/455"⟩, ⟨38, "DU/2012/1529"⟩, ⟨40, "DU/1960/168"⟩, ⟨54, "DU/2015/892"⟩, ⟨54, "DU/2005/1249"⟩, ⟨94, "DU/1960/168"⟩, ⟨150, "DU/1960/168"⟩, ⟨195, "DU/1989/104"⟩, ⟨196, "DU/1982/217"⟩, ⟨197, "DU/1982/210"⟩, ⟨198, "DU/2000/983"⟩, ⟨199, "DU/2003/2221"⟩, ⟨200, "DU/1989/195"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2015/547"⟩, ⟨54, "DU/2015/577"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1195
