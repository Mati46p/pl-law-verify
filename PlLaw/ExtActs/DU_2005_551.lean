import PlLaw.Ext

/-! DU/2005/551: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_551
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/1991/236" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1080" => .uchylony
  | "DU/2001/1117" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/209" => .uchylony
  | "DU/2001/854" => .uchylony
  | "DU/2002/447" => .uchylony
  | "DU/2002/556" => .obowiazujacy
  | "DU/2002/694" => .uchylony
  | "DU/2003/2081" => .obowiazujacy
  | "DU/2003/2217" => .uchylony
  | "DU/2003/2276" => .obowiazujacy
  | "DU/2003/408" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1351" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2000/1037"⟩, ⟨6, "DU/2001/1117"⟩, ⟨6, "DU/2003/408"⟩, ⟨6, "DU/2003/2276"⟩, ⟨24, "DU/1994/591"⟩, ⟨38, "DU/2000/1037"⟩, ⟨39, "DU/2000/1037"⟩, ⟨40, "DU/2000/1037"⟩, ⟨42, "DU/2000/1037"⟩, ⟨56, "DU/2000/1037"⟩, ⟨67, "DU/2000/1037"⟩, ⟨70, "DU/2000/1037"⟩, ⟨75, "DU/1964/296"⟩, ⟨77, "DU/2000/1037"⟩, ⟨115, "DU/2000/1037"⟩, ⟨116, "DU/2000/1037"⟩, ⟨127, "DU/2000/1037"⟩, ⟨128, "DU/2000/1037"⟩, ⟨129, "DU/2000/1037"⟩, ⟨130, "DU/2000/1037"⟩, ⟨147, "DU/2000/1037"⟩, ⟨150, "DU/2000/1037"⟩, ⟨160, "DU/2000/1037"⟩, ⟨175, "DU/2000/1037"⟩, ⟨179, "DU/2000/1037"⟩, ⟨182, "DU/2000/1037"⟩, ⟨186, "DU/2000/1037"⟩, ⟨187, "DU/2000/1037"⟩, ⟨204, "DU/1964/296"⟩, ⟨206, "DU/2000/1037"⟩, ⟨214, "DU/1964/296"⟩, ⟨215, "DU/1997/769"⟩, ⟨222, "DU/1964/296"⟩, ⟨226, "DU/2002/556"⟩, ⟨226, "DU/2004/959"⟩, ⟨263, "DU/1974/141"⟩, ⟨312, "DU/1991/236"⟩, ⟨323, "DU/2002/556"⟩, ⟨435, "DU/1964/296"⟩, ⟨444, "DU/1991/234"⟩, ⟨466, "DU/2000/1037"⟩, ⟨470, "DU/2000/1037"⟩, ⟨472, "DU/2000/1037"⟩, ⟨489, "DU/2001/1148"⟩, ⟨489, "DU/2003/1031"⟩, ⟨489, "DU/2003/2081"⟩, ⟨489, "DU/2004/1351"⟩, ⟨491, "DU/1997/769"⟩, ⟨512, "DU/2002/556"⟩, ⟨512, "DU/2004/959"⟩, ⟨515, "DU/2003/844"⟩, ⟨515, "DU/2003/2081"⟩, ⟨515, "DU/2004/959"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2002/447"⟩, ⟨12, "DU/1997/754"⟩, ⟨24, "DU/2002/694"⟩, ⟨215, "DU/2001/209"⟩, ⟨263, "DU/1998/94"⟩, ⟨267, "DU/2001/1080"⟩, ⟨444, "DU/2001/854"⟩, ⟨491, "DU/2001/209"⟩, ⟨507, "DU/2002/447"⟩, ⟨507, "DU/1997/754"⟩, ⟨515, "DU/2003/2217"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_551
