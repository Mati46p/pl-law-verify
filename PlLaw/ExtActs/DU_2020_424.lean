import PlLaw.Ext

/-! DU/2020/424: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_424
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2012/1512" => .obowiazujacy
  | "DU/2013/455" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2020/425" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨62, "DU/2020/425"⟩, ⟨73, "DU/1960/168"⟩, ⟨75, "DU/1960/168"⟩, ⟨82, "DU/1960/168"⟩, ⟨137, "DU/1991/31"⟩, ⟨138, "DU/1960/168"⟩, ⟨225, "DU/1991/31"⟩, ⟨226, "DU/1960/168"⟩, ⟨349, "DU/1960/168"⟩, ⟨356, "DU/2012/1512"⟩, ⟨384, "DU/2012/1512"⟩, ⟨386, "DU/2016/542"⟩, ⟨389, "DU/2012/1512"⟩, ⟨477, "DU/1960/168"⟩, ⟨541, "DU/2016/1947"⟩, ⟨561, "DU/1960/168"⟩, ⟨573, "DU/1960/168"⟩, ⟨803, "DU/1960/168"⟩, ⟨844, "DU/2013/455"⟩, ⟨845, "DU/2013/455"⟩, ⟨850, "DU/2013/455"⟩, ⟨853, "DU/2013/455"⟩, ⟨854, "DU/2013/455"⟩, ⟨855, "DU/2013/455"⟩, ⟨856, "DU/2013/455"⟩, ⟨857, "DU/2013/455"⟩, ⟨869, "DU/2013/455"⟩, ⟨1019, "DU/1960/168"⟩, ⟨1136, "DU/2001/1148"⟩, ⟨1153, "DU/2012/1512"⟩, ⟨1165, "DU/2012/1512"⟩, ⟨1167, "DU/2016/542"⟩, ⟨1283, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1208, "DU/1997/117"⟩, ⟨1284, "DU/2004/94"⟩, ⟨1291, "DU/2004/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_424
