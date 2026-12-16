import PlLaw.Ext

/-! DU/2018/2429: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2429
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/696" => .obowiazujacy
  | "DU/2017/2217" => .obowiazujacy
  | "DU/2018/1515" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1991/350"⟩, ⟨1, "DU/1992/86"⟩, ⟨3, "DU/2011/657"⟩, ⟨4, "DU/2001/1381"⟩, ⟨11, "DU/2004/2135"⟩, ⟨25, "DU/2011/657"⟩, ⟨47, "DU/2009/417"⟩, ⟨47, "DU/2011/657"⟩, ⟨47, "DU/2001/1381"⟩, ⟨48, "DU/2011/657"⟩, ⟨52, "DU/2004/2135"⟩, ⟨61, "DU/2011/696"⟩, ⟨64, "DU/2011/1039"⟩, ⟨65, "DU/2017/2217"⟩, ⟨66, "DU/2018/1515"⟩, ⟨77, "DU/1991/350"⟩, ⟨77, "DU/2004/2135"⟩, ⟨77, "DU/2011/696"⟩, ⟨77, "DU/2017/2217"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2429
