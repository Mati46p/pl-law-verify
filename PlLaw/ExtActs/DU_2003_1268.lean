import PlLaw.Ext

/-! DU/2003/1268: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1268
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1982/267" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2018/2192" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1818" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/658" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2013/1650"⟩, ⟨5, "DU/2006/1043"⟩, ⟨19, "DU/1998/1118"⟩, ⟨20, "DU/2019/1622"⟩, ⟨28, "DU/2019/1818"⟩, ⟨50, "DU/2023/1429"⟩, ⟨53, "DU/1964/93"⟩, ⟨61, "DU/2023/658"⟩, ⟨80, "DU/2019/1818"⟩, ⟨89, "DU/1998/887"⟩, ⟨99, "DU/2011/1175"⟩, ⟨102, "DU/2011/1175"⟩, ⟨117, "DU/2018/2192"⟩, ⟨124, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨108, "DU/1982/267"⟩, ⟨109, "DU/1982/267"⟩, ⟨111, "DU/1982/267"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1268
