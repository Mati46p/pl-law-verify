import PlLaw.Ext

/-! DU/2012/184: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2012_184
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2007/921" => .uchylony
  | "DU/2010/857" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1991/425"⟩, ⟨7, "DU/1991/425"⟩, ⟨1988, "DU/2000/1037"⟩, ⟨1988, "DU/1964/93"⟩, ⟨1988, "DU/1960/168"⟩, ⟨2998, "DU/1960/168"⟩, ⟨11576, "DU/2011/151"⟩, ⟨12310, "DU/2011/151"⟩, ⟨12340, "DU/2011/151"⟩, ⟨12370, "DU/2011/151"⟩, ⟨12384, "DU/2011/151"⟩, ⟨12398, "DU/2011/151"⟩, ⟨12464, "DU/2011/151"⟩, ⟨12521, "DU/2011/151"⟩, ⟨12554, "DU/2011/151"⟩, ⟨12568, "DU/2011/151"⟩, ⟨12582, "DU/2011/151"⟩, ⟨12596, "DU/2011/151"⟩, ⟨12611, "DU/2011/151"⟩, ⟨12611, "DU/2010/857"⟩, ⟨12626, "DU/2011/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12398, "DU/2007/921"⟩, ⟨12464, "DU/2007/921"⟩, ⟨12582, "DU/2007/921"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2012_184
